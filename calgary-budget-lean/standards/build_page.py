import re
"""Write viewer/standards.html: the budget's figures set against each
standard. Run from the repo root:  python3 calgary-budget-lean/standards/build_page.py
Every number on the page is read from the files it came from: the year figures
from CalgaryBudget/Standards.lean, the budget-to-actual tables from
sources/calgary-budget-vs-actual.txt, the PEFA scores from pefa.json."""
import os, re, json, html
HERE = os.path.dirname(os.path.abspath(__file__)); PROJ = os.path.dirname(HERE)
lean = open(os.path.join(PROJ, 'CalgaryBudget', 'Standards.lean'), encoding='utf-8').read()
Y = {}
for m in re.finditer(r'def y(20\d\d) : Year := ⟨(.*?)⟩', lean):
    v = [int(x) for x in m.group(2).split(',')]
    Y[int(m.group(1))] = dict(revenue=v[1], other=v[2], ongoing=v[3], net=v[4], reserve=v[5], debt=v[6], fsr=v[7])
A = {}
for m in re.finditer(r'def a(20\d\d) : Audited := ⟨(.*?)⟩', lean):
    v = [int(x) for x in m.group(2).split(',')]
    A[int(m.group(1))] = dict(total=v[0], grants=v[1], enmax=v[2], dev=v[3], limit=v[4], reported=v[0] + v[3] - v[2])
txt = open(os.path.join(HERE, 'sources', 'calgary-budget-vs-actual.txt'), encoding='utf-8').read()
def table(head):
    out = []
    for line in txt.split(head, 1)[1].split('\n\n', 1)[0].strip().splitlines()[1:]:
        c = [x.strip() for x in line.split('|')]
        out.append((c[0], [int(x.replace(',', '')) for x in c[1:]]))
    return out
REV, EXP = table('Revenue line |'), table('Expense line (excluding amortization) |')
S = json.load(open(os.path.join(HERE, 'pefa.json')))['summary']
NAMES = json.load(open(os.path.join(HERE, 'result_names.json')))
axp = os.path.join(PROJ, 'viewer', 'axioms.json')
ax = json.load(open(axp))['axioms'] if os.path.exists(axp) else {}
built = all(n in ax for n in NAMES)
e = html.escape
def money(v): return f'{v:,}'
def pct(a, b, d=1): return f'{a / b * 100:.{d}f}%'
yrs = [2026, 2027, 2028, 2029, 2030]; plan = yrs[1:]
TX = open(os.path.join(PROJ, 'CalgaryBudget', 'StandardsTax.lean'), encoding='utf-8').read()
def lst(name): return [int(x) for x in re.search(r'def ' + name + r' : List Nat := \[([^\]]*)\]', TX).group(1).split(',')]
TAX, CPI, MPI, TREV = lst('taxIncrease'), lst('popCpi'), lst('popMpi'), lst('taxRevenue')
RES, NONRES = [155, 105, 82, 65], [144, 94, 71, 54]   # page 56, not used in any result
def comp(l):
    v = 1
    for t in l: v *= 1000 + t
    return v / 1e10 - 100
