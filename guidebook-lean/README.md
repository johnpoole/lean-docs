# Guidebook for Great Communities in Lean 4

A Lean 4 formalization of *The Guidebook for Great Communities* (City of
Calgary, proposed March 2020, 147-page PDF), with consistency checks.

Only the document's own text and figures were used. Page numbers are the
printed page numbers (PDF page minus 2).

## Scope: what was asked and what was chosen

The request was to run the same process used on an earlier document: a
neutral pass with no questions picked in advance. Two things in this project
were the formalizer's choices, not the requester's:

- **The unit.** One entry per lettered policy (2.1 a to 4.4 o), sorted by the
  force the Guidebook gives its own words in policy 4.4. That fit this
  document better than the "every sentence with will" rule used before.
- **The kinds of check in Part 2.** Cross-references, stated numbers, lists
  mixing "or" and "and", introduction versus policy, and the Appendix
  examples. Within each kind, every instance found is listed, none skipped.

## Status

**Compiled.** `lake build` succeeded on 2026-12-11 with Lean 4.36.0, with no
errors, first on GitHub Actions and then locally. The headline results depend
on no axioms or only on `propext`, one of Lean's standard built-in axioms. No
project-specific axiom is used.

Two tamper tests were also run on a copy: changing the stated policy count
from 243 to 244, and marking policy 2.25 a as "must". The build failed both
times, so the count theorems do check the catalogue.

To re-check, run `lake build` in the project folder.

## What Lean does and does not check

Lean checks that the theorems follow from the data in these files. It does
not check that the data matches the document. Three things were done by hand:

1. Recording which directive words each policy uses.
2. Pairing introductory sentences with the policy on the same subject.
3. Reading Figure 30 and the Appendix 1 examples.

One thing was checked by script, not by hand: every quote in the catalogue
appears verbatim in the PDF's text. The PDF's text extraction missed five
pages (printed 15, 89, 92, 93, 115); those were read by OCR and contain no
lettered policies.

## Layout

| File | Contents |
| --- | --- |
| `Guidebook/Structure.lean` | The 14 categories, 6 policy modifiers, 5 scales, where modifiers apply, storey limits, transit distances |
| `Guidebook/Catalogue.lean` | Part 1. All 243 lettered policies in order, with counts |
| `Guidebook/Checks.lean` | Part 2. The mechanical checks |
| `viewer/` | The results page (`index.html`), the catalogue table and the scripts that generate the Lean catalogue. The page is built from the shared template by `tools/build_viewer.py` at the repo root |

## Part 1: the catalogue

The Guidebook defines the force of its words in policy 4.4:

- 4.4 n: "shall", "will", "must" or "require" apply "to all situations
  without exception".
- 4.4 m: "should" policies apply in all situations unless clearly shown to be
  not reasonable, practical or feasible.
- Nothing is said about "may", "encouraged", "consider", "explore", or
  policies that use none of these words.

| Measure | Count | Theorem |
| --- | --- | --- |
| Lettered policies | 243 | `catalogue_size` |
| Policy sections | 53 | `section_count` |
| Use "shall", "must" or "require" | 14 | `count_strict` |
| Use "should" and no stronger word | 139 | `count_should_not_strict` |
| Use neither | 90 | `count_no_defined_force_strict_reading` |
| Use "will" | 18 | `count_will` |
| Apply without exception if "will" counts, as 4.4 n says | 30 | `count_literal_mandatory` |
| Use "may" | 37 | `count_may` |
| Use "encourage" or "encouraged" | 34 | `count_encourage` |
| Use "consider" or "explore" | 24 | `count_consider` |
| Use no directive word at all | 21 | `count_no_directive_word` |

The three classes (strict, should, neither) cover every policy exactly once
(`classes_partition`).

**The 14 policies that apply without exception:**

| Policy | Page | Quote |
| --- | --- | --- |
| 2.14 d | 67 | "Without substantial mitigations, this category must not be located next to Neighbourhood areas" |
| 2.17 c | 73 | "Development in Commercial Flex areas must provide" |
| 2.21 b | 77 | "an amendment to the plan will be required to determine the appropriate urban form category" |
| 2.21 c | 77 | "the plan must be amended to add the relevant scales at the planning application stage" |
| 2.26 d | 84 | "must demonstrate a high standard of architectural creativity and excellence" |
| 2.29 c | 86 | "A local area plan shall contain a vision for the future of a community" |
| 2.29 d | 86 | "A local area plan shall contain applicable urban form categories, scales and any policy modifiers" |
| 2.29 e | 86 | "A local area plan shall contain strategies for achieving the vision of the plan" |
| 3.11 c | 103 | "photo documentation of the historic property shall be obtained" |
| 4.4 f | 121 | "The policies within this Guidebook shall be monitored over time" |
| 4.4 g | 121 | "these policies shall be updated through the Guidebook amendment process" |
| 4.4 h | 121 | "the applicant shall submit the supporting information necessary" |
| 4.4 m | 122 | "Proposed alternatives must be to the satisfaction of The City" |
| 4.4 o | 122 | "Detailed site conditions or constraints must be assessed on a case-by-case basis" |

