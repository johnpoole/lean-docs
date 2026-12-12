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

Built locally with Lean 4.36.0. `lake build` passed (12 jobs, 179 axiom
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

## Files

- `viewer/extract.py` table rows; `viewer/reqs.py` requests (from word
  positions in `req.html`, `reqB.html`); `viewer/notes.py` notes;
  `viewer/checks.py` the relations; `viewer/bg_lean.py` writes the Lean files;
  `viewer/viewer_data.py` the page data.
- `viewer/index.html` detailed results; `viewer/plain.html` plain summary.

## Limits

- Every result assumes Lean's own logic is sound, which Lean cannot certify
  from inside.
- A consistent budget is not a sound one. Nothing here tests a forecast.
- Rows whose label wraps oddly, or tables with unusual layouts, may have been
  missed by the parser. The script reports what it parsed, not what it missed.
- The wording findings come from one reading by Claude.
