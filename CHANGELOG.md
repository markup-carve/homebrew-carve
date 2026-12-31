# Changelog

Each version records which formula versions the tap served when it was marked.
`brew install` reads the formulae from `main`, so a formula change reaches users
when it merges, not when a version is tagged.

## [Unreleased]

## [0.2.3] - 2026-12-31

The tap now installs carve-rs 0.2.5, and `crv2pdf` moves to carve-pdf 0.2.4 on carve-js 0.2.5. `crv2pdf` no longer overwrites your source files by mistake and explains its options with `--help`.

### Breaking

- One document expands at most 1,000 includes, in `carve` and in `crv2pdf`. Any further include stays as written, with a warning. Split larger documents (#45).

### Fixes

- `carve import` no longer writes a line such as `\{widths=,30}` above an imported HTML table. If you imported HTML with carve 0.2.4 from this tap, look for that line in your files (#46).
- `crv2pdf` refuses an output that is the input or another `.crv` or `.carve` file, as in `crv2pdf README.md b.crv`. It used to replace that file (#45).
- `carve fmt` escapes some text differently, for example `a \<b> c` for `a <b> c`. The rendered result stays the same. Run it again if `carve fmt --check` fails. `"Note:"` ends in a closing quote in both tools (#45).
- `crv2pdf` updates its HTML parser `parse5` to 8.1.1 for GHSA-wp8c-jm64-5g84 (#45).
- The `crv2pdf` install notes separate required from optional software. HTML needs Python 3; PDF also needs Chrome or Chromium and the Python `websocket-client` package. They also name the exact files to set for Mermaid diagrams and Chart.js charts (#40).

### Improvements

- `crv2pdf --help` (or `-h`) prints the usage, the options, the main environment variables and the tools each output format needs (#43).

**Full Changelog**: https://github.com/markup-carve/homebrew-carve/compare/0.2.2...0.2.3

## [0.2.2] - 2026-12-19

The tap now installs carve-rs 0.2.3, and `crv2pdf` moves to carve-pdf 0.2.3 on the carve-js 0.2.3 engine.

### Fixes

- When `carve` writes a document back, it keeps the spelling of untouched table rows, underlines that end in a tag and multiline image alt text. HTML import keeps code spans and stanzas in quotes and list items.
- `carve` diagnostics point at the exact place in the source, and lint positions stay right after a byte-order mark and with CRLF line ends.

### Improvements

- `carve git diff` and `carve git merge` are opt-in Git drivers. The README shows the `.gitattributes` line and the two `git config` commands that enable them (#37).
- `carve` accepts attributes on the opening line of a div or code fence, keeps frontmatter through HTML round trips, and makes style lint checks opt-in.
- `crv2pdf` carries attributes written after a code fence language or div name, such as `` ``` js {.x} `` or `::: note {.x}`, into its HTML and PDF output (#39).

**Full Changelog**: https://github.com/markup-carve/homebrew-carve/compare/0.2.1...0.2.2

## [0.2.1] - 2026-12-15

The tap now installs matching 0.2.2 versions of carve-rs, carve-pdf and carve-js.

### Fixes

- `crv2pdf` keeps comparisons such as `!==` intact in highlighted Carve snippets (#36).
- `crv2pdf` restores frontmatter metadata and extension rendering and keeps `<=>` as text (#34).
- `carve` preserves more list structure and styling when importing documents pasted from Word and Google Docs.

### Improvements

- With Chrome or Chromium, `crv2pdf --html --static` exports script-free HTML. Set `SOURCE_DATE_EPOCH` for reproducible PDF timestamps (#36).
- `crv2pdf` bundles carve-js 0.2.2 with two fewer runtime downloads (#35).
- `carve merge --keep-layout` retains the edited document's spacing.
- The README links to CI status, the latest release and the license (#33).

**Full Changelog**: https://github.com/markup-carve/homebrew-carve/compare/0.2.0...0.2.1

## [0.2.0] - 2026-12-04

The tap serves carve-rs 0.2.0 and installs carve-pdf 0.2.0 with the published carve-js 0.2.0 engine.

### Breaking

- Both commands now render Carve 0.2 documents. Upgrade 0.1 sources before rendering; headings no longer force a new PDF page, and the 0.1 autolink and inline footnote endnote extensions are gone.

### Fixes

- `crv2pdf` reports empty PDF exports and directory targets, and renders 0.2 tables, captions and containers in PDF and HTML.

### Improvements

- `crv2pdf` adds custom CSS and themes, citations, glossary links, indexes and highlighted code listings.
- The staged carve-js 0.2.0 engine includes its complete runtime dependency closure for offline Homebrew builds.

**Full Changelog**: https://github.com/markup-carve/homebrew-carve/compare/0.1.7...0.2.0

## [0.1.7]

The tap now installs carve-rs 0.1.14, and `crv2pdf` installs carve-pdf 0.1.6 on the carve-js 0.1.17 engine, so both follow the carve 0.1.14 spec.

### Breaking

- `crv2pdf`: a first-line `---` with no closing `---` is frontmatter that runs to the end of the file, as in the 0.1.14 engines (carve-pdf 0.1.6, markup-carve/carve#5016).

### Fixes

- `crv2pdf` prints in the document's body font instead of the browser serif default, uses one monospace stack for all code, and shows `[/]` and `[!]` task states with their own glyphs (carve-pdf 0.1.6, #28).

### Improvements

- `carve` installs carve-rs 0.1.14, which implements the carve 0.1.14 spec: native `|=` table headers with braced alignment such as `|={>}`, the `carve trace` command, and row and column selection on table includes.
- `crv2pdf` installs carve-pdf 0.1.6: bylines and default page footers follow frontmatter `lang`, and code listings longer than 15 lines split across pages (#28).
- `crv2pdf` stages carve-js 0.1.17, so PDF, HTML and Markdown output follow the carve 0.1.14 spec too (#26, #30).

**Full Changelog**: https://github.com/markup-carve/homebrew-carve/compare/0.1.6...0.1.7

## [0.1.6]

The tap now installs carve 0.1.13 and stages carve-js 0.1.15 for `crv2pdf`.

### Improvements

- Task lists in the CLI and PDF engine recognize progress `[/]`, blocked `[!]`, and open alias `[_]` states (#22).

**Full Changelog**: https://github.com/markup-carve/homebrew-carve/compare/0.1.5...0.1.6

## [0.1.5]

The tap now installs carve-pdf 0.1.5 and stages carve-js 0.1.14 for crv2pdf. The carve formula serves carve 0.1.12.

### Improvements

- `crv2pdf` installs carve-pdf 0.1.5.
- `crv2pdf` stages carve-js 0.1.14 (#20).
- `carve` installs carve 0.1.12.

**Full Changelog**: https://github.com/markup-carve/homebrew-carve/compare/0.1.4...0.1.5

## [0.1.4]

### Fixes

- `brew upgrade crv2pdf` picks up a newly staged engine: the formula revision moves with every engine pin, so an existing 0.1.4 install upgrades (#17).

### Improvements

- `crv2pdf` stages the carve-js 0.1.13 engine, after 0.1.12.
- `carve` follows carve-rs to 0.1.11.

## [0.1.3]

### Improvements

- `crv2pdf` stages the carve-js 0.1.12 engine, after 0.1.11 (#14).
- `carve` follows carve-rs to 0.1.10.

## [0.1.2]

### Improvements

- `crv2pdf` installs carve-pdf 0.1.4, its security release, from its release source archive, pinned by sha256, after serving 0.1.2 (#10, #11, #13).
- `crv2pdf` stages the carve-js 0.1.11 engine, after 0.1.10 (#9, #11).
- `carve` follows carve-rs to 0.1.9.

## [0.1.1]

### Improvements

- New `crv2pdf` formula for carve-pdf 0.1.1 (#4, #5).
- `carve` follows carve-rs to 0.1.7.

## [0.1.0]

- First release of the tap: the `carve` formula installs the prebuilt carve-rs 0.1.4 CLI on macOS and Linux.
