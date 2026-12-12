"""Write viewer/standards.html: a plain-language page on how the budget measures
up against standards from outside it. Run from the repo root:
    python3 calgary-budget-lean/standards/build_page.py
The page reads "checked" only once viewer/axioms.json (written by
tools/build_viewer.py from a passing build log) lists every result named here.
"""
import os, json
HERE = os.path.dirname(os.path.abspath(__file__)); PROJ = os.path.dirname(HERE); ROOT = os.path.dirname(PROJ)
TRACK = json.load(open(os.path.join(HERE, 'track.json')))
NICE = {'total_revenues': 'Total revenue (financial-statement basis)', 'total_expenses': 'Total spending, excluding amortization'}

# form: meets / reading (depends on how the rule is read) / notmet / cannot (cannot tell from the budget) / open (waits for the tolerance)
E = [
 ('MGA s. 243(3)', 'Alberta law', 'Revenue and transfers must at least cover spending and transfers.', 'meets',
  'Met in every year, 2026 to 2030, exactly: the budget is built to balance to zero.', ['mga_243_3_every_year', 'mga_243_3_2027_only', 'mga_243_3_exactly_balanced']),
 ('MGA s. 283.1(2)', 'Alberta law', 'A written financial plan for at least the next 3 years.', 'meets',
  'The operating tables cover 2027 to 2030, four years.', ['mga_283_1_operating_years']),
 ('MGA s. 283.1(3)', 'Alberta law', 'A written capital plan for at least the next 5 years.', 'reading',
  'Met if the “2031+” column counts as a fifth year; four years if only single-year columns count.', ['mga_283_1_capital_years']),
 ('MGA s. 358.1(2), 2027', 'Alberta law', 'Business tax rate no more than 5 times the residential rate.', 'meets',
  'The 2027 ratio is expected to be 4.35 to 1 (4.63 in 2026).', ['mga_358_1_tax_ratio_2027']),
 ('MGA s. 358.1(2), 2028-2030', 'Alberta law', 'The same rule for later years.', 'cannot',
  'The budget prints no ratio for 2028 to 2030.', []),
 ('Debt Policy 6.2.1, same-year revenue', 'Council policy', 'Total debt no more than 1.6 times revenue.', 'meets',
  'Using each year’s budgeted revenue, debt uses 45, 57, 69 and 80 per cent of the limit, 2027 to 2030.', ['debt_limit_reading_same_year_revenue', 'debt_limit_share_reading_same_year', 'debt_limit_2026_chart_not_reproduced']),
 ('Debt Policy 6.2.1, audited revenue', 'Council policy', 'The same limit, with revenue as the policy defines it.', 'reading',
  'The policy counts revenue from the last audited statement, less government transfers and donated assets, without ENMAX. 2030’s debt fits only if that revenue reaches $6,274 million. 2025’s was $5,354 million as the City’s reports count it, or $5,142 million if operating grants also come out, as the policy’s wording says.', ['debt_limit_2030_needs_revenue', 'debt_limit_2029_needs_revenue', 'debt_limit_reports_method_reproduced', 'debt_limit_literal_reading_not_reports_method', 'debt_limit_against_2025_revenue_reported', 'debt_limit_against_2025_revenue_literal', 'debt_limit_2030_gap_from_2025']),
 ('Debt Policy 6.2.2 and 6.2.3', 'Council policy', 'Limits on yearly debt payments.', 'cannot',
  'The budget does not print yearly debt payments.', []),
 ('FSR policy, minimum', 'Council policy', 'Fiscal Stability Reserve at least 5 per cent of operating spending.', 'reading',
  'Met in every year on the budget’s own figures, by 0.19 points in 2030. Not met in 2030 if measured against page 5’s ongoing spending.', ['fsr_minimum_uncommitted_reading', 'fsr_margin_shrinks', 'fsr_minimum_against_ongoing']),
 ('FSR policy, clause B', 'Council policy', 'One-time spending paid from the reserve limited to the reserve’s projected investment income.', 'cannot',
  'The budget prints neither figure. The clause also speaks of a three-year cycle; this budget covers four years.', []),
 ('FSR policy, target', 'Council policy', 'Fiscal Stability Reserve target of 15 per cent.', 'notmet',
  'Not reached in any year; the budget shows 5.19 to 6.93 per cent.', ['fsr_target_uncommitted_reading']),
 ('GFOA structural balance', 'Outside Alberta', 'Recurring revenue at least equal to recurring spending.', 'reading',
  'Met in every year if all revenue is recurring. Short by $42 and $40 million in 2026 and 2027 if all of “All other revenue” is one-time.', ['structural_balance_threshold', 'structural_balance_margins', 'structural_balance_all_recurring', 'structural_balance_other_revenue_one_time']),
 ('GFOA structural balance, presentation', 'Outside Alberta', 'The budget should show how recurring revenue lines up with recurring spending.', 'notmet',
  'The budget splits spending into ongoing and one-time but does not split revenue. (Found by reading, not computed.)', []),
 ('GFOA fund balance', 'Outside Alberta', 'A general reserve of at least two months of operating revenue or spending.', 'notmet',
  'Under 1 month in every year, if the uncommitted Fiscal Stability Reserve is the reserve that counts. GFOA says the largest cities may need significantly less.', ['gfoa_two_months_not_met']),
]
for t in TRACK:
    E.append((f"Budget vs actual: {NICE.get(t['id'], t['label'])}", 'Past actuals', 'The City’s 2023 to 2025 budgets for this line, against what happened.', 'open',
              f"All three years land within your tolerance if it is {t['min_tolerance']} per cent or more." +
              {3: ' The actual came in above budget every year.', 0: ' The actual came in below budget every year.'}.get(t['years_actual_above_budget'], ''),
              [f"track_{t['id']}"] + ([f"track_{t['id']}_always_{'above' if t['years_actual_above_budget'] == 3 else 'below'}"] if t['years_actual_above_budget'] in (0, 3) else [])))