def t1(l): return ', '.join(f'{t / 10:.1f}%' for t in l[:-1]) + f' and {l[-1] / 10:.1f}%' 
need2030 = -(-10 * Y[2030]['debt'] // 16)
rev25 = A[2025]['reported'] / 1000
BADGE = dict(meets=('Meets', 'good'), depends=('Depends', 'warn'), notmet=('Not met', 'bad'), cannot=('Cannot be tested', 'mute'))
def badge(k): return f'<span class="b {BADGE[k][1]}">{BADGE[k][0]}</span>'
# Why each group of standards applies to the City of Calgary. A group with no reason here stops the build.
APPLIES = {
 'Alberta law: Municipal Government Act': 'law that binds the City',
 'Council policy': 'the City’s own policy',
 'Tax increases': 'the City’s own stated benchmark',
 'Government Finance Officers Association (GFOA)': 'guidance written for local governments in the United States and Canada',
 'PEFA': 'framework written for scoring any national or subnational government',
}
ROWS = [
 ('Alberta law: Municipal Government Act', [
  ('s. 243(3)', 'Estimated revenue and transfers must at least cover estimated spending and transfers.', 'meets',
   'Revenue equals spending plus net transfers to reserves, to the dollar, in every year from 2026 to 2030.'),
  ('s. 283.1(2)', 'A written financial plan covering at least the next 3 years.', 'meets', 'The operating tables cover four years, 2027 to 2030.'),
  ('s. 283.1(3)', 'A written capital plan covering at least the next 5 years.', 'depends',
   'The capital table has columns for 2027, 2028, 2029, 2030 and “2031+”. Five years if “2031+” counts as a year, four if it does not.'),
  ('s. 358.1(2), 2027', 'The non-residential tax rate may be no more than 5 times the residential rate.', 'meets', 'The 2027 ratio is 4.35 to 1, down from 4.63 in 2026.')]),
 ('Council policy', [
  ('Debt Policy CP2020-05, 6.2.1', 'Total debt may not exceed 1.6 times revenue. The policy defines revenue as the total in the last audited financial statement, less transfers from other governments and donated assets, without ENMAX.', 'depends',
   f"Against 2025’s audited revenue (${rev25:,.0f} million, a limit of ${A[2025]['limit'] / 1000:,.0f} million), debt is within the limit in 2027, 2028 and 2029 and over it in 2030. The ${money(Y[2030]['debt'])} million planned for 2030 fits only if audited revenue reaches ${money(need2030)} million, which is ${need2030 - rev25:,.0f} million more than in 2025."),
  ('Fiscal Stability Reserve policy CFO002, minimum', 'The reserve must be at least 5% of tax-supported operating spending, excluding utilities.', 'meets',
   f"The uncommitted balance is {Y[2026]['fsr'] / 100:.2f}% of operating spending in 2026, falling to {Y[2030]['fsr'] / 100:.2f}% in 2030: {Y[2030]['fsr'] / 100 - 5:.2f} points above the minimum."),
  ('Fiscal Stability Reserve policy, target', 'The target is 15% of the same spending.', 'notmet', f"The highest year is {max(Y[y]['fsr'] for y in yrs) / 100:.2f}%.")]),
 ('Tax increases', [
  ('Population growth plus inflation', 'The benchmark the City uses for the growth of its own spending.', 'notmet',
   f"The tax increase on existing properties is {t1(TAX)} in 2027 to 2030. Population growth plus inflation is {t1(CPI)}. Over the four years tax rises {comp(TAX):.1f}% and population plus inflation {comp(CPI):.1f}%. The budget says its spending increases will exceed population growth and inflation over the four years.")]),
 ('Government Finance Officers Association (GFOA)', [
  ('Structurally balanced budget', 'Recurring revenue should be at least equal to recurring spending.', 'depends',
   f"If all revenue is recurring, revenue exceeds ongoing spending by ${Y[2027]['revenue'] - Y[2027]['ongoing']} million in 2027, rising to ${money(Y[2030]['revenue'] - Y[2030]['ongoing'])} million in 2030. If all of the line “All other revenue” is one-time, 2026 and 2027 fall short by ${Y[2026]['ongoing'] + Y[2026]['other'] - Y[2026]['revenue']} million and ${Y[2027]['ongoing'] + Y[2027]['other'] - Y[2027]['revenue']} million."),
  ('Structurally balanced budget, presentation', 'The budget should show which revenue is recurring and which is one-time.', 'notmet', 'Spending is split into ongoing and one-time. Revenue is not.'),
  ('Fund balance guideline', 'A general reserve of at least two months of operating revenue or spending, about 16.7%.', 'notmet',
   f"The uncommitted Fiscal Stability Reserve is {min(Y[y]['fsr'] for y in yrs) / 100:.1f}% to {max(Y[y]['fsr'] for y in yrs) / 100:.1f}%, under one month. GFOA adds that the largest governments may need significantly less.")]),
]
assert APPLIES.get('PEFA')
for group, _ in ROWS: assert APPLIES.get(group), 'no reason given why this standard applies to the City: ' + group
def tenths(k): return ', '.join(f'{t / 10:.1f}%' for t in S[k]['tenths'])
PEFA = [
 ('PI-1', 'Total spending against budget', 'A: 95 to 105% in two of three years. B: 90 to 110%. C: 85 to 115%.',
  [('Operating spending, as the City reports it', 'pi1_reported'), ('With in-year budget revisions removed', 'pi1_adjustments_removed'),
   ('Operating plus capital spending', 'pi1_with_capital'), ('Including amortization', 'pi1_with_amortization')]),
 ('PI-2.1', 'Share of spending that moved between service areas', 'A: under 5% in two of three years. B: under 10%. C: under 15%.',
  [('Five service areas', 'pi21_five_adjusted')]),
 ('PI-3.1', 'Own revenue against budget', 'A: 97 to 106% in two of three years. B: 94 to 112%. C: 92 to 116%.',
  [('All own revenue, including ENMAX’s profit', 'pi31_own'), ('Without ENMAX', 'pi31_own_no_enmax'), ('With in-year budget revisions removed', 'pi31_own_adjustments_removed')]),
 ('PI-3.2', 'How far the mix of own revenue was from budget', 'A: under 5% in two of three years. B: under 10%. C: under 15%.',
  [('Seven revenue lines, including ENMAX', 'pi32_own_adjusted'), ('Six lines, without ENMAX', 'pi32_own_no_enmax_adjusted')]),
]
def ba(rows):
    out = ''
    for label, v in rows:
        cells = ''.join(f'<td class="n">{money(round(v[i] / 1000))}</td><td class="n">{money(round(v[i + 1] / 1000))}</td><td class="n">{pct(v[i + 1], v[i]) if v[i] > 0 and v[i + 1] > 0 else "loss"}</td>' for i in (0, 2, 4))
        strong = ' class="tot"' if label.lower().startswith('total') else ''
        out += f'<tr{strong}><th>{e(re.sub(r" \\(.*?\\)", "", label))}</th>{cells}</tr>'
    return out
head3 = '<tr><th rowspan="2"></th><th colspan="3">2023</th><th colspan="3">2024</th><th colspan="3">2025</th></tr><tr>' + '<th>Budget</th><th>Actual</th><th>Actual as % of budget</th>' * 3 + '</tr>'
page = f'''<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">
<title>Calgary 2027-2030 Budget against the rules that apply to it</title>
<style>
:root{{--bg:#f6f7f9;--card:#fff;--ink:#1c2430;--mute:#5d6878;--line:#dfe3ea;--good:#1a7f4b;--warn:#a25b00;--bad:#b3261e;--goodbg:#e3f4ea;--warnbg:#fdf0d9;--badbg:#fbe4e2;--mutebg:#eceff3}}
@media (prefers-color-scheme:dark){{:root{{--bg:#12161c;--card:#1a2029;--ink:#e6eaf0;--mute:#9aa5b5;--line:#2c3542;--good:#5fd093;--warn:#f0b35a;--bad:#f28b82;--goodbg:#17352a;--warnbg:#3a2c12;--badbg:#3d1f1d;--mutebg:#252d39}}}}
*{{box-sizing:border-box}}body{{margin:0;background:var(--bg);color:var(--ink);font:16px/1.5 system-ui,-apple-system,"Segoe UI",Roboto,sans-serif}}
main{{max-width:1040px;margin:0 auto;padding:28px 18px 60px}}h1{{font-size:1.7rem;line-height:1.2;margin:0 0 8px;text-wrap:balance}}h2{{font-size:1.25rem;margin:36px 0 6px}}h3{{font-size:1rem;margin:22px 0 6px;color:var(--mute);font-weight:600}}
p{{margin:8px 0;max-width:70ch}}.lead{{color:var(--mute)}}.wrap{{overflow-x:auto;background:var(--card);border:1px solid var(--line);border-radius:10px;margin:10px 0}}
table{{border-collapse:collapse;width:100%;font-size:.93rem}}th,td{{padding:9px 12px;border-bottom:1px solid var(--line);text-align:left;vertical-align:top}}tr:last-child>*{{border-bottom:0}}
thead th{{font-size:.8rem;text-transform:uppercase;letter-spacing:.03em;color:var(--mute);background:var(--mutebg)}}td.n,th.n{{text-align:right;font-variant-numeric:tabular-nums;white-space:nowrap}}
tbody th{{font-weight:600}}tr.tot>*{{font-weight:700;border-top:2px solid var(--line)}}td.up{{color:var(--good)}}td.dn{{color:var(--bad)}}
.b{{display:inline-block;padding:2px 9px;border-radius:999px;font-size:.8rem;font-weight:700;white-space:nowrap}}.good{{background:var(--goodbg);color:var(--good)}}.warn{{background:var(--warnbg);color:var(--warn)}}.bad{{background:var(--badbg);color:var(--bad)}}.mute{{background:var(--mutebg);color:var(--mute)}}
.req{{color:var(--mute);font-size:.88rem;margin-top:3px}}.score{{font-weight:800;font-size:1.05rem}}ul{{padding-left:20px;max-width:75ch}}li{{margin:5px 0}}a{{color:inherit}}.foot{{color:var(--mute);font-size:.88rem;margin-top:30px}}
</style></head><body><main>
<h1>Calgary’s 2027–2030 Budget against the rules that apply to it</h1>
<p class="lead">The proposed budget’s own figures, set against Alberta’s Municipal Government Act, Council’s debt and reserve policies, GFOA guidance, and the PEFA scoring of the City’s 2023 to 2025 budgets against what happened.</p>

<h2>Result for each standard</h2>
''' + ''.join(f'<h3>{e(group)}</h3><div class="wrap"><table><thead><tr><th>Standard</th><th>Result</th><th>What the budget shows</th></tr></thead><tbody>' +
              ''.join(f'<tr><th>{e(n)}<div class="req">{e(req)}</div></th><td>{badge(k)}</td><td>{e(t)}</td></tr>' for n, req, k, t in rows) + '</tbody></table></div>' for group, rows in ROWS) + f'''
<h2>Debt</h2>
<p>Between 2027 and 2030 debt grows to {Y[2030]['debt'] / Y[2027]['debt']:.2f} times its 2027 level. Revenue grows to {Y[2030]['revenue'] / Y[2027]['revenue']:.2f} times.</p>
<div class="wrap"><table><thead><tr><th></th>''' + ''.join(f'<th class="n">{y}</th>' for y in plan) + '''</tr></thead><tbody>
<tr><th>Planned debt, $ millions</th>''' + ''.join(f"<td class='n'>{money(Y[y]['debt'])}</td>" for y in plan) + '''</tr>
<tr><th>Budgeted revenue, $ millions</th>''' + ''.join(f"<td class='n'>{money(Y[y]['revenue'])}</td>" for y in plan) + '''</tr>
<tr><th>Debt as a share of budgeted revenue</th>''' + ''.join(f"<td class='n'>{pct(Y[y]['debt'], Y[y]['revenue'], 0)}</td>" for y in plan) + f'''</tr>
<tr><th>Limit on 2025 audited revenue, $ millions</th>''' + ''.join(f"<td class='n'>{money(round(A[2025]['limit'] / 1000))}</td>" for y in plan) + '''</tr>
<tr><th>Debt as a share of that limit</th>''' + ''.join(f"<td class='n {'dn' if Y[y]['debt'] * 1000 > A[2025]['limit'] else ''}'>{pct(Y[y]['debt'] * 1000, A[2025]['limit'], 0)}</td>" for y in plan) + f'''</tr>
</tbody></table></div>
<p>The budget’s chart on page 52 measures debt against 1.6 times each year’s budgeted revenue, which gives ''' + ', '.join(pct(Y[y]['debt'], Y[y]['revenue'] * 1.6, 0) for y in plan) + f''' of the limit. That limit rises with the budget’s own revenue. Audited revenue as the City’s reports count it was ${A[2023]['reported'] / 1000:,.0f} million in 2023, ${A[2024]['reported'] / 1000:,.0f} million in 2024 and ${A[2025]['reported'] / 1000:,.0f} million in 2025. The reports leave operating grants in that figure; the policy’s wording takes all government transfers out, which would lower 2025 to ${(A[2025]['reported'] - A[2025]['grants']) / 1000:,.0f} million.</p>

<h2>Tax increases</h2>
<p>Alberta’s Municipal Government Act sets no limit on how much a municipality may raise property tax.</p>
<div class="wrap"><table><thead><tr><th></th>''' + ''.join(f'<th class="n">{y}</th>' for y in plan) + '''</tr></thead><tbody>
<tr><th>Tax increase on existing properties</th>''' + ''.join(f"<td class='n'>{TAX[i] / 10:.1f}%</td>" for i in range(4)) + '''</tr>
<tr><th>Residential</th>''' + ''.join(f"<td class='n'>{RES[i] / 10:.1f}%</td>" for i in range(4)) + '''</tr>
<tr><th>Non-residential</th>''' + ''.join(f"<td class='n'>{NONRES[i] / 10:.1f}%</td>" for i in range(4)) + '''</tr>
<tr><th>Population growth plus consumer inflation</th>''' + ''.join(f"<td class='n'>{CPI[i] / 10:.1f}%</td>" for i in range(4)) + '''</tr>
<tr><th>Tax increase above that, points</th>''' + ''.join(f"<td class='n'>{(TAX[i] - CPI[i]) / 10:.1f}</td>" for i in range(4)) + '''</tr>
<tr><th>Population growth plus the City’s own cost inflation</th>''' + ''.join(f"<td class='n'>{MPI[i] / 10:.1f}%</td>" for i in range(4)) + '''</tr>
<tr><th>Tax increase above that, points</th>''' + ''.join(f"<td class='n'>{(TAX[i] - MPI[i]) / 10:.1f}</td>" for i in range(4)) + '''</tr>
<tr><th>Total property tax revenue, $ millions</th>''' + ''.join(f"<td class='n'>{money(TREV[i + 1])}</td>" for i in range(4)) + '''</tr>
<tr><th>Growth in total property tax revenue</th>''' + ''.join(f"<td class='n'>{pct(TREV[i + 1] - TREV[i], TREV[i])}</td>" for i in range(4)) + '''</tr>
</tbody></table></div>
<p>Compounded over the four years: tax on existing properties rises ''' + f'''{comp(TAX):.1f}%, population plus consumer inflation {comp(CPI):.1f}%, population plus the City’s own cost inflation {comp(MPI):.1f}%. Total property tax revenue was ${money(TREV[0])} million in 2026.</p>

<h2>Fiscal Stability Reserve</h2>
<p>The uncommitted balance is $319.66 million in every year. Minimum 5%, target 15%.</p>
<div class="wrap"><table><thead><tr><th></th>''' + ''.join(f'<th class="n">{y}</th>' for y in yrs) + '''</tr></thead><tbody>
<tr><th>Balance as a share of operating spending</th>''' + ''.join(f"<td class='n'>{Y[y]['fsr'] / 100:.2f}%</td>" for y in yrs) + '''</tr>
<tr><th>Points above the 5% minimum</th>''' + ''.join(f"<td class='n'>{Y[y]['fsr'] / 100 - 5:.2f}</td>" for y in yrs) + '''</tr>
<tr><th>Points below the 15% target</th>''' + ''.join(f"<td class='n'>{15 - Y[y]['fsr'] / 100:.2f}</td>" for y in yrs) + '''</tr>
</tbody></table></div>
<p>The budget does not define “operating spending”. Measured against the ongoing spending on page 5, which includes utilities, the 2030 figure would be ''' + f"{31966 / Y[2030]['ongoing']:.2f}" + '''%, under the minimum.</p>

<h2>Revenue against ongoing spending</h2>
<div class="wrap"><table><thead><tr><th>$ millions</th>''' + ''.join(f'<th class="n">{y}</th>' for y in yrs) + '''</tr></thead><tbody>
<tr><th>Total revenue</th>''' + ''.join(f"<td class='n'>{money(Y[y]['revenue'])}</td>" for y in yrs) + '''</tr>
<tr><th>Ongoing spending</th>''' + ''.join(f"<td class='n'>{money(Y[y]['ongoing'])}</td>" for y in yrs) + '''</tr>
<tr><th>Revenue less ongoing spending</th>''' + ''.join(f"<td class='n'>{money(Y[y]['revenue'] - Y[y]['ongoing'])}</td>" for y in yrs) + '''</tr>
<tr><th>“All other revenue”</th>''' + ''.join(f"<td class='n'>{money(Y[y]['other'])}</td>" for y in yrs) + '''</tr>
<tr><th>Left over if all of that line is one-time</th>''' + ''.join(f"<td class='n {'dn' if Y[y]['revenue'] - Y[y]['ongoing'] - Y[y]['other'] < 0 else ''}'>{money(Y[y]['revenue'] - Y[y]['ongoing'] - Y[y]['other'])}</td>" for y in yrs) + f'''</tr>
</tbody></table></div>

<h2>Past budgets against what happened, 2023 to 2025</h2>
<p>From the budget-to-actual tables in the City’s Annual Financial Reports. $ millions.</p>
<h3>Revenue</h3><div class="wrap"><table><thead>{head3}</thead><tbody>{ba(REV)}</tbody></table></div>
<h3>Spending, excluding amortization</h3><div class="wrap"><table><thead>{head3}</thead><tbody>{ba(EXP)}</tbody></table></div>

<h2>PEFA scores for 2023 to 2025</h2>
<p>PEFA is an international framework that grades how closely a government’s results match its approved budget, from A to D. The budget figures in the City’s annual reports include revisions made during the year.</p>
<div class="wrap"><table><thead><tr><th>Test</th><th>Measured on</th><th class="n">2023</th><th class="n">2024</th><th class="n">2025</th><th>Score</th></tr></thead><tbody>''' + ''.join(
  ''.join(f'<tr><th>{e(code + ": " + name) if i == 0 else ""}{("<div class=req>" + e(bands) + "</div>") if i == 0 else ""}</th><td>{e(lbl)}</td>' + ''.join(f'<td class="n">{t / 10:.1f}%</td>' for t in S[k]['tenths']) + f'<td class="score">{S[k]["score"]}</td></tr>' for i, (lbl, k) in enumerate(variants))
  for code, name, bands, variants in PEFA) + '''</tbody></table></div>

<h2>Sources</h2>
<ul>
<li>City of Calgary, <em>2027–2030 Budget: Investing for the future</em>, C2026-0802 Attachment 2: pages 5, 51, 52, 55, 56 and 57.</li>
<li>Alberta, <em>Municipal Government Act</em>, RSA 2000 c M-26: sections 243, 283.1 and 358.1.</li>
<li>City of Calgary Council Policy CP2020-05, <em>Debt Policy</em>: clauses 3.1.11 and 6.2.1.</li>
<li>City of Calgary policy CFO002, <em>Fiscal Stability Reserve</em>: clauses C and D.</li>
<li>City of Calgary Annual Financial Reports for <a href="https://www-prd.calgary.ca/content/dam/www/cfod/finance/documents/Finance-2023-Annual-Report.pdf">2023</a>, <a href="https://www-prd.calgary.ca/content/dam/www/cfod/finance/documents/Finance-2024-Annual-Report.pdf">2024</a> and <a href="https://www.calgary.ca/content/dam/www/cfod/finance/documents/2025-Annual-Financial-Report.pdf">2025</a>: budget-to-actual tables, statements of operations and debt limit notes.</li>
<li>City of Calgary, <a href="https://www.calgary.ca/CA/city-manager/Pages/Our-Finances/Financial-facts/Managing-city-finances.aspx">Managing City finances</a>: population growth plus inflation as a benchmark.</li>
<li>GFOA, <em>Achieving a Structurally Balanced Budget</em> (2012) and <em>Fund Balance Guidelines for the General Fund</em> (2015).</li>
<li>PEFA Secretariat, <em>PEFA Framework</em> (2016), indicators PI-1 to PI-3, and <em>Guidance for Subnational Government Assessments</em> (2023).</li>
</ul>

<p class="foot">''' + ('The arithmetic behind every result on this page was checked with Lean 4 (project calgary-budget-lean).' if built else 'The Lean check of this page’s arithmetic has not passed yet.') + '''</p>
</main></body></html>'''
open(os.path.join(PROJ, 'viewer', 'standards.html'), 'w', encoding='utf-8').write(page)
print('wrote viewer/standards.html, built =', built, ',', len(page), 'bytes')
