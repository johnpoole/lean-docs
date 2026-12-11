# The Calgary Plan in Lean

A Lean 4 formalization of *The Calgary Plan*, Draft, May 2026 (City of
Calgary's proposed Municipal Development Plan; 96-page PDF dated 2026-05-20).

## Scope, and what the formalizer chose

This is a neutral pass. No question was picked in advance. The unit is the
document's own: one catalogue entry per lettered policy, 2.1.1 a to 5.3.2 b.

Chosen by the formalizer (Claude), not by the document or by John:

- sorting each policy by the first of must, should or may that it uses;
- the kinds of mechanical check in `CalgaryPlan/Checks.lean`;
- the 60% shared-words threshold for "near-identical" policies;
- the list of conditional phrases ("where feasible", "if applicable", ...).

The material outside the neutral pass is the Appendix A comparison, the Municipal Government Act comparison, the section 2.2 decomposition and the numeric-rules work, each in its own file.

## Status

Built with Lean 4.36.0 in the Linux sandbox on the laptop
(`tools/local_build.sh calgary-plan-lean`): build completed successfully.
One headline theorem uses `propext`; the rest use no axioms.

## What Lean checks, and what it does not

Lean checks that the counts and comparisons follow from the catalogue and the
typed figures. It does not check that the catalogue matches the PDF.

- **By script:** finding the policies (`viewer/extract.py`, from word
  positions, because the two-column layout and DRAFT watermark scramble plain
  text extraction); coding their wording and checking every quote against the
  PDF text (`viewer/verify.py`); finding cross-references, name variants,
  near-identical pairs and unlettered "must" sentences (`viewer/cp_lean.py`).
  A completeness check confirms each of the 47 sections holds exactly its
  expected run of letters.
- **By hand:** the section titles and expected letter ranges; the stated
  numbers in Checks section 3 (densities, distances, storeys, indicators);
  which section each unlettered "must" sentence introduces.
- **Read but not formalized:** the narrative text, figures, maps and the
  glossary, other than the items listed below. OCR was compared with the
  extracted text; the only text the extraction missed is on map and figure
  pages.

## Results

Catalogue (`CalgaryPlan/Catalogue.lean`):

| Theorem | Result |
| --- | --- |
| `catalogue_size`, `section_count` | 406 lettered policies in 47 sections (164, 110, 57 and 75 in Chapters 2 to 5) |
| `count_must` | 48 lead with "must" |
| `count_should` | 318 lead with "should" |
| `count_may` | 36 lead with "may" |
| `count_no_defined_word` | 4 use none of the three: 2.2.5 n, 2.3.4 g, 5.1.1 j, 5.1.1 o |
| `count_must_and_should` | 4 use both: 3.1.3 j, 4.6 e, 5.1.1 d, 5.1.4 a |
| `count_must_with_condition` | 4 "must" policies carry a conditional phrase: 4.6 e, 5.1.1 e, 5.1.2 a, 5.1.4 d |
| `count_should_with_condition` | 18 "should" policies carry one |
| `letters_run_in_order`, `sections_not_starting_at_a` | no letter is skipped; one section, 2.2.5, starts at g and not a |

Checks (`CalgaryPlan/Checks.lean`):

| Theorem | Result |
| --- | --- |
| `dangling_count` | of 28 cross-references, 2 do not resolve in the file: both cite Appendix A (page 5), which the PDF does not contain |
| `skeletal_roads_cites_two_maps` | the glossary entry for skeletal roads cites "Map 5 6" |
| `two_areas_have_two_names` | "Light Activity" (9 uses) is also "Low Activity" (3); "Industrial – Mixed" (10) is also "Industrial – Mixed Use" (1) |
| `six_areas_add_up` | page 14's "six land use and built form areas" matches the 4 + 2 it names |
| `minimum_density_agrees`, `station_distance_agrees`, `building_scales_agree`, `park_distance_agrees` | figures stated in more than one place agree |
| `no_gap_in_scales`, `scales_overlap_as_worded` | building scales cover every height; as worded the first four overlap |
| `park_target_is_below_the_policy` | 4.1 c says parks within 400 m of all housing units; the 2050 indicator target is 75% |
| `indicators_move_one_way` | each indicator moves one way from baseline to 2030 to its later target |
| `near_identical_pairs`, `one_pair_differs_in_strength` | 24 near-identical pairs; one differs in strength (5.1.4 e "must not", 5.1.4 h "should not") |
| `unlettered_must_count`, `intro_must_without_must_policy` | 11 "must" sentences outside lettered policies; two introduce sections with no "must" policy (2.1.2, 4.1) |

Appendix A (`CalgaryPlan/AppendixA.lean`). Not part of the neutral pass: the
New Community Planning Guidebook was supplied separately (MDP Volume 2,
Part 1, consolidated July 2025) and compared on points chosen after reading
both. It was read in full but not catalogued policy by policy.

| Theorem | Result |
| --- | --- |
| `density_minimums_differ` | guidebook: should achieve 20 units/ha (15 with averaging); plan: must be 25 |
| `station_radius_agrees`, `station_intensity_differs` | both use 600 m around a station; guidebook shall achieve 100 people and jobs/ha, plan should achieve more than 150 |
| `three_matched_policies_differ_in_strength` | of 10 policies matched by hand, 3 differ in strength (5.1.1 c, 4.4 e, 5.1.3 h) |
| `shall_is_not_defined_by_the_plan` | the guidebook uses "shall" 71 times; the plan never uses or defines it |
| `guidebook_points_to_the_old_plans`, `guidebook_terms_absent_from_plan` | the guidebook cites the MDP 23 times and the Calgary Plan never; Activity Centre, Main Street and Balanced Growth Boundary do not appear in the plan |

Municipal Government Act (`CalgaryPlan/MGA.lean`). Not part of the neutral
pass and not a legal opinion. The Act was supplied separately (current to
April 1, 2024); only sections 632 to 638.2 and 663 to 667 were read.

| Theorem | Result |
| --- | --- |
| `every_required_item_has_a_section` | each of the 8 things s. 632(3) requires is answered by a plan section with policies |
| `no_policy_names_sour_gas` | s. 632(3)(d) requires sour gas policies; no lettered policy uses the words, and 5.1.5 a to d all say "should" |
| `reserve_within_cap_but_firmer` | s. 666: "may require", capped at 10%; plan 5.1.4 a: "must require" 10% |
| `the_city_must_count` | s. 637: adoption does not require the municipality to undertake projects; 3 policies begin "The City must" |

Section 2.2 decomposed (`CalgaryPlan/Decomposed.lean`). A test of a deeper
method, not part of the neutral pass. Hand-written. A few policies that state
numbers are written as rules (where it applies, what it requires) and the
page 5 definitions of must and should are written as logic. These are proofs,
not counts, and they hold for the readings stated in the file.

| Theorem | Result |
| --- | --- |
| `must_if_feasible_is_should` | a must-rule worded "if feasible, X" is the same rule as a should requiring X |
| `should_is_must_on_fewer_sites`, `should_is_must_when_binding` | a should is a must restricted to sites with no demonstrated exemption |
| `location_does_not_settle_the_target` | a site 300 m from a station fits the description of both High and Moderate Activity; at 120 people and jobs/ha it fails one target and meets the other |
| `light_density_follows_from_asp_density` | 2.2.4 a is implied by 5.1.1 b (if 5.1.1 b applies to each residential area) |
| `plan_density_meets_guidebook`, `guidebook_density_is_not_enough`, `plan_station_target_meets_guidebook` | plan and guidebook density and station rules do not conflict; the plan's are strictly stronger |

Every numeric rule as logic (`CalgaryPlan/Rules.lean`, `Hierarchy.lean`,
`Language.lean`, `Averaging.lean`; lean-docs issues 1 to 6). Not part of the
neutral pass. Hand-written. Fourteen plan rules that bound a quantity at a
place, two reserve limits from the Act and two guidebook rules are each
written as where it applies plus one bound.

| Theorem | Result |
| --- | --- |
| `plan_rules_can_always_be_met` | in every situation one proposal meets all 14 plan rules, so no group of them conflicts |
| `reserve_conflict_on_small_parcels` | plan 5.1.4 a (10% reserve, every subdivision) and Act s. 663(c) (none at 0.8 ha or less) cannot both be met |
| `no_reserve_conflict_under_the_other_reading` | no conflict if 5.1.4 a imports the Act's exemption |
| `a_model_exists_for_every_area_type` | a proposal meeting all 18 rules exists for each area type and stage |
| `impliesB_sound`, `conflictB_sound` | the program that compares two bounds is correct for every bound and place |
| `all_findings`, `exactly_one_conflict` | of 9 same-quantity pairs that can apply together: 1 conflict, 6 where one rule is stricter, 2 identical |
| `no_area_structure_plan_contains_22`, `no_area_structure_plan_has_a_small_subdivision`, `outline_plan_inherits` | an area structure plan is a type carrying its proof of conformity; outline plans inherit it |
| `conditional_firm_is_expected`, `same_word_different_force`, `appendix_shall_has_no_defined_force` | one type class for policy language, instances for three documents |
| `plan_implies_guidebook_average`, `a_low_neighbourhood_needs_a_high_one`, `averaging_allowance_is_dead_under_the_plan` | the guidebook's density averaging, exact in whole numbers |

Caveats: whether two rules can apply to the same place is tested on 36
enumerated situations, not proved. Mathlib was not installed (its prebuilt
files are on hosts the sandbox cannot reach) and was not needed. Nine
policies that contain a number are not decomposed; `Rules.lean` lists them
and why.

## Limits

- 318 of 406 policies say "should". Loosely worded text rarely contradicts
  itself formally, so the absence of a contradiction here is weak evidence.
- Only the numeric rules were tested for contradiction (see above). The other
  policies were compared only where their wording is near-identical.
- Quotes are the opening words of each policy, not the full text.
- Maps were not checked. Appendix A is the City's current copy, which may not be the version finally attached to the plan.
- Observed but not in Lean: the 50% redeveloping-area housing target appears
  in an introduction (page 10) and in the indicator table (page 80) but in no
  lettered policy; the rental market indicator's target on page 80 reads
  "Vacancy trending significantly above" and stops there.

## Files

- `CalgaryPlan/Catalogue.lean`, `CalgaryPlan/Checks.lean`: generated; do not edit by hand.
- `viewer/extracted.json`: the catalogue table (full policy text).
- `viewer/calgary-plan-text.txt`: the PDF text used to verify quotes.
- `viewer/index.html`: the results page; `viewer/plain.html` opens on the plain-language view.

To regenerate: `python viewer/extract.py words.tsv` (needs `pdftotext -tsv`
output from the PDF), `python viewer/cp_lean.py`, build, then
`python tools/build_viewer.py calgary-plan-lean build.log`.
