import os, sys, io, re, json, contextlib, collections
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
with contextlib.redirect_stdout(io.StringIO()):
    import bg_lean as G
C, ST = G.C, G.ST
TITLE = "Calgary 2027-2030 Budget Lean results"
SEARCH = "A Lean 4 check of the arithmetic and internal agreement of The City of Calgary's 2027-2030 Budget."
DEPT = ['Community Services', 'Calgary Police Service', 'Civic Partners', 'Operational Services', 'Infrastructure Services', 'Planning & Development Services', 'Council', 'Corporate Services', 'Corporate Programs']
def bucket(where):
    m = re.search(r'p\. (\d+)', where); p = int(m.group(1)) if m else 0
    if p == 0: return 'Across departments'
    if p <= 13: return 'Overview (p. 4-13)'
    if p <= 43: return 'Budget requests (p. 27-43)'
    if p <= 63: return 'Revenue and tax (p. 51-63)'
    if p <= 71: return 'Spending, reserves, capital (p. 64-71)'
    if p >= 249: return 'Appendices A and B'
    import extract as X
    return X.at(X.UNITS, p) or X.at(X.DEPTS, p) or 'Other'
groups, agg = [], collections.OrderedDict()
for x in C.CHECKS:
    agg.setdefault((x['kind'], x['where'].split(' and ')[0] if x['kind'].startswith('a capital request equals') else x['where']), []).append(('rel', x))
for x in C.RATIOS:
    agg.setdefault((x['kind'], x['where']), []).append(('ratio', x))
IMG = ('p. 11', 'p. 102', 'p. 107')
entries = []
for (kind, where), xs in agg.items():
    g = bucket(where)
    if g not in groups: groups.append(g)
    off = [x for t, x in xs if x['status'] == 'off']; rnd = [x for t, x in xs if x['status'] == 'rounding']
    form = 'off' if off else ('rounding' if rnd else 'exact')
    if off:
        o = off[0]
        detail = (f"{o['what']} ({o['col']}): printed {o['printed']:g}, the parts give {sum(o['terms']):g}." if 'terms' in o else f"{o['what']} ({o['col']}): printed {o['printed']:g}, but the figures it should follow from allow only {o['lo']:g} to {o['hi']:g}.")
        quote = f"{kind}. {len(off)} of {len(xs)} do not agree. {detail}"
    elif rnd: quote = f"{kind}. {len(xs)} tested: {len(xs) - len(rnd)} agree exactly as printed and {len(rnd)} are within rounding."
    else: quote = f"{kind}. All {len(xs)} agree exactly as printed."
    p = re.search(r'p\. (\d+)', where)
    entries.append(dict(n=len(entries) + 1, g=groups.index(g), ref=where, page=int(p.group(1)) if p else 0, where=g, quote=quote, form=form,
                        flags=dict(problem=bool(off), cross=' and ' in where or 'pages' in where or 'department pages' in where, hand=any(re.match(re.escape(i) + r'(\D|$)', where) for i in IMG), ratio=xs[0][0] == 'ratio')))
