# Hand-written formula for the platform-neutral carve-pdf source archive.
class Crv2pdf < Formula
  desc "Render Carve documents to paginated PDF, HTML, Markdown or text"
  homepage "https://github.com/markup-carve/carve-pdf"
  license "MIT"
  revision 1
  head "https://github.com/markup-carve/carve-pdf.git", branch: "main"

  stable do
    url "https://github.com/markup-carve/carve-pdf/archive/refs/tags/0.2.3.tar.gz"
    sha256 "ccf8e8fadf2058095c285b02b277372f701166f05d5e281096e80dcc6aa3ae2f"

    # Backport of --help from carve-pdf commit 361022a, adjusted to 0.2.3.
    # Remove this patch and the revision with the next carve-pdf release.
    patch :DATA
  end

  # The staged JavaScript renderer needs Node. PDF and HTML tools are listed
  # below because Markdown and text output work without them.
  depends_on "node"

  # Runtime packages for carve-js 0.2.3 and the PDF wrapper's KaTeX renderer.
  # Each archive is checked against npm integrity before computing its digest.
  resource "@djot/djot" do
    url "https://registry.npmjs.org/@djot/djot/-/djot-0.3.2.tgz"
    sha256 "169457ee34c2a442059dbf4abe0e8e166aac65d0dbed4aa9432aa4988a823abd"
  end

  resource "@markup-carve/carve" do
    url "https://registry.npmjs.org/@markup-carve/carve/-/carve-0.2.3.tgz"
    sha256 "5614b972bbe6ec6ac975000b5e84444bc83070815fd3b625c95f4e35931abf20"
  end

  resource "@types/debug" do
    url "https://registry.npmjs.org/@types/debug/-/debug-4.1.13.tgz"
    sha256 "19bb8d72e15e4fd407fb1d416aba3c42dde61fc9d50cdfdd313b85d351e56388"
  end

  resource "@types/ms" do
    url "https://registry.npmjs.org/@types/ms/-/ms-2.1.0.tgz"
    sha256 "a07f7b4d84e44bd8c55e44ee084f3529d5b3bbb2f212ef1749aced718bcb6c09"
  end

  resource "@types/unist" do
    url "https://registry.npmjs.org/@types/unist/-/unist-2.0.11.tgz"
    sha256 "367d955567082f39480be382e2d649ff65ab7ab8377e240841bade2df4dd123a"
  end

  resource "character-entities" do
    url "https://registry.npmjs.org/character-entities/-/character-entities-2.0.2.tgz"
    sha256 "0805c120e1147a250a87ed8752265b3bce7a76c44e9728dec1d11380e21fbc3d"
  end

  resource "character-entities-legacy" do
    url "https://registry.npmjs.org/character-entities-legacy/-/character-entities-legacy-3.0.0.tgz"
    sha256 "f36404294f0713ab8e3a08f133195d3085d0367816fc6c74136babcf90fdc988"
  end

  resource "character-reference-invalid" do
    url "https://registry.npmjs.org/character-reference-invalid/-/character-reference-invalid-2.0.1.tgz"
    sha256 "1c7cf768d20811f2e6e72b441986814c0264c668a19c73dd38ca10d66f3ecf02"
  end

  resource "commander" do
    url "https://registry.npmjs.org/commander/-/commander-8.3.0.tgz"
    sha256 "1b38e65f9229a84060ca5d041a58e3bc1ea374da6d933f9060ca86a67949c10b"
  end

  resource "debug" do
    url "https://registry.npmjs.org/debug/-/debug-4.4.3.tgz"
    sha256 "89c1ac9c946ee8905a875837114528e97eeae35e03be3190584b2216af43e4a7"
  end

  resource "decode-named-character-reference" do
    url "https://registry.npmjs.org/decode-named-character-reference/-/decode-named-character-reference-1.3.0.tgz"
    sha256 "b4399b50188513b31e4642b25437c9c309776aa34b6acb3eb18a0ee792e16f38"
  end

  resource "dequal" do
    url "https://registry.npmjs.org/dequal/-/dequal-2.0.3.tgz"
    sha256 "941d90d6629878167d10d2a05d8c6df8f8fa13acc826616abb49db63ac6a5c35"
  end

  resource "devlop" do
    url "https://registry.npmjs.org/devlop/-/devlop-1.1.0.tgz"
    sha256 "aed0b5ba97cc3aba851946766b1e4804e92a0d3b2051e047eed4e8bf508ecd5f"
  end

  resource "entities" do
    url "https://registry.npmjs.org/entities/-/entities-6.0.1.tgz"
    sha256 "a4de957ab0852f6c91eae59a6000ced5a25a04f0b6e1c3062fbad732a6b5479d"
  end

  resource "fault" do
    url "https://registry.npmjs.org/fault/-/fault-2.0.1.tgz"
    sha256 "1efd6a9cc6e284cbb7e3c285d15a9d424d930039f6772291457eb143795808e7"
  end

  resource "format" do
    url "https://registry.npmjs.org/format/-/format-0.2.2.tgz"
    sha256 "e3ff125b0cd4f74c3b03b5399d55f1c94d92ffeb706d7483c5ec437c2dc16076"
  end

  resource "is-alphabetical" do
    url "https://registry.npmjs.org/is-alphabetical/-/is-alphabetical-2.0.1.tgz"
    sha256 "85dddfd165e6ac37b3229c3b1c181b92d1fdde68fd5a46acf8b14696c9729f81"
  end

  resource "is-alphanumerical" do
    url "https://registry.npmjs.org/is-alphanumerical/-/is-alphanumerical-2.0.1.tgz"
    sha256 "b6f98de1bfab7ed76025357018b57593bacd2d177985cd04bbd2a5059d3ea92b"
  end

  resource "is-decimal" do
    url "https://registry.npmjs.org/is-decimal/-/is-decimal-2.0.1.tgz"
    sha256 "62b6375ccb0869ca7c26ccb1e5049de4c4f272157894360b50cf8466fc4c1beb"
  end

  resource "is-hexadecimal" do
    url "https://registry.npmjs.org/is-hexadecimal/-/is-hexadecimal-2.0.1.tgz"
    sha256 "6234c672b1134b6ebc8b162eb119a4b1beebc6cd9217bdc66b2b9822570f8d81"
  end

  resource "katex" do
    url "https://registry.npmjs.org/katex/-/katex-0.16.47.tgz"
    sha256 "ad2d1ab2f7fcc227019784320e8a2c5218ff6bb333b36df4136d10365ae29375"
  end

  resource "micromark" do
    url "https://registry.npmjs.org/micromark/-/micromark-4.0.3.tgz"
    sha256 "2f3f1e4dfc15279ffd246cb739200dd7ce823d047d9648938c3e3ee50be5ee02"
  end

  resource "micromark-core-commonmark" do
    url "https://registry.npmjs.org/micromark-core-commonmark/-/micromark-core-commonmark-2.0.4.tgz"
    sha256 "84979e673035ced9448b39f2c6eabc9d6d543b53ec211d1be77fedf72564a5eb"
  end

  resource "micromark-extension-directive" do
    url "https://registry.npmjs.org/micromark-extension-directive/-/micromark-extension-directive-4.0.0.tgz"
    sha256 "064cc0625b2edda63be217fab23413f9b8d12fbab78954e24bb9063faeed537b"
  end

  resource "micromark-extension-frontmatter" do
    url "https://registry.npmjs.org/micromark-extension-frontmatter/-/micromark-extension-frontmatter-2.0.0.tgz"
    sha256 "17829bf27004e242c15c1f5a2ff160f781700fa3ab9d7693cc0f6731f46ecc07"
  end

  resource "micromark-extension-gfm" do
    url "https://registry.npmjs.org/micromark-extension-gfm/-/micromark-extension-gfm-3.0.0.tgz"
    sha256 "35f3336120e336f7bf4737a93ca90b5549a353efc9496a31feec97215b756cf1"
  end

  resource "micromark-extension-gfm-autolink-literal" do
    url "https://registry.npmjs.org/micromark-extension-gfm-autolink-literal/-/micromark-extension-gfm-autolink-literal-2.1.0.tgz"
    sha256 "c26bf2024d0741030b554cd784413776291ab4904c1ab45a55fb98e66e5cc3bf"
  end

  resource "micromark-extension-gfm-footnote" do
    url "https://registry.npmjs.org/micromark-extension-gfm-footnote/-/micromark-extension-gfm-footnote-2.1.0.tgz"
    sha256 "a1b9858641efe4ddabf48062397663f9de3fdea1fb43b4c34faa9987eb6f2f8a"
  end

  resource "micromark-extension-gfm-strikethrough" do
    url "https://registry.npmjs.org/micromark-extension-gfm-strikethrough/-/micromark-extension-gfm-strikethrough-2.1.0.tgz"
    sha256 "e3d9e7b8ee5d45c4c49835d2172492a5bb34f304dc5efbb68294f69a16d1c762"
  end

  resource "micromark-extension-gfm-table" do
    url "https://registry.npmjs.org/micromark-extension-gfm-table/-/micromark-extension-gfm-table-2.1.2.tgz"
    sha256 "8398e26854cb955c07dfe6394203b9a491d4b77d0a23166102b7acd6030a63e1"
  end

  resource "micromark-extension-gfm-tagfilter" do
    url "https://registry.npmjs.org/micromark-extension-gfm-tagfilter/-/micromark-extension-gfm-tagfilter-2.0.0.tgz"
    sha256 "576e1be7c054b25c378e084482bc7fdd05c1a213b544866220b27fed82784128"
  end

  resource "micromark-extension-gfm-task-list-item" do
    url "https://registry.npmjs.org/micromark-extension-gfm-task-list-item/-/micromark-extension-gfm-task-list-item-2.1.0.tgz"
    sha256 "2af93a84aca7141d88f8967be748a2f84d5ac6dc7cdb14a62edcbbd8a27b11af"
  end

  resource "micromark-factory-destination" do
    url "https://registry.npmjs.org/micromark-factory-destination/-/micromark-factory-destination-2.0.1.tgz"
    sha256 "b4acd1721e4756a61f2482c3424344b8b01bdbf79180cf6e411ed491887bd8db"
  end

  resource "micromark-factory-label" do
    url "https://registry.npmjs.org/micromark-factory-label/-/micromark-factory-label-2.0.1.tgz"
    sha256 "c65fb436893844fb5be29814dc2528a596236423c4c7e5b1130cd49b5bae8c1d"
  end

  resource "micromark-factory-space" do
    url "https://registry.npmjs.org/micromark-factory-space/-/micromark-factory-space-2.1.0.tgz"
    sha256 "5218d07cfd00f867e94f4197c9aac409fb8ea17c26ab38a124f9dd79ba8b8a3d"
  end

  resource "micromark-factory-title" do
    url "https://registry.npmjs.org/micromark-factory-title/-/micromark-factory-title-2.0.1.tgz"
    sha256 "2e247f3d7ddef39cde036ee828a66ec410059b3963ce3e376160e48011f257b0"
  end

  resource "micromark-factory-whitespace" do
    url "https://registry.npmjs.org/micromark-factory-whitespace/-/micromark-factory-whitespace-2.0.1.tgz"
    sha256 "57dc50841f76fac5cf46e093b8325397079e10406febebb6c58a58e1528a4fec"
  end

  resource "micromark-util-character" do
    url "https://registry.npmjs.org/micromark-util-character/-/micromark-util-character-2.1.1.tgz"
    sha256 "bacefea968d21cedf290ec319ec92e2bc20e4f7b02f62cb4ad1e7b07c5a45185"
  end

  resource "micromark-util-chunked" do
    url "https://registry.npmjs.org/micromark-util-chunked/-/micromark-util-chunked-2.0.1.tgz"
    sha256 "a7b753059876eda10e9e14c024d1cf6eb3a2eb2021c79ef59fb483d72cda754a"
  end

  resource "micromark-util-classify-character" do
    url "https://registry.npmjs.org/micromark-util-classify-character/-/micromark-util-classify-character-2.0.1.tgz"
    sha256 "ae1040e3100c019e183e474cb7f174eb436d856013169a0c8783a52519bacced"
  end

  resource "micromark-util-combine-extensions" do
    url "https://registry.npmjs.org/micromark-util-combine-extensions/-/micromark-util-combine-extensions-2.0.1.tgz"
    sha256 "717cb91921ff540a2c776317f31ad005c3c45ec0ae1c188f1b99de621521b4b5"
  end

  resource "micromark-util-decode-numeric-character-reference" do
    url "https://registry.npmjs.org/micromark-util-decode-numeric-character-reference/-/micromark-util-decode-numeric-character-reference-2.0.2.tgz"
    sha256 "cd26a08f068727f3cc892e8f2549b85065362bd920506649386c791fe349db98"
  end

  resource "micromark-util-decode-string" do
    url "https://registry.npmjs.org/micromark-util-decode-string/-/micromark-util-decode-string-2.0.1.tgz"
    sha256 "09ab2cda2d2f4fec4e3b829042866fa3d619d4c48c895233495a4ac49f325059"
  end

  resource "micromark-util-edit-map" do
    url "https://registry.npmjs.org/micromark-util-edit-map/-/micromark-util-edit-map-1.0.0.tgz"
    sha256 "da60526f11a9853fdc86c18ceaa8eb7b5058c2537433e66b6ba7cf9d24cac334"
  end

  resource "micromark-util-encode" do
    url "https://registry.npmjs.org/micromark-util-encode/-/micromark-util-encode-2.0.1.tgz"
    sha256 "c553824f256f5f99f8f8b172d25caa7b2270ece5a00774cd1dbbc8bf9cd9090a"
  end

  resource "micromark-util-html-tag-name" do
    url "https://registry.npmjs.org/micromark-util-html-tag-name/-/micromark-util-html-tag-name-2.0.1.tgz"
    sha256 "9d56df2779bb23785d208136430484ccedca4378bd36976c4793ace4c1cae077"
  end

  resource "micromark-util-normalize-identifier" do
    url "https://registry.npmjs.org/micromark-util-normalize-identifier/-/micromark-util-normalize-identifier-2.0.1.tgz"
    sha256 "6687cbaaa6a420bad0e5ca2ea0dfaea409ba8dc9e13ca03059291da8b68ceb2d"
  end

  resource "micromark-util-resolve-all" do
    url "https://registry.npmjs.org/micromark-util-resolve-all/-/micromark-util-resolve-all-2.0.1.tgz"
    sha256 "f7c8f03bdbdb16113879dadabc7091aa4277a1c106f202e05af164a917964555"
  end

  resource "micromark-util-sanitize-uri" do
    url "https://registry.npmjs.org/micromark-util-sanitize-uri/-/micromark-util-sanitize-uri-2.0.1.tgz"
    sha256 "8fcf4cf2900f807194fc89fb3e4dd5e5b28143cb44e55955a9f31d764264547e"
  end

  resource "micromark-util-subtokenize" do
    url "https://registry.npmjs.org/micromark-util-subtokenize/-/micromark-util-subtokenize-2.1.0.tgz"
    sha256 "10aca3d9ae4d1776f029fa6dbf5d9706291cbafc55ff39ba88141e65b7c59a8b"
  end

  resource "micromark-util-symbol" do
    url "https://registry.npmjs.org/micromark-util-symbol/-/micromark-util-symbol-2.0.1.tgz"
    sha256 "d8d698fae34d4e5bcdc5caf552449dea8aa46709dc76caea815c931cbd61e222"
  end

  resource "micromark-util-types" do
    url "https://registry.npmjs.org/micromark-util-types/-/micromark-util-types-2.0.3.tgz"
    sha256 "766abb7b986c167f5d00feb235344b491241bb6299a04fe83f027e13239862f9"
  end

  resource "ms" do
    url "https://registry.npmjs.org/ms/-/ms-2.1.3.tgz"
    sha256 "f6616e15e530ed552f9daa2d3ce71963947c6bc7c98c9b64fd3e673fd02622c6"
  end

  resource "parse-entities" do
    url "https://registry.npmjs.org/parse-entities/-/parse-entities-4.0.2.tgz"
    sha256 "2edcf2a9a2095627bad46b524ae17dff2c97ab4dd13fccc34e2dc407b2a87304"
  end

  resource "parse5" do
    url "https://registry.npmjs.org/parse5/-/parse5-7.3.0.tgz"
    sha256 "9316ca7af41da9e85071b62b9605aa0a6aaeb0463f833c29e7a331e7898f0420"
  end

  def install
    libexec.install "crv2pdf.sh", "lib", "themes"
    (libexec/"crv2pdf.sh").chmod 0755

    # Keep npm package paths so scoped imports and transitive dependencies resolve.
    resources.each do |package|
      package.stage { (libexec/"node_modules"/package.name).install Dir["*"] }
    end

    # npm installs the same Djot package under both names.
    (libexec/"node_modules/@markup-carve").install_symlink libexec/"node_modules/@djot/djot" => "djot-importer"

    (bin/"crv2pdf").write_env_script libexec/"crv2pdf.sh",
                                     PATH: "#{formula_opt_bin("node")}:$PATH"
  end

  def caveats
    <<~EOS
      Markdown and plain text work as installed. This formula deliberately does
      not pull in the software that the other outputs need.

      Required (crv2pdf stops with an error without them):

        python3            HTML and PDF output.
        Chrome or Chromium PDF and --html --static. Set CHROME_BIN to point at one.
        websocket-client   PDF and --html --static: pip install websocket-client

      Optional:

        Pygments           highlighted code fences; without it they render plain.
        inotify-tools      --watch wakes on a save; without it, a 1s poll.

      Chrome is a cask on macOS and not in Homebrew at all on Linux, so PDF
      needs one step outside brew either way.

      Math uses the bundled KaTeX. Set CARVE_KATEX to its dist directory to
      override it. For Mermaid diagrams and Chart.js charts, install the npm
      packages and set each variable to the full path of its file:

        CARVE_MERMAID      node_modules/mermaid/dist/mermaid.min.js
        CARVE_CHART        node_modules/chart.js/dist/chart.umd.js

      Otherwise they print as source. The guide lists every variable:
        https://github.com/markup-carve/carve-pdf/blob/main/docs/guide.md#environment
    EOS
  end

  test do
    assert_path_exists libexec/"node_modules/katex/dist/katex.min.js"
    assert_path_exists libexec/"node_modules/katex/dist/katex.min.css"

    (testpath/"doc.crv").write <<~CRV
      # Heading

      A paragraph with *strong* text.

      - one
      - two

      |={<} Item |={>} Qty |
      | apples | 3 |
    CRV

    system bin/"crv2pdf", "--md", testpath/"doc.crv", testpath/"doc.md"
    assert_match "Heading", (testpath/"doc.md").read
    assert_match "one", (testpath/"doc.md").read
    # Prove the staged engine renders native Carve 0.2 table headers.
    assert_match "| :--- | ---: |", (testpath/"doc.md").read

    system bin/"crv2pdf", "--txt", testpath/"doc.crv", testpath/"doc.txt"
    assert_match "Heading", (testpath/"doc.txt").read

    assert_match(/^crv2pdf \d+\.\d+\.\d+$/, shell_output("#{bin}/crv2pdf --version"))

    help = shell_output("#{bin}/crv2pdf --help")
    assert_match "crv2pdf <input.crv> [output] [options]", help
    assert_match "Required tools:", help
    %w[
      --pdf --html --md --txt --format --static --out-dir --watch --css --theme
      --include-root --no-includes --allow-remote --link-base --plantuml-jar
      --plantuml-server --version --help
    ].each { |option| assert_match(/^  (-\w, )?#{option}\b/, help) }
    assert_equal help, shell_output("#{bin}/crv2pdf -h")
    # The caveats tell users to set these two.
    assert_match(/^  CARVE_MERMAID\b/, help)
    assert_match(/^  CARVE_CHART\b/, help)
  end
end

__END__
--- a/crv2pdf.sh
+++ b/crv2pdf.sh
@@ -72,12 +72,94 @@
 META_FILE=""
 THEME=""
 POS=()
-usage() { echo "usage: crv2pdf <input.crv> [output] [--pdf|--html|--md|--txt] [--static[=vector|images] with --html] [--css FILE]... [--theme NAME|DIR] [--watch] [--out-dir DIR] [--include-root DIR] [--no-includes] [--allow-remote] [--link-base URL] [--plantuml-jar PATH|--plantuml-server URL] [--version]" >&2; exit 2; }
+usage() { echo "usage: crv2pdf <input.crv> [output] [--pdf|--html|--md|--txt] [--static[=vector|images] with --html] [--css FILE]... [--theme NAME|DIR] [--watch] [--out-dir DIR] [--include-root DIR] [--no-includes] [--allow-remote] [--link-base URL] [--plantuml-jar PATH|--plantuml-server URL] [--version] [--help]" >&2; exit 2; }
+show_help() {
+  cat <<'HELP'
+crv2pdf - render Carve (.crv) documents to PDF, HTML, Markdown or plain text
+
+Usage:
+  crv2pdf <input.crv> [output] [options]
+  crv2pdf <a.crv> <b.crv>... [--out-dir DIR] [options]    several inputs
+  crv2pdf --watch <input.crv> [output] [options]          rebuild on change
+
+Without an output name, the result is written next to the input.
+
+Output format:
+  --pdf                  paginated PDF (default)
+  --html                 standalone styled HTML document
+  --md                   Markdown
+  --txt                  plain text
+  --format FORMAT        the same choice by name: pdf, html, md or txt
+  --static[=vector]      with --html: render in Chrome and remove scripts
+  --static=images        the same, with formulas and diagrams as PNG images
+
+Output and watching:
+  --out-dir DIR          write the output files to DIR; every name given is an
+                         input then
+  -w, --watch            rebuild when a source changes; takes a single input,
+                         a second name is the output file and is overwritten
+
+Styling:
+  --css FILE             add a stylesheet (repeatable)
+  --theme NAME|DIR       use a bundled theme or a theme directory
+
+Includes, images and links:
+  --include-root DIR     directory that includes must stay in, also allowed for
+                         images (default: the input's directory)
+  --no-includes          leave {{ path }} directives as written
+  --allow-remote         also fetch http(s) images for PDF and --static output
+  --link-base URL        resolve relative links against URL
+
+PlantUML (off by default):
+  --plantuml-jar PATH    render PlantUML with a local jar
+  --plantuml-server URL  send PlantUML source to a server
+
+Other:
+  -V, --version          print the version
+  -h, --help             print this help
+  --                     treat everything after it as file names
+
+Required tools:
+  Node.js 20+ or PHP 8.2+, with a Carve 0.2 engine (0.2.1 or later)
+                         every format
+  python3                --pdf, --html
+  websocket-client (Python package)
+                         --pdf, --html --static
+  Chrome or Chromium     --pdf, --html --static
+
+Optional tools:
+  Pygments (Python package)
+                         highlighted code
+  KaTeX, Mermaid, Chart.js and other npm packages
+                         math, diagrams and charts
+  java                   --plantuml-jar
+  inotifywait            faster --watch
+
+Environment variables:
+  CARVE_RENDERER         js, php or auto (default: auto, which tries js first)
+  CARVE_JS               carve-js checkout or dist/index.js
+  CARVE_PHP_AUTOLOAD     Composer autoloader that provides carve-php
+  CARVE_KATEX            KaTeX dist directory
+  CARVE_MERMAID          full path of mermaid.min.js, for diagrams
+  CARVE_CHART            full path of chart.umd.js, for charts
+  CARVE_PLANTUML_JAR     default for --plantuml-jar
+  CARVE_PLANTUML_SERVER  default for --plantuml-server
+  CARVE_SMART_LOCALE     locale for smart quotes (default: en)
+  CARVE_PDF_FOOTER       footer text with {page} and {pages}; empty disables it
+  CHROME_BIN             Chrome or Chromium binary
+  CARVE_CHROME_NO_SANDBOX=1
+                         start Chrome without its sandbox
+
+More options and all variables:
+  https://github.com/markup-carve/carve-pdf/blob/main/docs/guide.md
+HELP
+}
 need_value() {  # need_value <flag> <remaining args...>
   [ $# -ge 2 ] || { echo "crv2pdf: $1 needs a value" >&2; usage; }
 }
 while [ $# -gt 0 ]; do
   case "$1" in
+    --help|-h) show_help; exit 0 ;;
     --version|-V) echo "crv2pdf $CRV2PDF_VERSION"; exit 0 ;;
     --pdf|--html|--md|--txt) FORMAT="${1#--}" ;;
     --static|--static=vector) STATIC=1 ;;
