# homebrew-carve

[![CI](https://img.shields.io/github/actions/workflow/status/markup-carve/homebrew-carve/tests.yml?branch=main&label=CI)](https://github.com/markup-carve/homebrew-carve/actions/workflows/tests.yml)
[![Release](https://img.shields.io/github/v/release/markup-carve/homebrew-carve)](https://github.com/markup-carve/homebrew-carve/releases/latest)
[![License](https://img.shields.io/badge/license-MIT-blue)](LICENSE)

Homebrew tap for the [Carve markup language](https://markup-carve.github.io/carve/) CLI for Carve 0.2 documents.

```bash
brew install markup-carve/carve/carve
brew install markup-carve/carve/crv2pdf
```

`carve` is the Rust 0.2 command-line renderer. It reads Carve
source from a file or stdin and writes HTML, Markdown, plain text or
ANSI-colored terminal output.

```bash
carve README.crv > README.html
echo '# Hello /Carve/' | carve
```

`carve` 0.2.3 also ships opt-in Git diff and merge drivers. Diffs list
document tree changes and skip rewrapped prose; merges combine independent
edits. Installing the formula does not turn them on. Add the attributes, then
configure each clone once:

```bash
echo '*.crv diff=carve merge=carve' >> .gitattributes
git config --local diff.carve.command 'carve git diff'
git config --local merge.carve.driver 'carve git merge --markers %O %A %B %P'
```

The [carve-rs README](https://github.com/markup-carve/carve-rs#semantic-git-diffs-and-merges-with-carve-rs)
explains conflicts, exit codes and `git diff --no-ext-diff`.

`crv2pdf` renders Carve 0.2 documents to a paginated PDF through headless Chrome, and to
standalone HTML, Markdown or text from the same pipeline. It arrives with a
Carve engine already beside it, so nothing has to be npm- or composer-installed
first. HTML and PDF output need Python 3. PDF output additionally needs Chrome and the
Python `websocket-client` package. Pygments adds optional code highlighting;
`brew info crv2pdf` lists them all.

```bash
crv2pdf report.crv report.pdf
crv2pdf --html report.crv
crv2pdf --help
```

## What lives here

Two formulae, maintained in two different ways.

`Formula/carve.rb` is **generated**, not hand-maintained. The release workflow
in [markup-carve/carve-rs](https://github.com/markup-carve/carve-rs) builds the
platform archives, publishes them as release assets with a `.sha256` sidecar
each, then rewrites the formula to point at those exact bytes and commits it
here. Editing that formula by hand works until the next release overwrites it.

Platforms it covers: macOS on Apple silicon, macOS on Intel, and Linux on
x86-64 and ARM64 (glibc). The release also carries a musl Linux archive and a Windows
archive, which Homebrew does not install; take those from the
[releases page](https://github.com/markup-carve/carve-rs/releases) directly.

`Formula/crv2pdf.rb` is hand-written. To update it, set the release archive
URL and its SHA256 after carve-pdf publishes the tag, and drop any backport
patch and `revision` the new release makes obsolete. When the JavaScript
engine changes, run `python3 scripts/update-carve-js.py`. It pins the newest
published carve-js and raises `revision`, or names the npm resources that have
to change first. The formula stages these resources without network
access during its build. The source archive
contains the same scripts and themes on every platform.

## Reporting a problem

A formula that fails to install is a bug in the repository the formula points
at, not in this one. For `carve` that is
[carve-rs](https://github.com/markup-carve/carve-rs/issues), which owns both
the workflow and the binary. For `crv2pdf` it is
[carve-pdf](https://github.com/markup-carve/carve-pdf/issues).
