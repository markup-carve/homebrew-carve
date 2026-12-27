"""Run the release workflow's shell steps against a substitute for `gh`."""
import json
import os
import re
import subprocess
import tempfile
import textwrap
import unittest
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
WORKFLOW = (ROOT / ".github/workflows/release.yml").read_text(encoding="utf-8")
NOTES_STEP = "The draft exists, has notes, and names what the tap serves"
PUBLISH_STEP = "Un-draft the release for this version"

GH_STUB = r"""#!/usr/bin/env bash
echo "$*" >> "$GH_LOG"
filter=.
while [ $# -gt 0 ]; do
  if [ "$1" = --jq ]; then filter="$2"; fi
  shift
done
jq -rc "($filter) // \"\"" "$RELEASES"
"""


def step_script(name):
    pattern = rf"^( +)- name: {re.escape(name)}\n.*?^\1  run: \|\n((?:\1    [^\n]*\n|\n)+)"
    return textwrap.dedent(re.search(pattern, WORKFLOW, re.M | re.S).group(2))


def formula_versions():
    rust = (ROOT / "Formula/carve.rb").read_text(encoding="utf-8")
    pdf = (ROOT / "Formula/crv2pdf.rb").read_text(encoding="utf-8")
    return (
        re.search(r"carve-rs/releases/download/([^/]+)/", rust).group(1),
        re.search(r"carve-pdf/archive/refs/tags/(.+)\.tar\.gz", pdf).group(1),
        re.search(r"@markup-carve/carve/-/carve-(.+)\.tgz", pdf).group(1),
    )


def notes(suffix="", end="."):
    rust, pdf, js = formula_versions()
    return f"Tap ships carve-rs {rust}{suffix}, carve-pdf {pdf}{suffix} and carve-js {js}{suffix}{end}"


def release(body, draft=True, tag="9.9.9"):
    return {"id": 1, "tag_name": tag, "draft": draft, "body": body}


class ReleaseWorkflowTest(unittest.TestCase):
    def run_step(self, name, releases):
        with tempfile.TemporaryDirectory() as tmp:
            stub = Path(tmp, "gh")
            stub.write_text(GH_STUB, encoding="utf-8")
            stub.chmod(0o755)
            Path(tmp, "releases.json").write_text(json.dumps(releases), encoding="utf-8")
            log = Path(tmp, "log")
            env = dict(
                os.environ,
                PATH=f"{tmp}{os.pathsep}{os.environ['PATH']}",
                GH_LOG=str(log),
                RELEASES=str(Path(tmp, "releases.json")),
                GITHUB_REPOSITORY="owner/tap",
                VER="9.9.9",
            )
            result = subprocess.run(
                ["bash", "--noprofile", "--norc", "-eo", "pipefail", "-c", step_script(name)],
                cwd=ROOT, env=env, capture_output=True, text=True, check=False,
            )
            return result.returncode, result.stdout + result.stderr, log.read_text(encoding="utf-8")

    def test_accepts_a_draft_naming_every_version(self):
        rust, pdf, js = formula_versions()
        listed = f"Versions served by this tap:\n- carve-rs {rust}\n- carve-pdf {pdf}\n- carve-js {js}"
        for body in (notes(), notes(end=""), notes(", new"), listed):
            with self.subTest(body=body):
                code, output, _ = self.run_step(NOTES_STEP, [release(body)])
                self.assertEqual(code, 0, output)

    def test_rejects_a_missing_or_published_release(self):
        for releases in ([], [release(notes(), draft=False)], [release(notes(), tag="9.9.8")]):
            with self.subTest(releases=releases):
                code, output, _ = self.run_step(NOTES_STEP, releases)
                self.assertEqual(code, 1, output)
                self.assertIn("no draft release for 9.9.9", output)

    def test_prefers_the_draft_over_a_published_release(self):
        code, output, _ = self.run_step(NOTES_STEP, [release("", draft=False), release(notes())])
        self.assertEqual(code, 0, output)

    def test_rejects_a_longer_version(self):
        for suffix in ("0", ".1", "-rc.1", "+build", "rc1"):
            with self.subTest(suffix=suffix):
                code, output, _ = self.run_step(NOTES_STEP, [release(notes(suffix))])
                self.assertEqual(code, 1, output)
                self.assertIn("do not mention the formula version(s)", output)

    def test_publishing_without_a_draft_fails(self):
        for releases in ([], [release(notes(), draft=False)]):
            with self.subTest(releases=releases):
                code, output, log = self.run_step(PUBLISH_STEP, releases)
                self.assertEqual(code, 1, output)
                self.assertNotIn("PATCH", log)


if __name__ == "__main__":
    unittest.main()