FIND = [
 dict(th="building_permit_2029_and_2030", title="Building permit fees for 2029 are 7% higher than 2028, not the 3.5% the budget states",
      text="The budget says permit fees rise 15 per cent in 2027, 10 per cent in 2028 and 3.5 per cent in each of 2029 and 2030. The Building & Trade Permit schedule for 2029 is about 7.1 per cent above 2028, and the 2030 schedule is the same as 2029. The safety inspection fee goes $7,109, then $7,616, then $7,616; the base permit fee goes $142, $152, $152. The 2029 schedule appears to hold the 2030 fees. If it is adopted as printed, 2029 permits cost about 3.5 per cent more than the budget says.",
      where="Appendix C, pages 346, 349 and 353; statement on page 59"),
 dict(th="corporate_programs_change", title="One year-over-year change is wrong by $2 million",
      text="The table of spending by department gives Corporate Programs $202 million in 2026 and $405 million in 2027, a difference of $203 million. The “change in 2027” column prints $205 million. Rounding cannot account for it: the gap between the two printed figures cannot round to more than 204.",
      where="Operating expenditures table, page 64"),
 dict(th="nonresidential_2029", title="The 2029 tax increase for businesses is given as 7.1% on one page and 7.5% on the next",
      text="Page 56 says non-residential property tax rises 7.1 per cent in 2029. Page 57 shows the typical non-residential property going from $123,999 to $133,252, and prints 7.5 per cent. For 2028 and 2030 the two pages agree. At 7.1 per cent the 2029 bill would be about $132,803, roughly $450 less than printed, and the 2030 figure is built on top of it.",
      where="Pages 56 and 57"),
 dict(th="planning_note_parts", title="A Planning & Development Services note does not add up",
      text="The note says the department’s ongoing increase is $9.3 million and lists six parts. Taking the decreases as decreases, the parts add to $5.3 million. The same note gives the General Manager’s Office a $2.3 million decrease, while that office’s own note on the next page gives a $3.7 million decrease.",
      where="Note 1, page 168, and note 2, page 169"),
 dict(th="vacancy_management", title="The vacancy savings are $22 million in the text and $25 million in the table beside it",
      text="The financial summary says budgeting for vacancy savings “will reduce our budgeted ongoing costs by $22 million”. The table directly below lists the vacancy management program at 25, and its total of 143 only works with 25.",
      where="Page 11"),
 dict(th="fire_committee", title="Two small requests are listed at a different amount than on the unit’s own page",
      text="Request 99, the Fire Protective Services Committee, is $0.5 million one-time in the list of requests and $0.2 million on the Calgary Fire and Community Services pages. Request 283, the operating cost of the C-Law software, is $0.2 million in the list and $0.3 million on the Law page. The City Auditor’s Office increase is $0.3 million on the Council page and $0.2 million on its own.",
      where="Pages 31, 79 and 83; pages 39 and 227; pages 188 and 191"),
 dict(th="chief_administrators_office_rate", title="Staff-per-resident figures are wrong in three places",
      text="The Chief Administrator’s Office has 54 staff, which is about 0.03 per 1,000 residents, but the table prints 0.00 in every year. In the Water Utility appendix, one unit is shown with no staff yet 0.01 staff per 1,000 residents in every year, and the appendix total is 0.01 higher than its staff count supports in all five years. More generally, the “Total” lines of these tables are the rounded rows added up, not total staff divided by population, so 26 of them are slightly off.",
      where="Pages 196 and 250; totals on pages 81, 116, 143, 170, 189, 197"),
 dict(th="appendix_b_capital_total", title="A total is printed as 1,685.01",
      text="The capital requests held for future consideration are each given to one decimal place and add to $1,685.1 million. The total is printed as 1,685.01.",
      where="Appendix B, page 253"),
 dict(th="tax_share", title="The explanation of the tax share shift does not match the numbers",
      text="The text names a 0.25 per cent yearly shift toward residential taxpayers and says growth “accounts for a 0.5 per cent change”, then gives a residential share of 55.5 per cent for 2027. The 2026 share from the same page’s table is 55.0 per cent. It is not clear whether the 0.5 includes the 0.25; if they are separate the result would be 55.75.",
      where="Page 56"),
 dict(th="debt_per_person_uses_total_debt", title="“Net” debt per person is total debt per person",
      text="The line labelled “Net outstanding debt per capita” equals total outstanding debt divided by population in every year. Either the label or the figure is not what it says.",
      where="Key financial metrics, page 52"),
 dict(th="reserve_share_base", title="One percentage cannot be reproduced from anything in the document",
      text="The Fiscal Stability Reserve’s uncommitted balance is shown as 6.93 per cent of “operating spending” in 2026. That implies spending of about $4,613 million. The document’s totals are $4,833 million for all departments and $4,727 million for tax-supported spending. The implied base is about 97.5 per cent of the tax-supported figure in every year, and the document does not say what it is.",
      where="Key financial metrics, page 52"),
 dict(th="planning_applications_2030", title="Some 2030 planning fees do not rise by the stated 3.5%",
      text="In the 2030 Planning Applications schedule one component of the fee (the Development Completion Permit fee) is unchanged from 2029 wherever it appears, 22 times, so those totals rise by 1.2 to 3.2 per cent. In 2027, 2028 and 2029 every component rises at the stated rate.",
      where="Appendix C, pages 302 to 308"),
 dict(th="land_use_example_uses_2026_fees", title="Worked examples on three fee schedules use 2026 fees",
      text="The Land Use Amendment schedules for 2028, 2029 and 2030 each show an applicant how to add up their fee, using “$8,704 ($2,547 + $6,157)”. Those are the 2026 amounts. The 2028 table beside the example lists the same two fees as $3,222 and $7,789. The 2027 schedule’s example was updated. Four of these schedules also carry the reference R2026-03 instead of their own year, and the 2029 business licence schedule is labelled R2028-01.",
      where="Appendix C, pages 281 to 290 and 332"),
 dict(th="appendix_c_index_is_one_page_out", title="Every page number in the fee schedule index is off by one",
      text="The index on page 256 lists 18 fee schedules and bylaws. Each starts on the page after the one given. The main table of contents is right: all 85 of its entries were checked.",
      where="Page 256"),
 dict(th="pipe_lengths", title="Two descriptions of the same assets differ",
      text="The Water Services page says it maintains over 16,900 kilometres of water, wastewater and stormwater pipes. The list of City assets gives 5,393, 3,902 and 4,889 kilometres for the three kinds, which is 14,184. Parks & Open Spaces is said to maintain about 9,430 hectares on one page and 8,417 hectares of natural areas, turf and planting beds on another; those may be measuring different things. The list of fee decreases names only Calgary Fire, but one Mobility fee also goes from $85.10 to free.",
      where="Pages 133, 138, 247, 256 and 274"),
 dict(th="combined_growth_rises_in_2030", title="Small slips in wording",
      text="Growth and inflation are said to “continue to slow” to 2030, but the table has them rising from 3.5 to 3.6 per cent in the last year. A population source is dated January 2025 on page 10 and January 2026 on pages 51 and 52. Note 1 on page 66 is garbled and is repeated in different words on page 68. The same units go by different names in different places (Calgary Fire and Calgary Fire Department; Chief Administrator’s Office and Chief Administrative Office; a request is assigned to “Chief Operating Officer”, which is not a unit).",
      where="Pages 10, 51, 66, 68, 193"),
]
GOOD = [
 dict(ok=True, title="The tables add up",
      text=f"Every operating, capital and staffing table for every department and business unit was tested: {ST['relations']:,} sums and cross-page matches in all. {ST['exact']:,} hold exactly as printed and {ST['rounding']} more are within what rounding to the nearest million allows. Only {ST['off']} cannot be explained by rounding."),
 dict(ok=True, title="The same number is the same everywhere it appears",
      text="Each business unit’s net budget and capital total match between its own page and its department’s summary, in every year. Department totals match the corporate tables. The nine departments’ net budgets add to zero, as a balanced budget requires, and their capital totals add to the capital budget."),
 dict(ok=True, title="The $13.1 billion of new capital can be traced request by request",
      text=f"The 260 capital requests add up to the totals printed for each of the six priority areas, and those add to $13,051 million. With $7.5 billion already approved, that gives the $20.6 billion headline. Every one of the 260 was matched to a note on a business unit’s page naming the same business case, and all but a handful of grouped ones match to the dollar figure printed."),
 dict(ok=True, title="The property tax arithmetic works",
      text="Each year’s property tax is the year before plus growth plus the increase on existing properties. The 15.0, 10.0, 7.7 and 6.0 per cent increases follow from those figures, and the $36.83 monthly increase for a median home follows from the annual tax bills."),
 dict(ok=True, title="The summary of fee changes matches the fee schedules",
      text=f"{G.FST['five']} fees with a price for every year were compared year to year. {G.FST['le4']} of the {G.FST['increases']:,} increases are four per cent or less, which is the “just over half” the budget claims. Every decrease is in 2027, as stated. The ranges quoted for Fire, Police, Parks and Recreation fees match, as do the transit fare and leisure centre increases. Planning and subdivision fees rise by exactly 15, 10 and 3.5 per cent in 2027, 2028 and 2029."),
 dict(ok=True, title="A second reader agreed on every figure it was given",
      text="A separate AI reader, which had not seen this work, re-read the three picture tables and the figures behind each finding straight from the PDF. All 168 hand-typed figures matched, and so did the figures behind every finding it was asked about."),
 dict(ok=True, title="Utility bills, cart fees and reserves are consistent",
      text="The monthly water bill, its dollar change and its percentage change agree in every year. Cart charges and their increases agree. Reserve balances add up in both the summary and the detailed table."),
]
def data(BUILT):
  K, RK = G.KINDS, G.RK
  results = [
   dict(id="t0", part=1, name="totals", short=f"{ST['relations']:,} relations: {ST['exact']:,} exact, {ST['rounding']} within rounding, {ST['off']} fail",
        text=f"Every sum and cross-page agreement that was tested, {ST['relations']:,} in all. {ST['exact']:,} hold exactly as printed. {ST['rounding']} more hold within rounding. {ST['off']} cannot be put down to rounding.", uses=["doc", "H1"])]
  for k in K:
      nm = f"{k['id']}_all_hold" if not k['off'] else f"{k['id']}_failures"
      txt = f"{k['n']} relations. {k['exact']} hold exactly as printed" + (f", {k['rounding']} within rounding" if k['rounding'] else "") + (f", and {k['off']} cannot be put down to rounding: " + "; ".join(f"{o['where']}, {o['what']} ({o['col']}): printed {o['printed']:g}, parts give {o['computed']:g}" for o in k['offs']) if k['off'] else "") + "."
      results.append(dict(id=k['id'], part=2, name=nm, short=(k['kind'][0].upper() + k['kind'][1:])[:110] + (f" ({k['off']} fail)" if k['off'] else ""), text=txt, uses=["doc"] + (["H1"] if 'picture' in k['kind'] else [])))
  for k in RK:
      nm = f"{k['id']}_all_reachable" if not k['off'] else f"{k['id']}_unreachable"
      txt = f"{k['n']} printed percentages or rates." + (" Every one can be reached from the figures it should follow from." if not k['off'] else f" {k['off']} cannot be reached from the figures they should follow from, for example: " + "; ".join(f"{o['where']}, {o['what']} ({o['col']}): printed {o['printed']:g}, reachable range {o['lo']:g} to {o['hi']:g}" for o in k['offs'][:4]) + ".")
      results.append(dict(id=k['id'], part=3, name=nm, short=(k['kind'][0].upper() + k['kind'][1:])[:110] + (f" ({k['off']} fail)" if k['off'] else ""), text=txt, uses=["doc"]))
  FS = G.FST
  results.append(dict(id="fee1", part=5, name="just_over_half", short=f"{FS['le4']} of {FS['increases']:,} fee increases are 4% or less", text=f"Of {FS['five']} fee rows with five amounts (pages 257 to 280) there are {FS['increases']:,} year-over-year increases; {FS['le4']} are four per cent or less. The summary on page 254 says just over half.", uses=["doc"]))
  results.append(dict(id="fee2", part=5, name="decreases_only_in_2027", short=f"All {FS['decreases']} fee decreases are in 2027", text=f"{FS['decreases']} year-over-year decreases, every one in 2027, as page 255 states.", uses=["doc"]))
  for y in G.YRES:
      if y['name'] == 'Business Licence': continue
      bad = y['unchanged'] + y['other']
      results.append(dict(id=y['id'], part=5, name=y['id'] + '_counts', short=f"{y['name']} {y['year']}: {y['at']} of {y['n']} at the stated {y['claim']:g}%" + (f" ({bad} not)" if bad else ""),
                          text=f"{y['n']} amounts paired with the same fee in the {y['year'] - 1} schedule. {y['at']} are at the stated {y['claim']:g} per cent, {y['unchanged']} are unchanged and {y['other']} changed by another amount. Rows are paired by their label, so rows whose label changed between years are left out.", uses=["doc"]))
  for i, f in enumerate(FIND):
      results.append(dict(id=f"f{i}", part=4, name=f['th'], short=f['title'], text=f['text'] + " (" + f['where'] + ")", uses=["doc", "H2"]))
  return dict(
 meta=dict(title="The Calgary 2027–2030 Budget in Lean",
   subtitle="A Lean 4 check of “2027–2030 Budget: Investing for the future” (City of Calgary, C2026-0802 Attachment 2, 402 pages)",
   pills=[f"{ST['rows']:,} table rows, {ST['requests']} requests and {ST['lists'] + ST['cases']} notes read from the PDF", "Bylaw amendments (pages 363 to 398) and most charts not checked"],
   caveat="Lean checks the arithmetic of this formalization. It does not check that the figures were read off the page correctly, and it cannot say whether a forecast is realistic. Tables were read by script; three tables that exist only as pictures (pages 11, 102, 107) were typed by hand; the findings in Part 4 were typed by hand from the pages cited."),
 tiles=[dict(value=f"{ST['relations']:,}", label="sums and cross-page matches tested"),
        dict(value=f"{ST['exact']:,}", label="hold exactly as printed"),
        dict(value=str(ST['rounding']), label="more hold within rounding"),
        dict(value=str(ST['off']), label="cannot be put down to rounding"),
        dict(value=f"{ST['ratios_off']} of {ST['ratios']}", label="printed percentages and rates that cannot be reached from their own figures")],
 strip=dict(title="Every check, by part of the document",
   note="One mark per kind of check on a page or table. Select a mark to see what was tested and the result.",
   tableLabel="Show all checks as a table", axisLabel="Part of the document", groups=groups, rotate=True, minStep=16,
   ring=dict(flag="problem", label="Something does not agree")),
 forms=[dict(key="exact", label="Agrees exactly", color="plain", symbol="circle"),
        dict(key="rounding", label="Agrees within rounding", color="cond", symbol="diamond"),
        dict(key="off", label="Does not agree", color="neg", symbol="square")],
 filters=[dict(label="All"), dict(label="Agrees exactly", form="exact"), dict(label="Within rounding", form="rounding"), dict(label="Does not agree", form="off"),
          dict(label="Compares two pages", flag="cross"), dict(label="Percentage or rate", flag="ratio"), dict(label="Typed from a picture", flag="hand")],
 flagLabels=[dict(key="problem", label="Something does not agree", short="Problem"), dict(key="cross", label="Compares figures on different pages", short="Two pages"),
             dict(key="ratio", label="A percentage or rate", short="Rate"), dict(key="hand", label="Figures typed by hand from a picture of the table", short="From picture")],
 entries=entries, defaultEntry=next((e['n'] for e in entries if e['form'] == 'off'), 1),
 notes=dict(proved="Each line is a theorem in the project. Dashed chips mark a result that rests on something typed by hand. Select a line to see what it rests on in the diagram below.",
            deps="Left: what the result rests on. Right: results. A dashed box is something other than the budget text read by script.",
            axiomsPending="Lean axioms: pending build"),
 parts=[dict(id=1, title="Part 1: coverage", note=f"What was read. Pages 5 to 253: {ST['rows']:,} table rows, {ST['requests']} numbered requests, {ST['future']} lines in Appendix B, {ST['lists']} notes that give a total and {ST['cases']} capital notes. The text of pages 4 to 77 and 246 to 256 was read for claims with figures. On the department pages (78 to 245) every sentence with a figure was pulled out by script; the three dollar figures outside the notes could not be traced to anything in the document, and the rest of that text is description with nothing to test it against. Fee schedules on pages 257 to 361 were compared year to year. Not checked: the bylaw amendments (pages 363 to 398), the glossary, and charts that do not print their values."),
        dict(id=2, title="Part 2: sums and cross-page agreement", note="Each line is one kind of relation, tested wherever it occurs. Figures are rounded to the nearest unit shown, so a sum of k printed figures can be out by less than k half-units; within that bound it is counted as holding. A figure simply repeated on another page must match exactly."),
        dict(id=3, title="Part 3: percentages and rates", note="A printed percentage or rate is tested against the two printed figures it should be the quotient of, allowing each of the three its rounding."),
        dict(id=5, title="Part 5: user fees (Appendix C)", note="The five-column fee schedules on pages 257 to 280, and the Planning & Development schedules that are printed once per year, compared year to year against the increases the budget states. Business licence schedules are not listed: most of their amounts are Fire and Planning components that follow their own schedules. The bylaw amendments (pages 363 to 398) were not tested."),
        dict(id=4, title="Part 4: the places that do not agree", note="Each finding restated as a small theorem with the figures typed in from the pages cited. Lean checks the arithmetic of each; it cannot say which of two disagreeing figures is the right one.")],
 inputs=[dict(id="doc", kind="document", short="the budget", label="The budget's text, read by script"),
         dict(id="H1", kind="hand", short="H1", label="H1: three tables typed from pictures",
              text="The financial summary on page 11 and the operating tables for the Calgary Police Service (page 102) and Civic Partners (page 107) are images in the PDF. Their figures were typed by hand in viewer/image_tables.py. A second reader (a separate AI agent that had not seen this work) re-read all 168 figures from the page images; none differed."),
         dict(id="H2", kind="hand", short="H2", label="H2: figures typed from the pages cited",
              text="CalgaryBudget/Findings.lean restates each finding with figures typed in by hand, so each can be read on its own. The same failures also appear in the generated files where a script read the figures.")],
 results=results,
 footnotes=[
  "Where the data comes from: viewer/extract.py reads the table rows from the PDF text, viewer/reqs.py the numbered requests, viewer/notes.py the notes, viewer/checks.py sets up the relations, and viewer/bg_lean.py writes them out for Lean. CalgaryBudget/Findings.lean is written by hand.",
  "Premise check: a second reader re-read the hand-typed tables and the figures behind each finding in Part 4 from the PDF, without seeing this work. Every figure matched. The findings from Appendix C were added afterwards and have not had a second reading. No outside fact the budget cites (population forecasts, survey results, other cities' taxes) was looked up.",
  "The proved status and axiom lists come from the lake build log for this project, saved in viewer/axioms.json.",
  "To reuse this page for another Lean project, replace the JSON block marked TEMPLATE DATA."],
 plain=dict(
  title="Calgary’s 2027–2030 Budget: what an arithmetic check found",
  lead=f"This page reports a mechanical check of The City of Calgary’s proposed 2027–2030 Budget (402 pages, released as C2026-0802 Attachment 2). Every table on pages 5 to 253 was read by a program and tested: do the rows add up to their totals, and is the same figure the same everywhere it appears? {ST['relations']:,} sums and matches and {ST['ratios']} percentages were tested, and the fee schedules were compared year to year.",
  statusOk="All the checks below were run by computer and passed.",
  statusWait="The computer checks have not been run yet. Treat everything below as provisional.",
  short=[
   f"The budget’s arithmetic is sound. Of {ST['relations']:,} sums and cross-page matches, all but {ST['off']} hold once rounding to the nearest million is allowed for.",
   "The new capital spending of $13.1 billion can be traced through all 260 individual requests to the pages of the units that will spend it.",
   "About fifteen places disagree with each other. Most are small. Two affect what people would be told to pay: the 2029 tax bill for a typical business, and 2029 building permit fees.",
   "In the fee schedules, building permit fees for 2029 are about 7 per cent above 2028 where the budget says 3.5 per cent.",
   "This is a check of arithmetic and internal agreement. It says nothing about whether the forecasts are realistic or the spending is wise."],
  kindsTitle="How did the checks come out?",
  kindsNote="Each mark on the detailed page is one kind of check on one page or table.",
  kinds=[dict(form="exact", label="agree exactly", explain="Every figure matches as printed."),
         dict(form="rounding", label="agree within rounding", explain="The printed figures differ by a unit or two, which rounding each one to the nearest million can produce."),
         dict(form="off", label="do not agree", explain="The difference is more than rounding can produce, or a figure repeated on another page is different.")],
  issuesNote="None of these changes the budget’s totals. They are places where two parts of the document do not agree, listed roughly from most to least significant.",
  findings=[dict(title=f['title'], text=f['text'], where=f['where']) for f in FIND] + GOOD,
  limits=[
   "It checks that the document agrees with itself. It does not check any figure against the outside world: not the population forecast, not last year’s actual spending, not other cities’ tax rates.",
   "The bylaw amendments (pages 363 to 398) were not checked, nor were charts that do not print their values. The descriptive text on the department pages has almost nothing in it that can be tested against the rest of the document.",
   "Three tables are pictures in the PDF and had to be typed in by hand (pages 11, 102 and 107). A second AI reader re-read them independently and agreed on every figure. No person has checked them.",
   "The checking program (Lean) confirms the arithmetic was done correctly. It cannot confirm that each figure was read off the page correctly, and it cannot say which of two disagreeing figures is the right one.",
   "The reading that found the wording problems was done by an AI. A human reader could find more, or disagree with some."],
  lookupTitle="Look up a check",
  lookupNote="Type a page number, a department or a word to see the checks that touch it.",
  lookupPlaceholder="For example: Transit, page 64, reserves"))
