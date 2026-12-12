# The City of Calgary 2027-2030 Budget, checked in Lean

Source: *2027-2030 Budget: Investing for the future*, C2026-0802 Attachment 2,
402 pages (the PDF John supplied; not stored here). Text extracted with
`pdftotext -layout` into `viewer/budget-text.txt`.

## Scope, and what was narrowed

This is a check that the document agrees with itself. It is narrower than the
whole document:

- **Checked by script:** every table on pages 5 to 253, the 384 numbered
  budget requests (pages 27 to 43), Appendix B, and the notes under the
  tables that give a total or name a capital business case.
- **Read by Claude for claims with figures:** pages 4 to 26, 44 to 77 and 246
  to 253.
- **Department text (pages 78 to 245):** every sentence with a figure was
  pulled out by script. Only three dollar figures sit outside the notes and
  none can be traced to anything else in the document. The rest is
  description with nothing internal to test it against.
- **Fee schedules (pages 257 to 361):** compared year to year
  (`CalgaryBudget/Fees.lean`). Ten of these pages are pictures and were read
  by OCR and by eye.
- **Not checked:** the bylaw amendments (pages 363 to 398), the glossary, and
  charts that do not print their values.
- **Second reader:** a separate AI agent that had not seen this work re-read
  the 168 hand-typed figures and the figures behind each finding in the first
  pass from the PDF. Every figure matched. The Appendix C findings were added
  afterwards and have not had a second reading. No person has checked
  anything, and no figure was checked against an outside source.

Three tables exist in the PDF only as pictures: the financial summary on
page 11 and the operating tables for the Calgary Police Service (page 102)
and Civic Partners (page 107). They were found by running OCR over every
page with a large image and comparing with the extracted text. Their figures
are typed by hand in `viewer/image_tables.py`.

## Status

Built locally with Lean 4.36.0 on 2026-12-12: `lake build` passed (20 jobs,
294 axiom lines, no errors, no `sorry`). This covers the internal-consistency
files and the outside-standards files (`Standards.lean`, `StandardsTrack.lean`,
`StandardsPEFA.lean`, `StandardsTax.lean`). `StandardsTax.lean` holds debt as a
share of revenue and the tax increases against population growth plus inflation.

Earlier build: Lean 4.36.0. `lake build` passed (12 jobs, 179 axiom
lines, no errors). The first build failed: Lean rejected a count the script
had asserted, because a figure repeated on another page was being allowed a
rounding margin. That was fixed so repeated figures must match exactly.

## What Lean checks

- `CalgaryBudget/Relations.lean` (generated): 2,463 relations, each saying a
  printed figure equals a signed sum of other printed figures. Lean redoes
  every sum. 2,161 hold exactly as printed, 298 more hold within rounding, and
  4 cannot be put down to rounding (`totals`).
- `CalgaryBudget/Ratios.lean` (generated): 428 printed percentages and rates
  tested against the two figures each should be the quotient of. 36 cannot be
  reached.
- `CalgaryBudget/Findings.lean` (hand-written): each finding as a small
  theorem with figures typed in from the pages cited.

Lean does not check that figures were read off the page correctly, that the
relations chosen are the right ones, or which of two disagreeing figures is
correct. The rounding rule (k printed figures can differ by less than k
half-units) is the formalizer's choice.

## Findings

Do not agree:

- Appendix C: Building & Trade Permit fees for 2029 are about 7.1% above 2028
  and the 2030 schedule equals 2029; the budget states 3.5% in each year
  (`building_permit_2029_and_2030`). In the 2030 Planning Applications
  schedule one fee component is unchanged in 22 places
  (`planning_applications_2030`). Worked examples on the 2028 to 2030 Land Use
  Amendment schedules use 2026 fees (`land_use_example_uses_2026_fees`). All 18
  page numbers in the index on page 256 are one too low
  (`appendix_c_index_is_one_page_out`).
- Pages 138 and 247: pipe lengths of 16,900 km and 14,184 km (`pipe_lengths`).

- Page 64: Corporate Programs "change in 2027" is printed 205; 405 less 202
  is 203 (`corporate_programs_change`).
- Pages 56 and 57: non-residential increase for 2029 is 7.1% on one page and
  7.5% on the other (`nonresidential_2029`).
