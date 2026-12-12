"""Arithmetic checks on the catalogued table rows. Each check is one relation
between printed figures: the left side as printed, the right side as computed,
and how many printed figures take part (which sets how far rounding alone
could pull them apart: each printed figure is within half a unit of its true
value, so k figures can differ by less than k/2)."""
import json, os, re, collections
HERE = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(HERE, 'extracted.json'), encoding='utf-8'))
ROWS = D['rows']
T = collections.OrderedDict()
for r in ROWS: T.setdefault(tuple(r['cont']) if r.get('cont') else (r['page'], r['table']), []).append(r)
CHECKS = []
def add(kind, where, what, col, printed, computed, k, ids, scale=1):
    terms = list(computed) if isinstance(computed, (list, tuple)) else [computed]
    computed = sum(terms)
    diff = round((printed - computed) * scale)
    status = 'exact' if diff == 0 else ('rounding' if abs(diff) * 2 < k else 'off')
    CHECKS.append(dict(kind=kind, where=where, what=what, col=col, printed=printed, computed=round(computed, 4), diff=diff, k=k, status=status, ids=ids, scale=scale, terms=[round(t, 4) for t in terms]))
def kindof(rows):
    h = rows[0]['heading']
    if h.startswith('Operating budget ($ millions)') and any(r['label'] == 'Net budget' for r in rows): return 'operating'
    if h.startswith('Operating budget overview by business unit') or h == 'Business unit net budget': return 'ov_op'
    if h.startswith('Capital budget overview by business unit') or h == 'Business unit': return 'ov_cap'
    if h.startswith('Capital budget ($ millions)'): return 'capital'
    if re.match(r'Full.time equivalents per', h, re.I): return 'fte_rate'
    if re.match(r'Full.time equivalents', h, re.I): return 'fte'
    return 'other'
KIND = {k: kindof(v) for k, v in T.items()}
def where(rows): r = rows[0]; return f"p. {r['page']}" + (f", {r['unit'] or r['dept']}" if (r['unit'] or r['dept']) else '')
OPS, OVOP, OVCAP, CAP, FTE, RATE = {}, {}, {}, {}, {}, {}
for key, rows in T.items():
    kd = KIND[key]; n = len(rows[0]['cols'])
    if kd == 'operating':
        by = {}
        for r in rows: by[(r['group'].replace('Reserve activity', 'Reserve Activity').replace('For Approval', 'Reserve Activity'), r['label'])] = r
        g = lambda a, b: by.get((a, b))
        ctx = rows[0]['unit'] or rows[0]['dept']
        OPS[(rows[0]['dept'], rows[0]['unit'])] = by
        for grp in ('Expenditures', 'Less: Recoveries', 'Less: Revenue'):
            a, b, t = g(grp, 'Ongoing'), g(grp, 'One-time'), g(grp, 'Total')
            if a and b and t:
                for c in range(n): add('operating: ongoing + one-time = total', where(rows), f"{ctx}: {grp}", rows[0]['cols'][c], t['vals'][c], [a['vals'][c], b['vals'][c]], 3, [a['id'], b['id'], t['id']])
        net = next((r for r in rows if r['label'] == 'Net budget'), None)
        e, rc, rv, co, wd = g('Expenditures', 'Total'), g('Less: Recoveries', 'Total'), g('Less: Revenue', 'Total'), g('Reserve Activity', 'Contribution'), g('Reserve Activity', 'Less: Withdrawal')
        if net and all((e, rc, rv, co, wd)):
            for c in range(n): add('operating: net budget = expenditures - recoveries - revenue + contribution - withdrawal', where(rows), f"{ctx}: Net budget", rows[0]['cols'][c], net['vals'][c], [e['vals'][c], -rc['vals'][c], -rv['vals'][c], co['vals'][c], -wd['vals'][c]], 6, [x['id'] for x in (net, e, rc, rv, co, wd)])
    elif kd in ('ov_op', 'ov_cap', 'capital', 'fte'):
        tot = [r for r in rows if r['label'].lower().startswith('total')]
        body = [r for r in rows if not r['label'].lower().startswith('total')]
        ctx = rows[0]['unit'] or rows[0]['dept']
        {'ov_op': OVOP, 'ov_cap': OVCAP, 'capital': CAP, 'fte': FTE}[kd].setdefault((rows[0]['dept'], rows[0]['unit']), []).extend(rows)
        if tot and body and rows[-1] is tot[-1]:
            t = tot[-1]
            for c in range(min(n, len(t['vals']))):
                if all(len(b['vals']) > c for b in body):
                    add({'ov_op': 'business units add up to the department (operating)', 'ov_cap': 'business units add up to the department (capital)', 'capital': 'capital projects add up to the total', 'fte': 'staff counts add up to the total'}[kd],
                        where(rows), f"{ctx}: Total", rows[0]['cols'][c], t['vals'][c], [b['vals'][c] for b in body], len(body) + 1, [t['id']] + [b['id'] for b in body])
    elif kd == 'fte_rate':
        RATE.setdefault((rows[0]['dept'], rows[0]['unit']), []).extend(rows)
