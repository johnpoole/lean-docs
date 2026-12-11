# The Rules of Curling in Lean

A Lean 4 formalization of *The Rules of Curling and Rules of Competition*
(World Curling, 1 September 2026; 64-page PDF). Curling Canada adopted this
rulebook from the 2026-27 season.

## Scope, and what the formalizer chose

`Curling/Catalogue.lean` and `Curling/Checks.lean` are the neutral pass. No
question was picked in advance. The unit is the document's own: one entry per
lettered paragraph, R1 (a) to C10 (h), plus the numbered items under Minimum
Standards and Eligibility.

`Curling/Game.lean` is not part of the neutral pass. It writes a few rules as
definitions and proves what follows.

Chosen by the formalizer (Claude), not by the rulebook or by John:

- sorting paragraphs by whether they use must or shall, may or can, or neither;
- the outcome words recorded (removed, replaced, redelivered, replayed,
  forfeit, option, judgement);
- the kinds of mechanical check in `Checks.lean`;
- which rules to model in `Game.lean` and how to read each one.

## Status

Built with Lean 4.36.0 in the Linux sandbox on the laptop
(`tools/local_build.sh curling-rules-lean`): build completed successfully on
the first attempt, and again after `Reading.lean` was added (12 jobs, 32
axiom lines).

## What Lean checks, and what it does not

Lean checks that the counts, comparisons and proofs follow from the catalogue
and the definitions. It does not check that they match the PDF.

- **By script:** finding the paragraphs (`viewer/extract.py`); coding their
  wording and checking every quote against the PDF text (`viewer/verify.py`);
  finding metric and imperial pairs and the contents pages
  (`viewer/cr_lean.py`).
- **By hand:** the 27 cross-references; the substitution tables, thinking
  times and Last Stone Draw table; the geometry figures; all of `Game.lean`.
- **Read but not formalized:** the Spirit of Curling, the glossary (except
  the items below), the diagrams on pages 5, 29 and 30, and the play-off
  charts.

## Results

Catalogue:

| Theorem | Result |
| --- | --- |
| `catalogue_size`, `rule_count`, `letters_run_in_order` | 198 paragraphs (107 R, 79 C, 12 standards and eligibility); no letter skipped |
| `count_plain`, `count_firm`, `count_may` | 96 plain statements, 68 use must or shall, 34 use may or can only |
| `count_must`, `count_shall`, `count_must_and_shall` | 51 use must, 24 shall, 7 both; the rulebook defines neither |
| `count_removed` ... `count_judgement` | outcomes named: removed 26, replaced 25, forfeit 18, option 13, judgement 12, replayed 11, redelivered 10 |

Checks:

| Theorem | Result |
| --- | --- |
| `dangling_count` | 1 of 27 cross-references fails: Eligibility 6 cites "(h)"; the items are numbered, and the senior rule is item 7 |
| `contents_pages_are_right` | all 29 contents entries give the right page |
| `two_conversions_disagree`, `weights_agree` | 22 of 24 metric/imperial lengths agree to the mm; 17.375 m (57 ft.) and 1.996 m (6 ft. 6.5 in.) do not |
| `reduction_is_a_fair_share_except_in_ten_end_games` | C6 (b) reduction equals thinking time / ends in 4 of 5 formats; 10-end games are 3:45 against 3:48 |
| `substitution_tables_add_up` | R3 (f), (g): always eight stones, nobody more than three |
| `lsd_table_is_feasible`, `no_slack_with_four_games` | every C8 (d) row can be met; four games leaves no slack |
| `house_and_hack_fit_the_smallest_sheet`, `official_radius_fits_the_circumference_limit`, `position_a_marks_are_in_the_free_guard_zone`, `lsd_maximum_adds_up` | dimensions fit each other |
| `no_tick_zone_is_used_but_not_defined` | "No-Tick Zone" appears once (R2 (i)) and is defined nowhere |
| `scoring_is_worded_two_ways` | "in or touching the house" (R12 (b), glossary Point, Counter) against "within the house" (glossary Scoring) |

Game logic (`Curling/Game.lean`):

| Theorem | Result |
| --- | --- |
| `at_most_one_team_scores`, `score_at_most_stones`, `at_most_eight` | from R12 (b), for every position: never both teams; never more points than stones |
| `equal_closest_stones_blank_the_end` | R12 (f) I follows from R12 (b) |
| `the_two_wordings_differ_on_a_biter` | the two scoring wordings give different scores for a biter |
| `scoring_gives_up_last_stone`, `a_blank_end_keeps_last_stone`, `blank_ends_differ_between_the_games` | R5 (a) against mixed doubles R17 (g): a blank end keeps last stone in one and hands over the choice in the other |
| `the_late_table_follows_from_one_rule` | the ten printed outcomes of R12 (k) follow from one rule (checked at times either side of each limit, not for every time) |
| `competition_start_rule_is_stricter`, `three_without_approval` | C2 (j) is strictly stricter than R3 (d) |
| `r16b_sentences_disagree_if_read_literally`, `the_first_sentence_is_the_stricter` | the two sentences of R16 (b) disagree unless the second is an exception |
| `free_guard_zone_restricts_the_first_team_more` | R6 (b) covers three stones of the first team and two of the other |

## Every paragraph read (`Curling/Reading.lean`, `viewer/analysis.py`)

The first version of this check catalogued all 198 paragraphs but read only a
few of them for meaning, and so missed problems such as "first privilege" in
R8 (g) never being defined. `viewer/analysis.py` now holds, for every
paragraph, a restatement in plain words and any problem found in it. Running
it fails if any paragraph has no entry.

37 of the 198 paragraphs have a problem, 41 problems in all
(`problems_found`): 4 terms used but never defined (`undefined_terms`:
No-Tick Zone, first privilege, 4-foot circle, brush pad), 12 wordings that
read two ways (`ambiguous_wordings`), 13 things left out (`gaps`), and 12
places that do not agree (`inconsistencies`). Each is listed on both pages.

The reading was done by hand by Claude. Lean checks only that every paragraph
has an entry (`every_paragraph_was_read`) and the counts. A different reader
could find more, fewer, or disagree. The four undefined terms were found by
reading, then confirmed absent from the glossary by script; no script scanned
the rules for other undefined terms.

## Limits

- Only scoring, delivery order, late teams and team size are modelled as
  logic. Sweeping, touched and displaced stones, timing and ranking are only
  catalogued and cross-checked.
- The readings in `Game.lean` are one reading each: "closer" is strict;
  "within the house" is wholly inside; the R12 (k) forfeit row is not
  modelled.
- The late-team result is checked on eight sample times, not proved for all.
- Diagrams and play-off charts were not checked.
- Quotes are the opening words of each paragraph, not the full text.

## Files

- `Curling/Catalogue.lean`, `Curling/Checks.lean`: generated; do not edit by hand.
- `Curling/Game.lean`: hand-written.
- `Curling/Reading.lean`: generated by `viewer/reading.py` from `viewer/analysis.py` (hand-written).
- `viewer/extracted.json`: the catalogue table (full paragraph text).
- `viewer/curling-rules-text.txt`: the PDF text used to verify quotes.
- `viewer/index.html`: the results page; `viewer/plain.html`: the plain-language page.

To regenerate: `pdftotext -raw` the PDF to `viewer/curling-rules-text.txt`,
then `python viewer/extract.py`, `python viewer/cr_lean.py`, build, then
`python tools/build_viewer.py curling-rules-lean build.log`.