- Page 168: a Planning & Development Services note states 9.3 and its parts
  add to 5.3; the General Manager's Office line (2.3 decrease) differs from
  that office's own note (3.7 decrease) (`planning_note_parts`,
  `planning_gm_office`).
- Page 11: vacancy savings are $22 million in the text and 25 in the table
  (`vacancy_management`).
- Requests 99 and 283 and the City Auditor's Office differ by $0.1 to $0.3
  million between the request list or department page and the unit's own page
  (`fire_committee`, `c_law_operating_cost`, `city_auditor`).
- Pages 196 and 250: staff per 1,000 residents printed as 0.00 for a unit with
  54 staff, and as 0.01 for a unit with none; 26 "Total" lines in these tables
  are sums of rounded rows (`chief_administrators_office_rate`,
  `water_utility_staff_rate`, `water_utility_total_rate`).
- Page 253: total printed as 1,685.01; items add to 1,685.1
  (`appendix_b_capital_total`).
- Page 56: tax share explanation (`tax_share`). Page 52: "net" debt per capita
  is total debt per capita, and the reserve percentage cannot be reproduced
  (`debt_per_person_uses_total_debt`, `reserve_share_base`). Page 51: "continue
  to slow" against a table that rises in 2030 (`combined_growth_rises_in_2030`).
- Read, not formalized: a population source dated January 2025 on page 10 and
  January 2026 on pages 51 and 52; note 1 on page 66 is garbled and repeated
  differently on page 68; unit names vary.

Agree: every department and business unit table; unit figures against
department summaries; department totals against corporate totals; net
budgets add to zero; all 260 capital requests traced to a note naming the same
business case, adding to $13,051 million; property tax build-up; water bills,
cart charges and reserves.

## Outside standards (targeted, added 2026-12-12)

Asked for by John: test the budget against Council's own policies, the Alberta
Municipal Government Act, the City's past actuals, and one standard from beyond
Alberta, and answer how any city decides what the best budget is. This widens
the project beyond the neutral pass, so it lives in separate files labelled
targeted. Chosen by Claude: GFOA (Government Finance Officers Association of
the United States and Canada) as the standard from beyond Alberta, and which
sections and policies to use.

Sources are copied into `standards/sources/` with where and how each was read.
Full texts are in `standards/sources/full/`: both policy PDFs and their
extracted text, and John's full-text extracts of the 2023, 2024 and 2025 annual
reports (every page present). `standards/verify_actuals.py` checks every
copied budget-to-actual figure against those extracts (all 90 match).
`standards/check_sources.py` checks the copied budget-to-actual tables add up.
`standards/gen_track.py` writes `CalgaryBudget/StandardsTrack.lean`.
`standards/build_page.py` writes `viewer/standards.html` (plain language).

Results, with Lean names (all in `CalgaryBudget.Standards`):

| Standard | Reading | Result | Lean |
|---|---|---|---|
| MGA 243(3) balance | every year / 2027 only | met, exactly | `mga_243_3_every_year`, `mga_243_3_2027_only`, `mga_243_3_exactly_balanced` |
| MGA 283.1 financial plan, 3 years | | met (4 years) | `mga_283_1_operating_years` |
| MGA 283.1 capital plan, 5 years | "2031+" counts / does not | met / not met | `mga_283_1_capital_years` |
| MGA 358.1 tax ratio 5:1 | Calgary not non-conforming | 2027 met (4.35); 2028-30 not printed | `mga_358_1_tax_ratio_2027` |
| Debt Policy 6.2.1, debt ≤ 1.6 × Revenue | same-year budgeted revenue | met; 45, 57, 69, 80 % of limit, exactly page 52's chart | `debt_limit_reading_same_year_revenue`, `debt_limit_share_reading_same_year` |
| | policy's audited revenue (3.1.11) | 2030 needs ≥ $6,274M; 2029 ≥ $4,955M | `debt_limit_2030_needs_revenue`, `debt_limit_2029_needs_revenue` |
| | audited revenue as the City's reports compute it (operating grants left in) | reproduces the printed 2023-25 limits; 2025 = $5,354M; 2030 over, 2027-29 within | `debt_limit_reports_method_reproduced`, `debt_limit_against_2025_revenue_reported`, `debt_limit_2030_gap_from_2025` |
| | audited revenue read literally ("any transfers" out) | does not reproduce the printed limits; 2025 = $5,142M; 2030 over, 2027-29 within | `debt_limit_literal_reading_not_reports_method`, `debt_limit_against_2025_revenue_literal`, `debt_limit_2030_gap_from_2025` |
| Debt Policy 6.2.2, 6.2.3 debt service | | cannot check: budget prints no debt service | none |
| | page 52 chart, 2026 | 43 % printed, 46.3 % computed | `debt_limit_2026_chart_not_reproduced` |
| FSR clause B, one-time spending ≤ projected investment income | | cannot check: budget prints neither; policy says three-year cycle, budget is four | none |
| FSR minimum 5 % / target 15 % | uncommitted balance (EC2023-1211, as reported in the 2023 annual report) | min met (0.19 pts in 2030); target never | `fsr_minimum_uncommitted_reading`, `fsr_target_uncommitted_reading`, `fsr_margin_shrinks` |
| | against page 5 ongoing spending | 2030 under 5 % | `fsr_minimum_against_ongoing` |
| GFOA structural balance | all revenue recurring / "All other revenue" one-time | met / short $42M and $40M in 2026-27 | `structural_balance_*` |
| GFOA two months' reserve | uncommitted FSR stands in | not met any year | `gfoa_two_months_not_met` |
| Past budget vs actual, 2023-25, line by line | for reference | smallest per cent each line's record meets | `track_*` |