if __name__ == '__main__':
    c = collections.Counter((x['kind'], x['status']) for x in CHECKS)
    for k, v in sorted(c.items()): print(v, k)
    for x in CHECKS:
        if x['status'] == 'off': print('OFF', x['where'], '|', x['what'], x['col'], 'printed', x['printed'], 'computed', x['computed'], 'k', x['k'])
    print(collections.Counter(KIND.values()))

# ---------------------------------------------------------------- across tables
def norm(s): return re.sub(r'[^a-z0-9]', '', s.lower().replace('&', 'and'))
def same(kind, where_, what, col, a, b, ids):
    CHECKS.append(dict(kind=kind, where=where_, what=what, col=col, printed=a, computed=b, diff=round(a - b), k=2, status='exact' if a == b else 'off', ids=ids, scale=1, cross=True, terms=[b]))
UNMATCHED = []
YRS5 = ['2026', '2027', '2028', '2029', '2030']
def netrow(by): return next((r for (g, l), r in by.items() if l == 'Net budget'), None)
for (dept, unit), by in OPS.items():
    if unit is None or unit == dept:
        ov = OVOP.get((dept, None)) or OVOP.get((dept, dept))
        net = netrow(by)
        if ov and net:
            t = [r for r in ov if r['label'].lower().startswith('total')][-1]
            for c, y in enumerate(YRS5): same('department net budget is the same in both of its tables', f"p. {net['page']} and p. {t['page']}", f"{dept}: net budget", y, net['vals'][c], t['vals'][c], [net['id'], t['id']])
for (dept, _), ov in OVOP.items():
    for r in ov:
        if r['label'].lower().startswith('total'): continue
        hit = [(d, u) for (d, u) in OPS if u and norm(u) == norm(r['label']) and d == dept]
        if not hit: UNMATCHED.append(('operating overview', dept, r['label'], r['page'])); continue
        net = netrow(OPS[hit[0]])
        for c, y in enumerate(YRS5): same("business unit net budget is the same on its own page and in its department's table", f"p. {r['page']} and p. {net['page']}", f"{r['label']}: net budget", y, r['vals'][c], net['vals'][c], [r['id'], net['id']])
for (dept, _), ov in OVCAP.items():
    for r in ov:
        if r['label'].lower().startswith('total'): continue
        hit = [(d, u) for (d, u) in CAP if u and norm(u) == norm(r['label']) and d == dept]
        if not hit: UNMATCHED.append(('capital overview', dept, r['label'], r['page'])); continue
        tots = [x for x in CAP[hit[0]] if x['label'].lower().startswith('total')]
        if not tots: UNMATCHED.append(('capital total', dept, r['label'], r['page'])); continue
        t = tots[-1]
        for c, y in enumerate(r['cols'][:len(r['vals'])]): same("business unit capital total is the same on its own page and in its department's table", f"p. {r['page']} and p. {t['page']}", f"{r['label']}: capital", y, r['vals'][c], t['vals'][c], [r['id'], t['id']])
if __name__ == '__main__':
    c = collections.Counter((x['kind'], x['status']) for x in CHECKS if x.get('cross'))
    for k, v in sorted(c.items()): print(v, k)
    for x in CHECKS:
        if x.get('cross') and x['status'] == 'off': print('OFF', x['where'], '|', x['what'], x['col'], x['printed'], 'vs', x['computed'])
    print('UNMATCHED', UNMATCHED)
    print('big rounding gaps:', [(x['where'], x['what'], x['col'], x['diff'], x['k']) for x in CHECKS if not x.get('cross') and abs(x['diff']) >= 3])
    capt = [k for k, v in T.items() if KIND[k] == 'capital']
    print('capital tables', len(capt), 'with total last', sum(1 for k in capt if T[k][-1]['label'].lower().startswith('total')), [k for k in capt if not T[k][-1]['label'].lower().startswith('total')])
    print('fte tables', [(k, T[k][-1]['label'], len(T[k])) for k, v in T.items() if KIND[k] == 'fte'])
    print('other', [(k, T[k][0]['heading'][:40], len(T[k])) for k in T if KIND[k] == 'other'])

# ---------------------------------------------------------------- corporate pages (relations named by page and row label)
def V(page, pat, nth=0, heading=None):
    hits = [r for r in ROWS if r['page'] == page and re.search(pat, r['label']) and (heading is None or re.search(heading, r['heading']))]
    assert len(hits) > nth, (page, pat, nth, len(hits))
    return hits[nth]
def rel(kind, what, lhs, terms, cols=None, unit=1, where_=None):
    """lhs row = signed sum of term rows, column by column."""
    n = min([len(lhs['vals'])] + [len(t['vals']) for _, t in terms]) if cols is None else cols
    for c in range(n):
        col = lhs['cols'][c] if c < len(lhs['cols']) else '?'
        add(kind, where_ or f"p. {lhs['page']}", what, col, lhs['vals'][c], [sg * t['vals'][c] for sg, t in terms], len(terms) + 1, [lhs['id']] + [t['id'] for _, t in terms], scale=unit)
def eq(kind, what, a, b, cols=5, offa=0, offb=0):
    for c in range(cols):
        same(kind, f"p. {a['page']} and p. {b['page']}", what, a['cols'][c + offa], a['vals'][c + offa], b['vals'][c + offb], [a['id'], b['id']])
