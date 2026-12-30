#!/usr/bin/env python3
"""Update crv2pdf's pinned npm engine after checking its runtime closure."""

import base64
import hashlib
import json
import re
import sys
import urllib.request
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

REGISTRY = "https://registry.npmjs.org"
PACKAGE_NAME = "@markup-carve/carve"
PACKAGE = "%40markup-carve%2Fcarve"
VERSION = re.compile(r"[0-9]+\.[0-9]+\.[0-9]+")


def fetch(path):
    with urllib.request.urlopen(f"{REGISTRY}/{path}", timeout=30) as response:
        return response.read()


def metadata(path):
    return json.loads(fetch(path))


def resource(formula, name):
    match = re.search(rf'  resource "{re.escape(name)}" do\n(?P<body>.*?)\n  end', formula, re.S)
    if not match:
        raise ValueError(f"Missing {name} resource")
    return match


def pinned_versions(formula):
    versions = {}
    for name in re.findall(r'^  resource "([^"]+)" do$', formula, re.M):
        prefix = re.escape(f"{REGISTRY}/{name}/-/{name.rpartition('/')[2]}-")
        match = re.search(rf'^ *url "{prefix}([0-9]+\.[0-9]+\.[0-9]+)\.tgz"$', resource(formula, name)["body"], re.M)
        if not match:
            raise ValueError(f"The {name} resource does not download a release of {name}")
        versions[name] = match.group(1)
    return versions


def satisfies(version, wanted):
    if wanted == "*":
        return True
    match = re.fullmatch(r"([~^]?)([0-9]+\.[0-9]+\.[0-9]+)", wanted)
    if not match:
        return None
    operator, low = match.group(1), tuple(map(int, match.group(2).split(".")))
    have = tuple(map(int, version.split(".")))
    if operator == "":
        return have == low
    # A caret range keeps everything up to the first non-zero part.
    fixed = 2 if operator == "~" else next((i for i, part in enumerate(low) if part), 2) + 1
    return have >= low and have[:fixed] == low[:fixed]


def requirements(manifest):
    optional = manifest.get("peerDependenciesMeta", {})
    peers = manifest.get("peerDependencies", {}).items()
    required = {name: wanted for name, wanted in peers if not optional.get(name, {}).get("optional")}
    return {**required, **manifest.get("dependencies", {})}.items()


def check_closure(formula, engine):
    """Fail unless the resources are exactly the engine's and KaTeX's runtime packages."""
    pins = pinned_versions(formula) | {PACKAGE_NAME: engine["version"]}
    if "katex" not in pins:
        raise ValueError("Missing katex resource")
    problems, seen = [], {PACKAGE_NAME, "katex"}
    manifests = [engine, metadata(f"katex/{pins['katex']}")]
    while manifests:
        found = set()
        for manifest in manifests:
            for name, wanted in requirements(manifest):
                if wanted.startswith("npm:"):
                    alias, (name, _, wanted) = name, wanted.removeprefix("npm:").rpartition("@")
                    scope, _, base = f"node_modules/{alias}".rpartition("/")
                    link = f'(libexec/"{scope}").install_symlink libexec/"node_modules/{name}" => "{base}"'
                    if not re.search(rf"^ *{re.escape(link)}$", formula, re.M):
                        problems.append(f"{alias} is not linked to {name}")
                if name not in pins:
                    problems.append(f"{name} {wanted} has no resource")
                elif (fits := satisfies(pins[name], wanted)) is None:
                    problems.append(f"{name} has the unsupported range {wanted}")
                elif not fits:
                    problems.append(f"{name} {pins[name]} does not satisfy {wanted}")
                elif name not in seen:
                    found.add(name)
                seen.add(name)
        with ThreadPoolExecutor(8) as pool:
            manifests = list(pool.map(lambda name: metadata(f"{name.replace('/', '%2F')}/{pins[name]}"), sorted(found)))
    # Unmet entries hide their own dependencies, so look for extras only in a complete closure.
    if not problems:
        problems = [f"{name} is no longer needed" for name in pins.keys() - seen]
    if problems:
        raise ValueError("update the formula resources first: " + "; ".join(sorted(set(problems))))


def update(formula):
    latest = metadata(f"-/package/{PACKAGE}/dist-tags")["latest"]
    if not VERSION.fullmatch(latest):
        raise ValueError(f"Invalid npm latest version: {latest}")

    current = resource(formula, PACKAGE_NAME)
    current_version = re.search(r"/carve-([0-9]+\.[0-9]+\.[0-9]+)\.tgz", current["body"])
    if not current_version:
        raise ValueError("Cannot read pinned carve-js version")
    if tuple(map(int, latest.split("."))) < tuple(map(int, current_version.group(1).split("."))):
        raise ValueError("npm latest would downgrade the pinned engine")

    package = metadata(f"{PACKAGE}/{latest}")
    expected_url = f"{REGISTRY}/@markup-carve/carve/-/carve-{latest}.tgz"
    if package.get("name") != PACKAGE_NAME or package.get("version") != latest:
        raise ValueError("npm metadata does not match the requested engine")
    for key in ("optionalDependencies", "bundleDependencies", "bundledDependencies"):
        if package.get(key):
            raise ValueError(f"Engine has {key}; decide how the formula provides them")
    check_closure(formula, package)
    if current_version.group(1) == latest:
        return formula, latest, False

    dist = package.get("dist", {})
    if dist.get("tarball") != expected_url:
        raise ValueError("Unexpected npm tarball URL")
    integrity = dist.get("integrity", "")
    if not integrity.startswith("sha512-"):
        raise ValueError("npm tarball has no SHA-512 integrity digest")
    tarball = fetch(expected_url.removeprefix(f"{REGISTRY}/"))
    actual_integrity = base64.b64encode(hashlib.sha512(tarball).digest()).decode()
    if actual_integrity != integrity.removeprefix("sha512-"):
        raise ValueError("npm tarball does not match its integrity digest")
    checksum = hashlib.sha256(tarball).hexdigest()

    body = current["body"]
    new_body, url_count = re.subn(r'^    url ".*"$', f'    url "{expected_url}"', body, count=1, flags=re.M)
    new_body, sha_count = re.subn(r'^    sha256 "[0-9a-f]{64}"$', f'    sha256 "{checksum}"', new_body, count=1, flags=re.M)
    if url_count != 1 or sha_count != 1:
        raise ValueError("Unexpected carve resource layout")
    updated = formula[:current.start("body")] + new_body + formula[current.end("body"):]
    revised, count = re.subn(r"^  revision ([0-9]+)$", lambda match: f"  revision {int(match.group(1)) + 1}", updated, count=1, flags=re.M)
    if count == 0:
        revised, count = re.subn(r'^(  license "[^"]+")$', r'\1\n  revision 1', updated, count=1, flags=re.M)
        if count != 1:
            raise ValueError("Cannot add crv2pdf formula revision")
    return revised, latest, True


def main():
    path = Path(sys.argv[1] if len(sys.argv) > 1 else "Formula/crv2pdf.rb")
    updated, version, changed = update(path.read_text(encoding="utf-8"))
    if changed:
        path.write_text(updated, encoding="utf-8")
    print(f"carve-js {version}: {'updated' if changed else 'already current'}")


if __name__ == "__main__":
    try:
        main()
    except (KeyError, ValueError, OSError) as error:
        sys.exit(f"carve-js formula update failed: {error}")
