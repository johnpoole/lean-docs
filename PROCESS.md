# Process for a new document

The steps used for every document in this repository, in order.

1. **Read the whole source.** Extract the text, and check for pages where the
   extraction missed text (compare against OCR). Read figures that carry
   content. Never work from secondhand coverage.
   Where the document's checkable facts — its numbers, structures or
   identifiers — derive from a named external source (a standard, a manual, a
   cited dataset, or a companion artifact such as the document's own code
   repository), treat that source as part of what to retrieve: fetch it and
   read the parts the document leans on, so the figures it states can be
   checked against their authority in step 3 rather than only named. Where a
   source is paywalled or cannot be reached, name it as the authority and
   record that it was not retrieved.
2. **Catalogue neutrally.** One entry per unit the document itself defines
   (a lettered policy, a commitment sentence), in document order, with page,
   and a short verbatim quote. Record a strength label (must, should, may)
   only where the document itself defines those verbs and a check uses the
   label. Do not tally words or flag keywords: a word count says nothing
   about the document. No test cases chosen in advance. Keep the catalogue as a table in `<project>/viewer/` and check
   by script that every quote appears verbatim in the source text.
   Then **read every entry for meaning**: give each one a restatement in
   plain, equivalent words and a list of problems found in it (a term never
   defined, wording that reads two ways, something left out, disagreement
   with another place), empty if none. A script must fail if any entry has no
   restatement. Tallying the words an entry uses is not reading it.
   A restatement says what the entry says and adds no interpretation. For
   each term the document uses but never defines, note whether anything
   outside the document defines it (a statute, a manual, common usage) and
   name that source; do not supply a meaning. Where that source is the
   authority for a figure a check relies on, retrieve and cross-check it in
   the premise step (step 3), not merely name it.
   (`curling-rules-lean/viewer/analysis.py` is the model.)
3. **Generate the Lean project** from that table: the catalogue and
   mechanical checks. Assert a count as a theorem only when it proves
   coverage or carries a finding (entries catalogued, entries read, problems
   found), computed by script so a wrong count fails the build. Where the document has a
   glossary or definitions section, one of those checks lists by script every
   named term used in the body that is missing from it, and each term on that
   list is reviewed. Anything that goes beyond a
   neutral pass (targeted questions, outside assumptions) goes in separate
   files and is labelled as such in the README.
   **Check the premises.** Lean lists exactly what each result depends on.
   For every premise a result uses, record its kind, who or what checked it,
   the source, and a verdict, and show that on the page beside the result:
   - a rule from the document: compare the formal version against the full
     paragraph, by a second reader who has not seen the first encoding;
   - a fact the document states: check it by arithmetic or against a cited
     outside source;
   - an outside assumption: give its source, or label it unsupported;
   - a figure or structure the document takes from a named external standard
     or companion source (a spec, a manual, a cited dataset, the document's
     own code repository): retrieve that source (step 1) and cross-check the
     document's figure against it, recording the source, the requirement or
     location within it, and a verdict. This cross-check is targeted, not part
     of the neutral pass, so it goes in its own file; make each result tie the
     document's own encoded number to the external figure, not two values
     typed side by side, or it proves nothing. Where the source cannot be
     retrieved, name it as the authority and say it was not retrieved.
   **Outside standards must apply to the author.** Before testing a
   document against an outside standard, write down why that standard
   applies to the body that wrote the document: a law that binds it, its own
   policy or stated benchmark, or guidance written for bodies of its kind in
   its jurisdiction. A rule that binds some other body (another province's
   or country's law) is not a standard for this one and does not go in the
   results, however it was found. The page script refuses a standard with no
   stated reason.
   This check is judgement, not proof. Lean guarantees the list is complete,
   not that each item on it is right.
4. **Build.** Run `lake build` and keep the log:
   - locally in the laptop sandbox with `tools/local_build.sh <project>`, or
   - on any machine with Lean installed: `lake build > build.log 2>&1`.
5. **Build the results page from the shared template:**
   `python tools/build_viewer.py <project> <path-to-build.log>`.
   This reads the log, records which axioms each headline theorem uses in
   `<project>/viewer/axioms.json`, and writes `<project>/viewer/index.html`
   from `tools/template.html`. A failed build produces a page marked
   "Not built yet". The page states coverage by depth: how many units were
   counted, how many were read and restated, and how many were turned into
   logic.
6. **Publish** `<project>/viewer/index.html` as the project's artifact.
7. **Write the README**: scope and what was chosen by the formalizer, status,
   what Lean does and does not check, results with theorem names, limits.
   The limits, in the README and on both pages, say that every result
   assumes Lean's own logic is sound, which Lean cannot certify from inside.

## What each project provides for the page

`<project>/viewer/viewer_data.py` with `TITLE`, `SEARCH` and
`data(built) -> dict`. The dict holds `meta`, `tiles`, `strip`, `forms`,
`filters`, `flagLabels`, `entries`, `parts`, `inputs`, `results`, `notes`,
`footnotes` and `plain`. See any existing project for a worked example.

## The two pages

Every project gets two separate pages, each published as its own artifact:

- **`viewer/index.html`** from `tools/template.html`: the catalogue strip, the
  list of theorems and what each rests on. Written for someone who wants to
  check the work. The plain page does not change it.
- **`viewer/plain.html`** from `tools/template_plain.html`: the same results for a reader who does not know Lean.
  It comes from the `plain` key: `title`, `lead`, `statusOk`, `statusWait`,
  `short` (a few bullets), `kindsTitle`, `kindsNote`, `kinds` (one per form:
  `form`, `label`, `explain`), `findings` (each `title`, `text`, optional
  `quote`, `where`, and `ok: True` for things that checked out), optional
  `issuesTitle` and `issuesNote`, `limits`, and the three `lookup` strings.

Rules for the plain text: everyday words, no "theorem", "axiom" or
"formalization"; every finding traceable to a result on the detailed page; say
what the check cannot tell the reader; no judgement on whether the document
is good. The two pages do not link to or switch between each other.

Every result listed in `results` needs a matching `#print axioms` line in the
project's root Lean file, or the page shows its axioms as pending.