entries = [dict(n=i + 1, ref=r, where=w, quote=q, form=f, plain=p) for i, (r, w, q, f, p, _) in enumerate(E)]
NAMES = [n for *_, ns in E for n in ns]
axp = os.path.join(PROJ, 'viewer', 'axioms.json')
ax = json.load(open(axp))['axioms'] if os.path.exists(axp) else {}
built = all(n in ax for n in NAMES)

tol_lines = sorted(TRACK, key=lambda t: t['min_tolerance'])
plain = dict(
 title="Calgary’s 2027–2030 Budget against outside standards",
 lead="A number can only be called realistic or prudent against some standard. This page tests The City of Calgary’s proposed 2027–2030 Budget against four: Council’s own debt and reserve policies, Alberta’s Municipal Government Act, the City’s own record of budgets against actual results for 2023 to 2025, and guidance from the Government Finance Officers Association (GFOA), which serves governments across the United States and Canada. Where a rule can be read two ways, both are shown. Each result says whether the budget meets a stated standard under a stated reading, not whether the budget is good.",
 statusOk="All the computer checks below were run and passed.",
 statusWait="The computer checks for this page have not been run yet. Treat everything below as provisional.",
 short=[
  "Alberta law: the budget balances in every year, as the Act requires, and plans far enough ahead. The 2027 business-to-residential tax ratio (4.35 to 1) is under the 5 to 1 cap.",
  "Council’s debt limit: met in every year if each year’s budgeted revenue is used, rising to 80 per cent of the limit in 2030. The policy itself counts audited revenue, and by that measure 2030’s debt fits only if audited revenue grows to about $6.3 billion, from $5.4 billion in 2025 as the City’s reports count it.",
  "Council’s reserve policy: the Fiscal Stability Reserve stays above its 5 per cent minimum on the budget’s own figures, by 0.19 points in 2030, and never reaches the 15 per cent target.",
  "GFOA: recurring revenue covers ongoing spending unless much of the revenue the budget calls “All other revenue” is one-time; the budget does not say which revenue is recurring.",
  f"Past actuals: the City’s budgets for 2023 to 2025 were closest on total spending and on sales of goods and services (within {tol_lines[0]['min_tolerance']} per cent) and furthest on investment income (up to {max(t['min_tolerance'] for t in TRACK)} per cent; the budget was too low every year). Whether that is close enough depends on a tolerance that has not been chosen yet."],
 kindsTitle="How did the budget measure up?",
 kindsNote="Each mark is one standard, or one line of the City’s past budgets.",
 kinds=[dict(form="meets", label="meets the standard", explain="Met under every reading tested."),
        dict(form="reading", label="depends on how the rule is read", explain="Met under one reasonable reading of the rule and not under another. Both are shown."),
        dict(form="notmet", label="does not meet the standard", explain="Not met under the reading tested."),
        dict(form="cannot", label="cannot tell from the budget", explain="The budget does not print the figures the rule needs."),
        dict(form="open", label="waits for a tolerance", explain="The City’s past budgets for this line, against what happened. Whether they count as close enough depends on a tolerance that has not been chosen.")],
 issuesTitle="What each standard says",
 issuesNote="Where a result depends on a reading, the reading is named. The figures are the budget’s own, from the pages cited.",
 findings=[
  dict(title="How does any city decide what the best budget is?",
       text="There is no single test, and no outside body certifies a budget as best. Four kinds of standard are used, and this page tries each. The law sets a floor: Alberta’s Municipal Government Act requires a balanced operating budget each year and multi-year plans. Council sets its own limits by policy: Calgary’s on debt and on its Fiscal Stability Reserve. Professional bodies publish practices: GFOA recommends that recurring revenue cover recurring spending, and that a general reserve hold about two months of operating spending. Track record shows how close past budgets came to what happened. Credit rating agencies also judge city finances; Calgary’s Debt Policy targets an AA+ rating from S&P, and the budget expects to keep it, but the agencies’ methods were not read for this page. Beyond these, choosing what to spend on is a political decision that Council makes and voters judge.",
       where="Sources: MGA ss. 242-244, 283.1, 358.1; Council policies CP2020-05 and CFO002; GFOA best practices (2012, 2015); City of Calgary Annual Financial Reports 2023-2025"),
  dict(title="The budget balances in every year, as Alberta law requires",
       text="The Act says estimated revenue and transfers “must be at least sufficient” to pay estimated spending and transfers. On page 5, revenue equals spending plus net transfers to reserves exactly in every year from 2026 to 2030. This holds whether the rule applies only to 2027 or to every year of the plan.",
       where="MGA s. 243(3); budget page 5 (mga_243_3_every_year, mga_243_3_2027_only, mga_243_3_exactly_balanced)"),
  dict(title="Debt stays within Council’s limit only if revenue keeps growing as budgeted",
       text="Council’s Debt Policy says total debt “shall not exceed 1.6 times Revenue”. The chart on page 52 measures debt against each year’s budgeted revenue, which includes government operating grants: on that basis debt uses 45, 57, 69 and 80 per cent of the limit from 2027 to 2030, exactly as the chart shows. The policy defines Revenue differently: the total in the City’s last audited financial statement, less “any transfers from other levels of government”, less donated assets, and without ENMAX. For the $10,038 million of debt planned for 2030, that audited revenue would have to be at least $6,274 million. In 2025 it was $5,354 million as the City’s own audited reports count it, so it has to grow by about 17 per cent first. The reports leave operating grants in, though the policy’s wording takes out any government transfers; read that way, 2025’s figure is $5,142 million and the growth needed is about 22 per cent. The chart’s 2026 figure (43 per cent) could not be reproduced from the budget’s figures.",
       where="Debt Policy CP2020-05, 6.2.1 and 3.1.11; budget pages 5 and 52; Annual Financial Reports 2023-2025, debt limit notes and statements of operations (debt_limit_reading_same_year_revenue, debt_limit_share_reading_same_year, debt_limit_2026_chart_not_reproduced, debt_limit_2030_needs_revenue, debt_limit_reports_method_reproduced, debt_limit_literal_reading_not_reports_method, debt_limit_against_2025_revenue_reported, debt_limit_against_2025_revenue_literal, debt_limit_2030_gap_from_2025)"),
  dict(title="The reserve stays just above its minimum and below its target",
       text="Council’s policy sets the Fiscal Stability Reserve minimum at 5 per cent and the target at 15 per cent of tax-supported operating spending, excluding utilities. The budget holds the uncommitted balance at $319.66 million, falling from 6.93 per cent of operating spending in 2026 to 5.19 per cent in 2030, so the minimum is met with 0.19 points to spare and the target is never reached. The budget does not say what its “operating spending” includes. Measured against page 5’s ongoing spending instead, 2030 would be 4.77 per cent, under the minimum. The policy’s own text does not say whether money already committed counts; the City’s 2023 annual report says Council decided in December 2023 that it does not, which is the basis used here. The policy also limits one-time spending paid from the reserve to its projected investment income, and the budget prints neither figure, so that rule cannot be checked.",
       where="Policy CFO002, clauses B, C and D; 2023 Annual Financial Report page 28; budget page 52 (fsr_minimum_uncommitted_reading, fsr_target_uncommitted_reading, fsr_margin_shrinks, fsr_minimum_against_ongoing)"),
  dict(title="Recurring revenue covers ongoing spending, unless much of “All other revenue” is one-time",
       text="GFOA recommends that “recurring revenues are greater than or equal to recurring expenditures”. Page 5 splits spending into ongoing and one-time but does not split revenue, which GFOA also asks budgets to show. If all revenue is recurring, every year passes with room to spare: $784 million in 2027, rising to $1,163 million in 2030. The line “All other revenue” includes sales of City assets and developer contributions, which GFOA counts as one-time, alongside returns from City-owned utilities and grants, which recur. If all of it were one-time, 2026 and 2027 would fall short by $42 and $40 million.",
       where="GFOA, Achieving a Structurally Balanced Budget (2012); budget page 5 (structural_balance_threshold, structural_balance_margins, structural_balance_all_recurring, structural_balance_other_revenue_one_time)"),
  dict(title="The reserve is well under GFOA’s two-month guideline, which may not fit a city this size",
       text="GFOA recommends a general reserve of “no less than two months” of regular operating revenue or spending, about 16.7 per cent. The uncommitted Fiscal Stability Reserve is under one month in every year. Two cautions: GFOA writes for US fund accounting, and Calgary has no exact equivalent of the reserve it means; and GFOA itself says a “significantly lower” level may suit the largest governments.",
       where="GFOA, Fund Balance Guidelines for the General Fund (2015), including its note 5; budget page 52 (gfoa_two_months_not_met)"),
  dict(title="Past budgets: close on spending, far off on investment income",
       text="The City’s annual reports compare each year’s budget with what happened. Over 2023 to 2025, total spending came in under budget every year, by at most 2.2 per cent. Total revenue came in over budget every year, by up to 10.2 per cent. Investment income came in over budget by 99 to 183 per cent, every year. Whether the new budget counts as realistic by this standard depends on how close is close enough. That tolerance has not been chosen; the full list gives, for each line, the smallest tolerance its record meets. These reports use a different basis from the budget’s page 5 tables, and the standard assumes the new budget is prepared the way the old ones were.",
       where="Annual Financial Reports 2023, 2024 and 2025, budget-to-actual tables (track_ results)"),
 ],
 limits=[
  "A computer program (Lean) confirms the arithmetic for each result. It cannot confirm that each figure was copied correctly, that a reading of a rule is the right one, or that a standard is the right one to use. Its own logic is assumed to be sound, which it cannot show from inside.",
  "The Debt Policy and the Fiscal Stability Reserve policy were read whole from their PDFs. The 2023 to 2025 annual reports were read from full-text copies made from each PDF; every page is present, and every budget-to-actual figure used here was checked by a script against those copies. Council’s December 2023 decision on the reserve (EC2023-1211) was not read; it is known here only from the 2023 annual report.",
  "Not read: Alberta’s debt limit regulation, the City of Calgary Charter regulation (which can change parts of the Act for Calgary), the City’s Long Range Financial Plan, and the credit rating agencies’ methods.",
  "A second AI reader, which had not seen this work, re-read the rules and the budget figures and got the same results. No person has checked them.",
  "None of this says whether the spending is wise or the forecasts are right. It says how the budget compares with stated standards under stated readings."],
 lookupTitle="Look up a standard", lookupNote="Type a word to see every standard or budget line that mentions it.",
 lookupPlaceholder="For example: debt, reserve, investment")
d = dict(meta=dict(buildOk=built), forms=[dict(key="meets", label="Meets", color="good"), dict(key="reading", label="Depends on reading", color="cond"),
                                    dict(key="notmet", label="Does not meet", color="neg"), dict(key="cannot", label="Cannot tell", color="plain"),
                                    dict(key="open", label="Waits for a tolerance", color="accent")],
         entries=entries, plain=plain)
t = open(os.path.join(ROOT, 'tools', 'template_plain.html'), encoding='utf-8').read()
t = t.replace('__TITLE__', plain['title']).replace('__SEARCH__', 'The City of Calgary 2027-2030 Budget tested against outside standards.')
t = t.replace('__DATA__', json.dumps(d, ensure_ascii=False).replace('</', '<\\/'))
open(os.path.join(PROJ, 'viewer', 'standards.html'), 'w', encoding='utf-8').write(t)
json.dump(NAMES, open(os.path.join(HERE, 'result_names.json'), 'w'), indent=0)
print('wrote viewer/standards.html,', len(entries), 'entries, built =', built, ',', len(NAMES), 'results named')