The `track_` results no longer wait on a tolerance: the tolerance now comes
from PEFA, below. They stay as a line-by-line record.

### PEFA: the 2023-2025 record scored by a published standard (added 2026-12-12)

John asked that the past-actuals tolerance come from a reference source rather
than from him. Chosen by Claude: PEFA, Pillar One "Budget reliability" (PI-1 to
PI-3), from the PEFA Framework 2016 (2nd edition 2019) and the PEFA
Secretariat's "Guidance for Subnational Government PEFA Assessments" (October
2023). Reason: it is published by an international partnership (World Bank,
IMF, European Commission and others), has an official version for cities and
regions, and states its tolerances as percentage bands. GFOA's "Budget
Monitoring" best practice (read whole) gives no numeric threshold.

Texts: `standards/sources/pefa-2016-framework-pillar1.txt`,
`pefa-sng-2023-pillar1.txt`, `gfoa-budget-monitoring.txt`. Budget basis and
the extra figures: `standards/sources/calgary-budget-basis.txt`, checked by
`standards/verify_basis.py` against the full reports (all match).
`standards/gen_pefa.py` writes `CalgaryBudget/StandardsPEFA.lean` and
`standards/pefa.json`. All names in `CalgaryBudget.PEFA`.

| Test | Reading | Per year 2023/24/25 | Score | Lean |
|---|---|---|---|---|
| PI-1 spending | operating, excl. amortization, budget as reported | 99.0 / 98.2 / 97.8 % | A | `pi1_reported_*` |
| | in-year adjustments backed out of budget | 95.9 / 100.6 / 107.6 % | A | `pi1_adjustments_removed_*` |
| | plus capital acquisitions | 109.2 / 104.8 / 106.4 % | B | `pi1_with_capital_*` |
| | total incl. amortization | 112.9 / 111.1 / 110.1 % | C | `pi1_with_amortization_*` |
| PI-2.1 spending mix | 5 service lines or 75% rule; two denominators | about 10-11 / 7.6-7.7 / 4.7-4.8 % | B | `pi21_*` |
| PI-2.2 spending by type | no budget by type in the reports | - | not scorable (PEFA: NA) | - |
| PI-2.3 contingency | no contingency vote / FSR counts | - | A / not computed | - |
| PI-3.1 own revenue | incl. ENMAX | 101.1 / 102.0 / 109.7 % | A | `pi31_own_*` |
| | excl. ENMAX | 108.2 / 106.2 / 107.2 % | B | `pi31_own_no_enmax_*` |
| | adjustments backed out | 98.2 / 104.3 / 120.1 % | A | `pi31_own_adjustments_removed_*` |
| PI-3.2 revenue mix | incl. ENMAX; 3 denominators; "at least two" or "exactly two" | 15.7-16.1 / 10.6-11.3 / 9.9-14.6 % | C | `pi32_own_*` |
| | excl. ENMAX | 7.2-10.1 / 8.3-9.8 / 7.5-11.1 % | B | `pi32_own_no_enmax_*` |