def change(kind, row, base=0, nxt=1, col=5, k=3):
    add(kind, f"p. {row['page']}", f"{row['label']}: change in 2027", '2027 less 2026', row['vals'][col], [row['vals'][nxt], -row['vals'][base]], k, [row['id']])
RATIOS = []
def ratio(kind, what, where_, col, printed, decimals, num, numhw, den, denhw, scale=1.0, ids=()):
    """printed (rounded to `decimals`) must be reachable from num/den when each may be off by its half-width."""
    lo = (num - numhw) / (den + denhw) * scale if num >= 0 else (num - numhw) / (den - denhw) * scale
    hi = (num + numhw) / (den - denhw) * scale if num >= 0 else (num + numhw) / (den + denhw) * scale
    hw = 0.5 * 10 ** (-decimals)
    ok = lo - hw <= printed <= hi + hw
    RATIOS.append(dict(args=dict(printed=printed, decimals=decimals, num=num, numhw=numhw, den=den, denhw=denhw, scale=scale), kind=kind, what=what, where=where_, col=col, printed=printed, lo=round(lo, 4), hi=round(hi, 4), best=round(num / den * scale, 4), status='ok' if ok else 'off', ids=list(ids)))
S5 = 'the operating and capital summary (p. 5)'
p5 = lambda pat, nth=0: V(5, pat, nth)
rev5 = [p5('^Property tax'), p5('^Sales'), p5('^Investment'), p5('^Franchise'), p5('^All other')]
rel('summary: revenue lines add up to total revenue', 'Total revenue', p5('^Total revenue'), [(1, r) for r in rev5])
rel('summary: ongoing + one-time = expenditures before reserves', 'Total expenditures net of reserve activity', p5('^Total expenditures net'), [(1, p5('^Ongoing')), (1, p5('^One-time'))])
rel('summary: expenditures + net reserve activity = total expenditures', 'Total expenditures', p5('^Total expenditures$'), [(1, p5('^Total expenditures net')), (1, p5('^Net reserve'))])
eq('summary: total expenditures equal total revenue', 'Total expenditures and total revenue', p5('^Total expenditures$'), p5('^Total revenue'), cols=6)
for r in rev5 + [p5('^Total revenue'), p5('^Ongoing'), p5('^One-time'), p5('^Total expenditures net'), p5('^Net reserve'), p5('^Total expenditures$')]: change('summary: "change in 2027" is 2027 less 2026', r)
cap5 = [p5('^Developer'), p5('^Grants'), p5('^Reserves'), p5('^Tax-supported'), p5('^Self-supported')]
rel('summary: capital funding sources add up to the grand total', 'Capital grand total', p5('^Grand total'), [(1, r) for r in cap5])
# consolidated budget (p. 6)
p6 = lambda pat, nth=0: V(6, pat, nth)
rel('consolidated: revenues per annual report', 'Revenues per annual report', p6('^Revenues per'), [(1, p6('^Operating per budget', 0)), (1, p6('^Operating – earnings'))])
rel('consolidated: other contributions and transfers', 'Other contributions and transfers per annual report', p6('^Other contributions'), [(1, p6('^Capital per budget', 0)), (1, p6('^others')), (1, p6('reconciliation – debt', 0)), (1, p6('reconciliation – reserves'))])
rel('consolidated: expenditures per annual report', 'Expenditures per annual report', p6('^Expenditures per'), [(1, p6('^Operating per budget', 1)), (1, p6('^Capital per budget', 1)), (1, p6('^Related authorities')), (1, p6('^Intercompany')), (1, p6('amortization')), (1, p6('capital additions')), (1, p6('reconciliation – debt', 1))])
rel('consolidated: annual surplus = revenues + other contributions - expenditures', 'Annual surplus', p6('^Annual surplus'), [(1, p6('^Revenues per')), (1, p6('^Other contributions')), (-1, p6('^Expenditures per'))])
eq('the same figure on two pages', 'Operating revenue (consolidated budget and summary)', p6('^Operating per budget', 0), p5('^Total revenue'))
eq('the same figure on two pages', 'Operating expenditures (consolidated budget and summary)', p6('^Operating per budget', 1), p5('^Total expenditures net'))
eq('the same figure on two pages', 'Capital budget (consolidated budget and summary)', p6('^Capital per budget', 0), p5('^Grand total'))
eq('the same figure on two pages', 'Capital budget, revenue and expenditure sides of the consolidated budget', p6('^Capital per budget', 0), p6('^Capital per budget', 1))
# operating revenue (p. 53)
p53 = lambda pat: V(53, pat)
r53 = [p53('^Total City property'), p53('^Sales'), p53('^Franchise'), p53('^Investment'), p53('^Licenses'), p53('^Fines'), p53('^Government'), p53('^Return'), p53('^Other non-tax')]
rel('operating revenue: lines add up to the total', 'Total operating revenue', p53('^Total operating'), [(1, r) for r in r53], cols=6)
for r in r53 + [p53('^Total operating'), p53('^Reserve withdrawal')]:
    change('operating revenue: "change for 2027" is 2027 less 2026', r)
    ratio('operating revenue: per cent change', r['label'], 'p. 53', '2027', r['vals'][6], 0, r['vals'][5], 0.5, r['vals'][0], 0.5, 100, [r['id']])
