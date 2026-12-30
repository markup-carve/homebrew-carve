"""Check the engine update against substitute npm metadata."""
import base64
import hashlib
import importlib.util
import unittest
from pathlib import Path
from unittest import mock

SCRIPT = Path(__file__).resolve().parent.parent / "scripts/update-carve-js.py"
SPEC = importlib.util.spec_from_file_location("update_carve_js", SCRIPT)
updater = importlib.util.module_from_spec(SPEC)
SPEC.loader.exec_module(updater)

TARBALL = b"engine"
ENGINE_URL = "https://registry.npmjs.org/@markup-carve/carve/-/carve-{}.tgz"


def formula(**pins):
    pins = {"@markup-carve/carve": "0.2.3", "parse5": "7.3.0", "entities": "6.0.1", "katex": "0.16.47"} | pins
    blocks = "\n".join(
        f'  resource "{name}" do\n    url "https://registry.npmjs.org/{name}/-/'
        f'{name.rpartition("/")[2]}-{version}.tgz"\n    sha256 "{"0" * 64}"\n  end\n'
        for name, version in pins.items() if version
    )
    return f'class Crv2pdf < Formula\n  license "MIT"\n{blocks}end\n'


def registry(latest="0.2.4", dependencies=None):
    integrity = "sha512-" + base64.b64encode(hashlib.sha512(TARBALL).digest()).decode()
    return {
        "-/package/%40markup-carve%2Fcarve/dist-tags": {"latest": latest},
        f"%40markup-carve%2Fcarve/{latest}": {
            "name": "@markup-carve/carve",
            "version": latest,
            "dependencies": dependencies or {"parse5": "^8.1.1"},
            "dist": {"tarball": ENGINE_URL.format(latest), "integrity": integrity},
        },
        "parse5/7.3.0": {"dependencies": {"entities": "^6.0.0"}},
        "parse5/8.1.1": {"dependencies": {"entities": "^9.0.0"}},
        "katex/0.16.47": {},
        "entities/6.0.1": {},
        "entities/9.0.0": {},
    }


class UpdateCarveJsTest(unittest.TestCase):
    def update(self, text, packages):
        with mock.patch.object(updater, "metadata", packages.__getitem__), \
                mock.patch.object(updater, "fetch", lambda path: TARBALL):
            return updater.update(text)

    def test_names_every_resource_that_blocks_a_new_engine(self):
        with self.assertRaisesRegex(ValueError, r"parse5 7\.3\.0 does not satisfy \^8\.1\.1"):
            self.update(formula(), registry())
        with self.assertRaisesRegex(ValueError, r"entities 6\.0\.1 does not satisfy \^9\.0\.0"):
            self.update(formula(parse5="8.1.1"), registry())
        with self.assertRaisesRegex(ValueError, r"entities \^9\.0\.0 has no resource"):
            self.update(formula(parse5="8.1.1", entities=None), registry())
        with self.assertRaisesRegex(ValueError, "fault is no longer needed"):
            self.update(formula(parse5="8.1.1", entities="9.0.0", fault="2.0.1"), registry())

    def test_updates_the_engine_once_the_resources_match(self):
        updated, version, changed = self.update(formula(parse5="8.1.1", entities="9.0.0"), registry())
        self.assertEqual((version, changed), ("0.2.4", True))
        self.assertIn(ENGINE_URL.format("0.2.4"), updated)
        self.assertIn(hashlib.sha256(TARBALL).hexdigest(), updated)
        self.assertIn("  revision 1\n", updated)

    def test_checks_the_resources_of_a_current_engine(self):
        packages = registry("0.2.3", {"parse5": "^7.3.0"})
        self.assertEqual(self.update(formula(), packages), (formula(), "0.2.3", False))
        with self.assertRaisesRegex(ValueError, "entities"):
            self.update(formula(entities="9.0.0"), packages)

    def test_ranges(self):
        for version, wanted, expected in (
            ("1.4.0", "^1.2.3", True), ("1.2.2", "^1.2.3", False), ("2.0.0", "^1.2.3", False),
            ("0.2.9", "^0.2.3", True), ("0.3.0", "^0.2.3", False), ("0.0.4", "^0.0.3", False),
            ("1.2.9", "~1.2.3", True), ("1.3.0", "~1.2.3", False), ("1.2.4", "1.2.3", False),
            ("2.1.0", "*", True),
        ):
            with self.subTest(version=version, wanted=wanted):
                self.assertEqual(updater.satisfies(version, wanted), expected)
        self.assertIsNone(updater.satisfies("1.2.3", ">=1.0.0"))
        with self.assertRaisesRegex(ValueError, "parse5 has the unsupported range >=7.0.0"):
            self.update(formula(), registry(dependencies={"parse5": ">=7.0.0"}))

    def test_requires_katex(self):
        with self.assertRaisesRegex(ValueError, "Missing katex resource"):
            self.update(formula(katex=None), registry("0.2.3", {"parse5": "^7.3.0"}))

    def test_requires_peers_unless_optional(self):
        packages = registry("0.2.3", {"parse5": "^7.3.0"})
        packages["entities/6.0.1"] = {"peerDependencies": {"fault": "^2.0.0"}}
        with self.assertRaisesRegex(ValueError, r"fault \^2\.0\.0 has no resource"):
            self.update(formula(), packages)
        packages["entities/6.0.1"]["peerDependenciesMeta"] = {"fault": {"optional": True}}
        self.assertFalse(self.update(formula(), packages)[2])

    def test_checks_peers_against_the_new_engine(self):
        packages = registry()
        text = formula(parse5="8.1.1", entities="9.0.0")
        packages["entities/9.0.0"] = {"peerDependencies": {"@markup-carve/carve": "0.2.4"}}
        self.assertTrue(self.update(text, packages)[2])
        packages["entities/9.0.0"] = {"peerDependencies": {"@markup-carve/carve": "0.2.3"}}
        with self.assertRaisesRegex(ValueError, "carve 0.2.4 does not satisfy 0.2.3"):
            self.update(text, packages)

    def test_ignores_a_commented_url(self):
        old = '    url "https://registry.npmjs.org/entities/-/entities-'
        text = formula(entities="9.0.0").replace(old, f'    # {old.strip()}6.0.1.tgz"\n{old}')
        with self.assertRaisesRegex(ValueError, r"entities 9\.0\.0 does not satisfy"):
            self.update(text, registry("0.2.3", {"parse5": "^7.3.0"}))

    def test_rejects_the_archive_of_another_package(self):
        text = formula().replace("/entities/-/entities-6.0.1", "/parse5/-/parse5-6.0.1")
        with self.assertRaisesRegex(ValueError, "entities resource does not download"):
            self.update(text, registry("0.2.3", {"parse5": "^7.3.0"}))

    def test_checks_both_ends_of_an_alias(self):
        packages = registry("0.2.3", {"parse5": "^7.3.0", "@scope/alias": "npm:entities@6.0.1"})
        link = '(libexec/"node_modules/{}").install_symlink libexec/"node_modules/{}" => "alias"\n'
        self.assertFalse(self.update(formula() + link.format("@scope", "entities"), packages)[2])
        with self.assertRaisesRegex(ValueError, "@scope/alias is not linked to entities"):
            self.update(formula() + "  # " + link.format("@scope", "entities"), packages)
        for scope, target in (("@other", "entities"), ("@scope", "parse5")):
            with self.subTest(scope=scope, target=target), \
                    self.assertRaisesRegex(ValueError, "@scope/alias is not linked to entities"):
                self.update(formula() + link.format(scope, target), packages)


if __name__ == "__main__":
    unittest.main()