Percentages are rounded down to a tenth. Premises (stated, not provable): the
reports' budget is the Council budget restated on the PSAS basis with in-year
"adjustments and revisions", carried-forward capital budget and some items
approximated from actuals, not exactly the "originally approved" budget PEFA
names; band edges counted as inside (no figure is on an edge); interest on debt
sits inside the five service lines and cannot be removed for PI-2.1; Council
may vote at a finer level than the five lines; the PEFA spreadsheet and the
M1/M2 combining table were not read, so no overall PI-2 or PI-3 score is given.
Second reader: a separate agent read the five source texts alone (no Lean) and
listed each rule and every ambiguity; its readings match, and each ambiguity it
raised (20 heads vs 75%, denominator, "two" vs "at least two", capital in PI-1,
reserve vs contingency vote, original vs revised budget) is encoded both ways
or stated as a premise.

### Spending outside the City's mandate (added 2026-12-12)

MGA s.3 (purposes, including (b) things that "in the opinion of council, are
necessary or desirable"), s.5, s.6 (natural person powers, subject to
enactments) and s.248 (spending only if budgeted or council-authorized, for an
emergency, or legally required; s.248(2) procedures for unbudgeted spending)
were read whole and copied to `mga-budget-sections.txt`. PEFA states it "does
not involve fiscal or expenditure policy analysis"; its only nearby rule leaves
out of PI-2.1 functions "which may be outside the SNG responsibility and managed
by the HLG". GFOA Budget Monitoring asks about unanticipated services and new
initiatives, not legal mandate. Encoded: s.248(1) as written
(`mga_248_budgeted_spending_allowed_whatever_its_purpose`,
`mga_248_unbudgeted_needs_one_of_three`). The budget does not tag items by legal
authority, so no item can be tested. Not read: the City of Calgary Charter
regulation, which can modify the MGA for Calgary.

Premise check: a second reader (a separate agent that had not seen the Lean)
re-read every source rule and every budget figure used, encoded the tests
itself and got the same results, plus the further reading added as
`fsr_minimum_against_ongoing`. Outside assumptions, unsupported: that the
2027-2030 budget is prepared like the 2023-2025 ones; that the uncommitted FSR
can stand in for GFOA's fund balance; that Calgary is not a non-conforming
municipality under MGA 358.1. Not read: the debt limit regulation, the Calgary
Charter regulation, the Long Range Financial Plan, rating agency methods,
Council decision EC2023-1211 itself (known only from the 2023 annual report).

Source reading, redone 2026-12-12: the Debt Policy and FSR policy were first
read through a web tool's short quotes and summary. They have now been read
whole from the PDFs John supplied, and the 2023-2025 reports from his full
text extracts. Every clause of both policies is accounted for in
`standards/sources/calgary-debt-policy.txt` and `calgary-fsr-policy.txt`. What
changed: Debt Policy 3.1.11 takes out "any transfers from other levels of
government", not "certain transfers", so the old 2025 comparison ($5,152M,
total revenue less ENMAX) was replaced by the City's own method and the literal
reading; the old `debt_limit_2030_against_2025_revenue` is gone. The chart
share is now shown to match page 52 exactly. The FSR uncommitted reading now
rests on the 2023 annual report's account of EC2023-1211. FSR clause B and Debt
Policy 6.2.2-6.2.3 are recorded as not checkable. The second reader also pointed out that the
2023 annual report names an "internal maximum level of 80 per cent" of the
limit, which is not in the policy text; the budget's own 2030 figure is 79.7
per cent. That is recorded in the source notes, not encoded. All 90 budget-to-actual
figures were unchanged, so the `track_` results are unchanged.

## Files

- `viewer/extract.py` table rows; `viewer/reqs.py` requests (from word
  positions in `req.html`, `reqB.html`); `viewer/notes.py` notes;
  `viewer/checks.py` the relations; `viewer/bg_lean.py` writes the Lean files;
  `viewer/viewer_data.py` the page data.
- `viewer/index.html` detailed results; `viewer/plain.html` plain summary.

## Limits

- Every result assumes Lean's own logic is sound, which Lean cannot certify
  from inside.
- A consistent budget is not a sound one. The outside-standards part tests
  the budget against stated thresholds under stated readings; it does not say
  whether a forecast is right or spending is wise.
- Rows whose label wraps oddly, or tables with unusual layouts, may have been
  missed by the parser. The script reports what it parsed, not what it missed.
- The wording findings come from one reading by Claude.