for a, b in (('^Total City property', '^Property tax'), ('^Sales', '^Sales'), ('^Franchise', '^Franchise'), ('^Investment', '^Investment'), ('^Total operating', '^Total revenue')):
    eq('the same figure on two pages', f"{p53(a)['label']} (operating revenue table and summary)", p53(a), p5(b), cols=6)
rel('summary "all other revenue" = licences + fines + grants + return on equity + other', 'All other revenue', p5('^All other'), [(1, p53(x)) for x in ('^Licenses', '^Fines', '^Government', '^Return', '^Other non-tax')], cols=6, where_='p. 5 and p. 53')
# operating expenditures (p. 64, 65)
p64 = lambda pat: V(64, pat)
DN = ['Operational Services', 'Community Services', 'Calgary Police Service', 'Corporate Services', 'Corporate Programs', 'Planning & Development Services', 'Civic Partners', 'Infrastructure Services', 'Council']
d64 = [p64('^' + re.escape(d) + '$') for d in DN]
rel('expenditures by department add up to the total', 'Total departmental expenditures', p64('^Total departmental'), [(1, r) for r in d64], cols=6)
rel('contributions to reserves add up', 'Total contributions to reserves', p64('^Total contributions'), [(1, p64('^Contribution to capital')), (1, p64('^Contributions to other'))], cols=6)
for r in d64 + [p64('^Total departmental'), p64('^Contribution to capital'), p64('^Contributions to other'), p64('^Total contributions')]:
    change('expenditures by department: "change in 2027" is 2027 less 2026', r)
    ratio('expenditures by department: per cent change', r['label'], 'p. 64', '2027', r['vals'][6], 0, r['vals'][5], 0.5, r['vals'][0], 0.5, 100, [r['id']])
eq('the same figure on two pages', 'Total departmental expenditures (p. 64) and expenditures before reserves (p. 5)', p64('^Total departmental'), p5('^Total expenditures net'), cols=6)
rel('net reserve activity (p. 5) = contributions to reserves (p. 64) less reserve withdrawals (p. 53)', 'Net reserve activity', p5('^Net reserve'), [(1, p64('^Total contributions')), (-1, p53('^Reserve withdrawal'))], cols=6, where_='p. 5, p. 53 and p. 64')
for d, r in zip(DN, d64):
    by = OPS.get((d, None)) or OPS.get((d, d))
    e, rc = by[('Expenditures', 'Total')], by[('Less: Recoveries', 'Total')]
    rel("department expenditures net of recoveries (p. 64) = the department's own expenditures less recoveries", d, r, [(1, e), (-1, rc)], cols=5, where_=f"p. 64 and p. {e['page']}")
p65 = lambda pat: V(65, pat)
eq('the same figure on two pages', 'Total department expenditures (p. 65 and p. 64)', p65('^Total department'), p64('^Total departmental'))
eq('the same figure on two pages', 'Total contribution to reserves (p. 65 and p. 64)', p65('^Total contribution to'), p64('^Total contributions'))
rel('tax-supported and utility: total City expenditure', 'Total City expenditure', p65('^Total City'), [(1, p65('^Total department')), (1, p65('^Total contribution to'))])
rel('tax-supported and utility: total utility expenditure', 'Total utility expenditure', p65('total utility expenditure'), [(1, p65('utility exp. net')), (1, p65('utility net reserve'))])
rel('tax-supported and utility: tax-supported expenditures', 'Total tax-supported expenditures', p65('^Total tax-supported'), [(1, p65('^Total City')), (-1, p65('total utility expenditure'))])
# property tax (p. 55-57)
p55 = lambda pat: V(55, pat)
rel('property tax: base + growth + increase = total', 'Total property tax revenue', p55('^Total property tax revenue$'), [(1, p55('base')), (1, p55('city growth')), (1, p55('increase on existing'))])
rel('property tax: total + bylaw adjustments', 'Total property tax revenue with bylaw adjustments', p55('with bylaw'), [(1, p55('^Total property tax revenue$')), (1, p55('^Bylaw'))])
for c in range(1, 5): same("property tax: each year's base is the year before's total", 'p. 55', 'Property tax: base', YRS5[c], p55('base')['vals'][c], p55('^Total property tax revenue$')['vals'][c - 1], [p55('base')['id']])
p56 = lambda pat, nth=0: V(56, pat, nth)
rel('property tax: residential + non-residential = total', 'Total property tax revenue', p56('^Total property tax revenue'), [(1, p56('^Residential', 0)), (1, p56('^Non-residential', 0))])
eq('the same figure on two pages', 'Total property tax revenue (p. 56 and p. 55)', p56('^Total property tax revenue'), p55('^Total property tax revenue$'))
for c in range(5):
    b, g, i = p55('base')['vals'][c], p55('city growth')['vals'][c], p55('increase on existing')['vals'][c]
    ratio('property tax: stated increase on existing properties', 'Total property tax increase', 'p. 55 and p. 56', YRS5[c], p56('^Total property tax increase')['vals'][0] if False else V(56, '^Total property tax increase')['vals'][c], 1, i, 0.5, b + g, 1.0, 100)