**On "will".** Most uses of "will" in the policies read as description, for
example "areas of a community that will have the following characteristics".
Policy 4.4 n makes no such distinction. Four policies have "will" as their
only word with defined force: 2.7 b, 2.11 a, 2.12 a, 4.4 l.

## Part 2: mechanical checks

**Cross-references.** The text cites policies by number 39 times
(ranges expanded). Two point at policies that do not exist: "policies 2.32"
on p.58 and "policies 2.31" on p.78. Chapter 2 ends at 2.30
(`dangling_count`, `dangling_are_2_31_and_2_32`). The three references to a
specific letter resolve (`letter_refs_resolve`).

**Introduction versus policy.** Policy 4.4 l says that where intent text and
a policy are inconsistent, the policy takes precedence. Every sentence
outside the lettered policies that states a requirement with "must" or
"require":

| Page | Introductory text | Paired policy | Policy strength |
| --- | --- | --- | --- |
| 72 | "Active Frontage areas require active uses at grade" | 2.16 c | should |
| 73 | "requires at-grade units that can accommodate future commercial activities" | 2.17 c | mandatory |
| 75 | "care and attention to the public park or open space design is also required" | none | no policy |
| 83 | "portions of a building above twelve storeys must be expressed in a narrow tower form" | 2.25 a | should |
| 84 | "portions of a building above twelve storeys must be expressed in a narrow tower form" | 2.26 b | should |
| 102 | "must demonstrate compliance with the limited-term development policies" | 3.10 a | should |
| 106 | "must be able to safely and conveniently move around the city" | 3.16 to 3.19 | should |
| 109 | "The design of pedestrian routes must accommodate people of all abilities" | 3.16 a | should |
| 110 | "The design of cycling routes must accommodate people of all abilities" | 3.17 a | should |
| 112 | "must be functional, safe and efficient however people choose to move" | 3.19 a | should |

In 8 of 10 the introduction is mandatory and the policy
is "should" (`intent_stronger_than_policy`). Under 4.4 l only
1 of these requirements stays mandatory
(`requirements_surviving_4_4_l`).

**Lists mixing "or" and "and".** Policy 2.27 a (p.85), on approving a
building above its scale limit, is the only lettered policy whose list uses
both. Reading A: site constraints alone are enough. Reading B: site
constraints or advancing the Guidebook's goals, plus design excellence,
equivalent off-site impact and mitigated shadowing in every case. The
readings differ (`readings_2_27_differ`) and agree when the last three
conditions hold (`readings_2_27_agree_when_iii_iv_v`).

**Where modifiers apply.** The document states this in three places: each
category's page, each modifier's page, and Figure 30. All three agree
(`applicability_sources_agree`). The wording of policy 2.17 a is wider than
all three: it says Commercial Flex modifies "Neighbourhood Commercial urban
form categories", which takes in Commercial Local, and the lists limit it to
Major and Minor (`one_wording_mismatch`).

**Stated counts.** Fourteen categories, three Commercial, three Housing,
three Civic and Recreation, two Industrial, six modifiers, five scales: all
match the enumerations. Every category has exactly one purpose.

**Storey limits.** Each scale's figure is the same in Figure 32, the
introduction and the policy (`scale_figures_agree`). From 1 to 100 storeys
there is no gap (`no_gap_in_scales`); High and Tall meet at 26 and 27 without
overlap (`high_and_tall_do_not_overlap`). The caps are "or less", so a
two-storey building fits four of the five scales
(`two_storeys_fit_four_scales`): the scales set ceilings, not bands.

**Transit distances.** The 300 m core zone plus the 300 m transition zone
equals the 600 m in policy 4.3 (`zones_add_up`).

**Appendix 1 examples.** Non-statutory under 4.4 c. Of eight worked examples,
one names a category that is not among the fourteen, "Industrial Core
General" (`examples_with_unknown_category`); one applies Vehicle-Oriented at
a high activity level, where policy 2.20 b says lower activity
(`vehicle_oriented_at_high_activity`); and one gives an activity level to an
Industrial category, where p.21 limits activity levels to Neighbourhood and
Civic and Recreation categories (`activity_level_outside_scope`).

## Limits

- The catalogue records which words a policy uses. It does not model what
  each policy requires, so it cannot find two policies that conflict in
  substance.
- A policy with sub-items is one entry. If any sub-item uses a word, the
  entry records it.
- The storey checks cover 1 to 100 storeys, not every possible number.
- Coding rules: "should be considered" and "should be encouraged" count as
  "should"; "may be required" counts as "may"; the noun "requirements" is not
  counted.

## Noticed while reading, not formalized

These were seen in the text and are listed for completeness. No theorem
covers them.

- Category names vary: "Industrial Core General" and "Industrial Core"
  appear in the Appendix and page margins; the classification calls it
  "Industrial General".
- The List of Figures calls Figure 31 "Future Planning"; its caption is
  "Comprehensive Planning Site".
- Policy 2.8 a lists "no off-site impacts" as a characteristic of
  Neighbourhood Industrial Transition areas; 2.8 e asks development there to
  produce "minimal" impacts.
