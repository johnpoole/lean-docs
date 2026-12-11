# Process for a new document

The steps used for every document in this repository, in order.

1. **Read the whole source.** Extract the text, and check for pages where the
   extraction missed text (compare against OCR). Read figures that carry
   content. Never work from secondhand coverage.
2. **Catalogue neutrally.** One entry per unit the document itself defines
   (a lettered policy, a commitment sentence), in document order, with page,
   a short verbatim quote and its logical or modal form. No test cases chosen
   in advance. Keep the catalogue as a table in `<project>/viewer/` and check
   by script that every quote appears verbatim in the source text.
3. **Generate the Lean project** from that table: the catalogue, counts
   asserted as theorems, and mechanical checks. Anything that goes beyond a
   neutral pass (targeted questions, outside assumptions) goes in separate
   files and is labelled as such in the README.
4. **Build.** Run `lake build` and keep the log:
   - locally in the laptop sandbox with `tools/local_build.sh <project>`, or
   - on any machine with Lean installed: `lake build > build.log 2>&1`.
5. **Build the results page from the shared template:**
   `python tools/build_viewer.py <project> <path-to-build.log>`.
   This reads the log, records which axioms each headline theorem uses in
   `<project>/viewer/axioms.json`, and writes `<project>/viewer/index.html`
   from `tools/template.html`. A failed build produces a page marked
   "Not built yet".
6. **Publish** `<project>/viewer/index.html` as the project's artifact.
7. **Write the README**: scope and what was chosen by the formalizer, status,
   what Lean does and does not check, results with theorem names, limits.

## What each project provides for the page

`<project>/viewer/viewer_data.py` with `TITLE`, `SEARCH` and
`data(built) -> dict`. The dict holds `meta`, `tiles`, `strip`, `forms`,
`filters`, `flagLabels`, `entries`, `parts`, `inputs`, `results`, `notes` and
`footnotes`. See either existing project for a worked example.

Every result listed in `results` needs a matching `#print axioms` line in the
project's root Lean file, or the page shows its axioms as pending.