p57 = [r for r in ROWS if r['page'] == 57 and r['cells'][0].startswith('$')]
p57p = [r for r in ROWS if r['page'] == 57 and '% change' in r['label']]
for r, pr in zip(p57, p57p):
    for c in range(1, 5): ratio('typical property: per cent change matches the dollar amounts', r['label'], 'p. 57', YRS5[c], pr['vals'][c], 1, r['vals'][c] - r['vals'][c - 1], 1.0, r['vals'][c - 1], 0.5, 100, [r['id'], pr['id']])
# utilities (p. 60, 61)
p60 = lambda pat: V(60, pat)
rel('water bill: dollar change is the difference between years', 'Dollar change from previous year', p60('^Dollar change'), [(1, p60('^Monthly charges'))], cols=0)
for c in range(1, 5):
    add('water bill: dollar change is the difference between years', 'p. 60', 'Dollar change from previous year', YRS5[c], p60('^Dollar change')['vals'][c], [p60('^Monthly charges')['vals'][c], -p60('^Monthly charges')['vals'][c - 1]], 1, [p60('^Dollar change')['id']], scale=100)
    ratio('water bill: per cent change matches the dollar amounts', 'Per cent change from previous year', 'p. 60', YRS5[c], p60('^Per cent change')['vals'][c], 1, p60('^Dollar change')['vals'][c], 0.005, p60('^Monthly charges')['vals'][c - 1], 0.005, 100)
rel('utility revenue: water + wastewater + stormwater = total', 'Total utility revenue', p60('^Total utility'), [(1, V(60, '^Water$', 1)), (1, V(60, '^Wastewater$', 1)), (1, V(60, '^Stormwater$', 1))])
eq('the same figure on two pages', 'Utility revenue (p. 60) and total utility expenditure (p. 65)', p60('^Total utility'), p65('total utility expenditure'))
c61 = [r for r in ROWS if r['page'] == 61]
add_ = lambda t, parts, what: [add('cart charges add up', 'p. 61', what, t['cols'][c], t['vals'][c], [p['vals'][c] for p in parts], 1, [t['id']], scale=100) for c in range(len(t['vals'])) if all(len(p['vals']) > c for p in parts)]
add_(c61[3], c61[0:3], 'Total monthly cart charges')
for i in range(3):
    for c in range(1, 5): add('cart charges: the increase is the difference between years', 'p. 61', c61[i]['label'], YRS5[c], c61[4 + i]['vals'][c], [c61[i]['vals'][c], -c61[i]['vals'][c - 1]], 1, [c61[i]['id']], scale=100)
# reserves (p. 66, 67)
p66 = lambda pat: V(66, pat)
for nm in ('operating', 'capital', 'sustainment'):
    rel('reserves: commitments + remaining balance = total', f'Total {nm} reserves', p66(f'^Total {nm}'), [(1, p66(f'{nm.capitalize()} reserves commitments')), (1, p66(f'^Remaining {nm}'))])
rel('reserves: the three kinds add up to the total', 'Total reserve balances', p66('^Total reserve balances'), [(1, p66('^Total operating')), (1, p66('^Total capital')), (1, p66('^Total sustainment'))])
r67 = [r for r in ROWS if r['page'] == 67]; ix = {r['label']: i for i, r in enumerate(r67)}
a, b, c_, d = ix['Total operating reserves'], ix['Total capital reserves'], ix['Total sustainment reserves'], ix['Total reserves']
rel('detailed reserves add up', 'Total operating reserves', r67[a], [(1, r) for r in r67[:a]])
rel('detailed reserves add up', 'Total capital reserves', r67[b], [(1, r) for r in r67[a + 1:b]])
rel('detailed reserves add up', 'Total sustainment reserves', r67[c_], [(1, r) for r in r67[b + 1:c_]])
rel('detailed reserves add up', 'Total reserves', r67[d], [(1, r67[a]), (1, r67[b]), (1, r67[c_])])
for nm in ('operating', 'capital', 'sustainment'): eq('the same figure on two pages', f'Total {nm} reserves (p. 66 and p. 67)', p66(f'^Total {nm}'), r67[ix[f'Total {nm} reserves']], cols=2)
# capital (p. 69, 70)
p69 = lambda pat: V(69, pat)
rel('capital funding sources add up (p. 69)', 'Total capital budget', p69('^Total capital'), [(1, p69('^Developer')), (1, p69('^Grants')), (1, p69('^Reserves')), (1, p69('^Tax-supported')), (1, p69('^Self-supported'))])
for a_, b_ in (('^Developer', '^Developer'), ('^Grants', '^Grants'), ('^Reserves', '^Reserves'), ('^Tax-supported', '^Tax-supported'), ('^Self-supported', '^Self-supported'), ('^Total capital', '^Grand total')):
    eq('the same figure on two pages', f"{p69(a_)['label']} (capital funding, p. 69 and p. 5)", p69(a_), p5(b_), cols=5, offb=1)
r70 = [r for r in ROWS if r['page'] == 70]
rel('ten largest capital projects + others = total budget', 'Total budget', r70[11], [(1, r) for r in r70[:11]])
eq('the same figure on two pages', 'Capital total (p. 70 and p. 5)', r70[11], p5('^Grand total'), cols=5, offb=1)
rel('utility capital by line of service adds up', 'Total budget', r70[15], [(1, r) for r in r70[12:15]])
rel('wastewater line of service = treatment plant + collection network', 'Wastewater collection and treatment', r70[13], [(1, r70[1]), (1, r70[5])], cols=4)
eq('the same figure on two pages', 'Stormwater line of service and drainage project', r70[12], r70[6], cols=4)
# departments against the corporate totals
captot = {}
for (dept, unit), rows_ in list(OVCAP.items()) + [(k, v) for k, v in CAP.items() if k[0] in ('Calgary Police Service', 'Civic Partners', 'Council', 'Corporate Programs')]:
    if dept is None: continue
    t = [r for r in rows_ if r['label'].lower().startswith('total')]
    if t and dept not in captot: captot[dept] = t[-1]
rel('department capital totals add up to the capital budget', 'Capital budget, all departments', p69('^Total capital'), [(1, r) for r in captot.values()], where_='p. 69 and the department pages')
nets = [netrow(OPS.get((d, None)) or OPS[(d, d)]) for d in DN]
for c in range(5): add('department net budgets add up to zero', 'the nine department pages', 'Net operating budget', YRS5[c], 0, [r['vals'][c] for r in nets], 10, [r['id'] for r in nets])
# staff
p52 = lambda pat: V(52, pat)
ftetot = {}
for (dept, unit), rows_ in FTE.items():
    if dept is None: continue
    t = [r for r in rows_ if r['label'].lower().startswith('total')]
    if t: ftetot[dept] = t[-1]
rel('department staff totals add up to the City total', 'Full-time equivalents', p52('^Full-time equivalents'), [(1, r) for r in ftetot.values()], where_='p. 52 and the department pages')
POP = V(51, '^Population')['vals']
for c in range(5):
    ratio('staff per 1,000 residents matches staff and population', 'FTEs per 1,000 Calgarians', 'p. 51 and p. 52', YRS5[c], p52('^FTEs per')['vals'][c], 2, p52('^Full-time')['vals'][c], 0.5, POP[c] * 1000, 0.5)
    ratio('property tax share of operating revenue', 'Property tax as a per cent of operating revenue', 'p. 5 and p. 52', YRS5[c], p52('^Property tax as')['vals'][c], 0, p5('^Property tax')['vals'][c], 0.5, p5('^Total revenue')['vals'][c], 0.5, 100)
    ratio('debt per person matches debt and population', 'Net outstanding debt per capita', 'p. 51 and p. 52', YRS5[c], p52('^Net outstanding')['vals'][c], 0, p52('^Total outstanding')['vals'][c] * 1000, 500, POP[c] * 1000, 0.5)
    if c: ratio('population: per cent change', 'Per cent change', 'p. 51', YRS5[c], V(51, '^Per cent change')['vals'][c], 1, POP[c] - POP[c - 1], 0.001, POP[c - 1], 0.0005, 100)
    add('combined growth = population growth + inflation (CPI)', 'p. 51', 'Combined population growth & CPI inflation', YRS5[c], V(51, 'CPI inflation')['vals'][c], [V(51, '^Per cent change')['vals'][c], V(51, '^Consumer')['vals'][c]], 3, [], scale=10)
    add('combined growth = population growth + inflation (MPI)', 'p. 51', 'Combined population growth and MPI inflation', YRS5[c], V(51, 'and MPI')['vals'][c], [V(51, '^Per cent change')['vals'][c], V(51, '^Municipal')['vals'][c]], 3, [], scale=10)
for (dept, unit), rows_ in RATE.items():
    f = FTE.get((dept, unit), [])
    for rr in rows_:
        m = [x for x in f if norm(x['label']) == norm(rr['label'])]
        if not m: UNMATCHED.append(('fte rate', dept, rr['label'], rr['page'])); continue
        for c in range(5):
            ratio('staff per 1,000 residents matches staff and population', f"{dept or 'Water Utility (Appendix A)'}: {rr['label']}", f"p. {rr['page']}", YRS5[c], rr['vals'][c], 2, m[0]['vals'][c], 0.5, POP[c] * 1000, 0.5, 1, [rr['id'], m[0]['id']])
if __name__ == '__main__':
    print('---- batch 2')
    for x in CHECKS:
        if x['status'] == 'off': print('OFF', x['kind'][:60], '|', x['where'], '|', x['what'][:50], x['col'], 'printed', x['printed'], 'computed', x['computed'], 'k', x['k'])
    for x in RATIOS:
        if x['status'] == 'off': print('RATIO OFF', x['kind'][:50], '|', x['where'], '|', x['what'][:60], x['col'], 'printed', x['printed'], 'range', x['lo'], x['hi'])
    print(len(CHECKS), 'relations;', collections.Counter(x['status'] for x in CHECKS), len(RATIOS), 'ratios', collections.Counter(x['status'] for x in RATIOS))
    print([u for u in UNMATCHED if u[0] == 'fte rate'])

# ---------------------------------------------------------------- budget requests (p. 27-43) and Appendix B
REQ = json.load(open(os.path.join(HERE, 'requests.json'), encoding='utf-8'))
RI = [i for i in REQ['items'] if not i['future']]; RF = [i for i in REQ['items'] if i['future']]
amt = lambda i, k: num_(i.get(k)) if i.get(k) else 0.0
def num_(c):
    if re.match(r'^[-–—]{1,2}$', c): return 0.0
    v = float(re.sub(r'[^\d.]', '', c)); return -v if c.startswith('(') or c.startswith('-') else v
REQSUM = []
for t in REQ['totals']:
    if t['page'] >= 251:
        its = [i for i in RF if i['kind'] == t['kind']]
    else:
        its = [i for i in RI if i['area'] == t['area'] and i['kind'] == t['kind']]
    keys = ['capital'] if t['kind'] == 'capital' else (['onetime'] if len(t['vals']) == 1 else ['ongoing', 'onetime'])
    for k, v in zip(keys, t['vals']):
        s = sum(amt(i, k) for i in its)
        add('budget requests add up to the printed total', f"p. {t['page']}", f"{t['area'] or 'Appendix B'}: total {k} ({t['kind']})", '2027-2030', v, [amt(i, k) for i in its], len(its) + 1, [], scale=10)
        REQSUM.append((t['area'], t['kind'], k, v, round(s, 2), len(its)))
if __name__ == '__main__':
    print('---- requests')
    for r in REQSUM: print(r)
    cap = sum(v for a, kd, k, v, s, n in REQSUM if kd == 'capital' and a)
    print('capital requests, six areas:', round(cap, 1), '| ongoing', round(sum(v for a, kd, k, v, s, n in REQSUM if k == 'ongoing' and a), 1), '| one-time', round(sum(v for a, kd, k, v, s, n in REQSUM if k == 'onetime' and a), 1))
    for x in CHECKS:
        if x['kind'].startswith('budget requests') and x['status'] != 'exact': print(x['status'], x['what'], x['printed'], x['computed'], x['k'])

# ---------------------------------------------------------------- notes under the tables
NT = json.load(open(os.path.join(HERE, 'notes.json'), encoding='utf-8'))
for l in NT['lists']:
    if l['kind'] in ('ongoing', 'onetime') and l['parts'] and l['lists']:
        add('a note total equals the parts it lists', f"p. {l['page']}", f"{l['unit'] or l['dept']}: {l['kind']} operating", 'note', l['total'], [p['amount'] for p in l['parts']], len(l['parts']) + 1, [], scale=10)
LINK = []   # department note line "for <unit>"  against the unit's own note
for l in NT['lists']:
    if l['unit'] is None and l['kind'] in ('ongoing', 'onetime'):
        for p in l['parts']:
            m = re.search(r'million (?:for|increase for|decrease for) (.+?)$', p['text'])
            if not m: continue
            nm = norm(m.group(1))
            own = [x for x in NT['lists'] if x['unit'] and norm(x['unit']) == nm and x['kind'] == l['kind'] and x['dept'] == l['dept']]
            if own:
                cf = sum(c['amount'] for c in NT['carry'] if c['unit'] == own[0]['unit']) if l['kind'] == 'onetime' else 0
                tot_ = round(sum(x['total'] for x in own) + cf, 1)
                add("a department's note and the business unit's own note give the same amount", f"p. {l['page']} and p. {own[0]['page']}", f"{own[0]['unit']}: {l['kind']} operating" + (' (with carryforward)' if cf else ''), 'note', p['amount'], [x['total'] for x in own] + ([cf] if cf else []), 1 if not cf else 3, [], scale=10)
            else: LINK.append((l['dept'], l['kind'], m.group(1), p['amount'], l['page']))
# capital requests against the capital notes, by the business case each note names
def nk(s_): return re.sub(r'[^a-z0-9]', '', s_.lower().replace('&', 'and').replace('program', '').replace('programme', ''))
CAPMATCH = dict(matched=[], differ=[], req_only=[], note_only=[])
bycase = collections.OrderedDict()
GROUPS = []           # one note naming several business cases: compare with the sum of those requests
for c in NT['cases']:
    if len(c.get('cases', [])) > 1: GROUPS.append(c)
    else: bycase.setdefault(nk(c['case']), []).append(c)
caprq = [x for x in RI if x['kind'] == 'capital']
grouped = set()
for g in GROUPS:
    keys = [nk(n) for n in g['cases']]
    mem = [i for i in caprq if any(nk(i['name']) == k or (len(k) > 20 and (nk(i['name']).startswith(k[:28]) or k.startswith(nk(i['name'])[:28]))) for k in keys)]
    if mem:
        tot = sum(amt(i, 'capital') for i in mem)
        add('a capital note naming several business cases equals the sum of those requests', f"p. {g['page']}", f"{g['unit'] or g['dept'] or 'Appendix A'}: {len(mem)} requests", 'note', g['amount'], [amt(i, 'capital') for i in mem], len(mem) + 1, [], scale=10)
        if g['unit'] or g['dept']: grouped |= set(i['item'] for i in mem)
        g['members'] = [i['item'] for i in mem]
usedcase = set()
for i in [x for x in caprq if x['item'] not in grouped]:
    a = amt(i, 'capital'); key = nk(i['name'])
    cs = bycase.get(key)
    if cs and len(set(c['unit'] for c in cs)) > 1 and any(c['unit'] == i['bu'] for c in cs) and sum(1 for x in caprq if nk(x['name']) == key) > 1: cs = [c for c in cs if c['unit'] == i['bu']]
    if cs is None:
        alt = [k for k in bycase if k and (k.startswith(key[:28]) or key.startswith(k[:28])) and k not in usedcase]
        alt = [k for k in alt if abs(sum(c['amount'] for c in bycase[k]) - a) < 0.16] or (alt if len(alt) == 1 else [])
        if alt: key = alt[0]; cs = bycase[key]
    if cs is None: CAPMATCH['req_only'].append((i['item'], i['bu'], a, i['name'], i['page'])); continue
    usedcase.add(key); tot = round(sum(c['amount'] for c in cs), 1)
    rec = (i['item'], i['bu'], a, tot, len(cs), sorted(set(c['page'] for c in cs)), i['name'], sorted(set(c['unit'] or c['dept'] or 'Appendix A' for c in cs)))
    k_ = len(cs) + 1
    add('a capital request equals the increases the capital notes give for its business case', f"p. {i['page']} and p. {', '.join(str(p) for p in rec[5])}", f"{i['item']}: {i['name'][:70]}", 'request', a, [c['amount'] for c in cs], k_, [], scale=10)
    (CAPMATCH['matched'] if abs(a - tot) * 20 < k_ else CAPMATCH['differ']).append(rec)
for k, cs in bycase.items():
    if k not in usedcase:
        for c in cs: CAPMATCH['note_only'].append((c['unit'], c['amount'], c['case'], c['page']))
if __name__ == '__main__':
    print('---- notes')
    for x in CHECKS:
        if x['kind'].startswith('a note total') and x['status'] == 'off': print('OFF', x['where'], x['what'], x['printed'], x['computed'], x['k'])
        if x['kind'].startswith("a department's note") and x['status'] == 'off': print('OFF', x['where'], x['what'], x['printed'], x['computed'])
    print(collections.Counter((x['kind'][:40], x['status']) for x in CHECKS if x['kind'].startswith('a note total') or x['kind'].startswith("a department's note")))
    print('dept lines with no unit note:', LINK)
    print('capital: matched', len(CAPMATCH['matched']), 'differ', len(CAPMATCH['differ']), 'request only', len(CAPMATCH['req_only']), 'note only', len(CAPMATCH['note_only']))
    print('grouped notes:', [(g['page'], g['amount'], g.get('members')) for g in GROUPS])
    for r in CAPMATCH['differ']: print('DIFF', r)
    for r in CAPMATCH['req_only']: print('REQ', r)
    for r in CAPMATCH['note_only']: print('NOTE', r)

# ---------------------------------------------------------------- operating requests against the unit notes; a few more cross-checks
OPMATCH = dict(matched=[], req_only=[])
for kind_, key_ in (('ongoing', 'ongoing'), ('onetime', 'onetime')):
    for i in [x for x in RI if x['kind'] == 'operating' and x.get(key_) and amt(x, key_) != 0]:
        a = amt(i, key_)
        pool = [p for l in NT['lists'] if l['kind'] == kind_ and (l['unit'] == i['bu'] or (l['unit'] is None and i['bu'] and i['bu'].startswith('GM')) or (i['bu'] in ("Mayor's Office", 'Office of the Councillors', 'Audit Committee') and l['dept'] == 'Council')) for p in l['parts']]
        single = [l for l in NT['lists'] if l['kind'] == kind_ and l['unit'] == i['bu'] and not l['parts']]
        hit = [p for p in pool if abs(abs(p['amount']) - a) < 0.051] or [l for l in single if abs(l['total'] - a) < 0.051]
        (OPMATCH['matched'] if hit else OPMATCH['req_only']).append((i['item'], i['bu'], kind_, a, i['name'][:60], i['page']))
for c in range(2, 5):
    same('typical non-residential tax change (p. 57) equals the non-residential increase (p. 56)', 'p. 56 and p. 57', 'Non-residential increase', YRS5[c], V(56, '^Non-residential', 1)['vals'][c], p57p[3]['vals'][c], [])
    same('median home tax change (p. 57) equals the residential increase (p. 56)', 'p. 56 and p. 57', 'Residential increase', YRS5[c], V(56, '^Residential', 1)['vals'][c], p57p[0]['vals'][c], [])
RATESUM = []
for (dept, unit), rows_ in RATE.items():
    t = [r for r in rows_ if r['label'].lower().startswith('total')]; body = [r for r in rows_ if not r['label'].lower().startswith('total')]
    if t and len(body) > 1:
        for c in range(5): RATESUM.append((dept or 'Appendix A', YRS5[c], t[-1]['vals'][c], round(sum(b['vals'][c] for b in body), 2)))
if __name__ == '__main__':
    print('---- operating requests: matched', len(OPMATCH['matched']), 'unmatched', len(OPMATCH['req_only']))
    for r in OPMATCH['req_only']: print('  ', r)
    print('rate totals equal to the sum of the rounded rows:', sum(1 for r in RATESUM if abs(r[2] - r[3]) < 0.001), 'of', len(RATESUM))
    for x in CHECKS:
        if 'p. 57' in x['kind'] and x['status'] == 'off': print('OFF', x['kind'][:50], x['col'], x['printed'], x['computed'])
