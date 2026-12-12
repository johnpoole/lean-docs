"""Check every quote and figure in sources/calgary-budget-basis.txt against the
full report texts in sources/full/. Run: python3 standards/verify_basis.py"""
import os, re, sys
HERE = os.path.dirname(os.path.abspath(__file__)); U = os.path.join(HERE, 'sources', 'full')
T = {y: open(os.path.join(U, '%d-annual-financial-report.txt' % y), encoding='utf-8').read() for y in (2023, 2024, 2025)}
def flat(s): return re.sub(r'\s+', ' ', s.replace('‑', '-')).strip()
F = {y: flat(t) for y, t in T.items()}
bad = 0
def need(ok, what):
    global bad
    print(('ok   ' if ok else 'FAIL ') + what)
    bad += not ok
quotes = {2025: ["Budget data presented in these consolidated financial statements are based upon the 2025 operating and capital budgets as approved by Council.",
                 "Actual amounts have been used to approximate budget amounts for certain reconciling items that were not included in the Council budget.",
                 "The capital budget figures include unspent budget for ongoing projects from the preceding year.",
                 "In November 2024, Council approved adjustments to the 2023-2026 Service Plans and Budgets for 2025",
                 "The City only budgets for amortization charges for self-supported business activities.",
                 "mandated to act as a contingency fund for operational emergencies"],
          2024: ["Budget data presented in these consolidated financial statements are based upon the 2024 operating and capital budgets as approved by Council.",
                 "Actual amounts have been used to approximate budget amounts for certain reconciling items that were not included in the Council budget."],
          2023: ["Budget data presented in these consolidated financial statements are based upon the 2023 operating and capital budgets as approved by Council.",
                 "Actual amounts have been used to approximate budget amounts for certain reconciling items that were not included in the Council budget."]}
for y, qs in quotes.items():
    for q in qs: need(flat(q) in F[y], '%d quote: %s' % (y, q[:60]))
src = open(os.path.join(HERE, 'sources', 'calgary-budget-basis.txt'), encoding='utf-8').read()
def rows(head):
    out = {}
    for line in src.split(head, 1)[1].split('\n\n', 1)[0].strip().splitlines()[1:]:
        c = [x.strip() for x in line.split('|')]
        out[int(c[0])] = [int(x.replace(',', '')) for x in c[1:]]
    return out
rec = rows('Year | Council-approved operating revenues')
st = rows('Year | Expenses budget (statement)')
def fmt(v): return '{:,}'.format(abs(v))
def line_has(y, label, *vals):
    for l in T[y].splitlines():
        if l.strip().lower().startswith(label.lower()) and all(fmt(v) in l for v in vals): return True
    return False
for y, (orev, oexp, adj, frev, fexp) in rec.items():
    k = T[y].index('Budget as approved by Council')
    blk = T[y][k:k + 2500]
    op = [l for l in blk.splitlines() if l.startswith('Operating $')][0]
    need(fmt(orev) in op and fmt(oexp) in op, '%d council operating %s %s' % (y, orev, oexp))
    al = [l for l in blk.splitlines() if l.lower().startswith('operating budget adjustments and revisions')][0]
    need(al.count(fmt(adj)) == 2 and (('(' in al) == (adj < 0)), '%d adjustments %s' % (y, adj))
    if adj < 0: need(blk.index('Less') < blk.index(al), '%d adjustments listed under Less' % y)
    fl = [l for l in blk.splitlines() if l.lower().startswith('budget for financial statement purposes')][0]
    need(fmt(frev) in fl and fmt(fexp) in fl, '%d financial-statement budget %s %s' % (y, frev, fexp))
for y, (eb, ea, amb, cb, ca) in st.items():
    need(any(l.startswith('$ ' + fmt(eb) + ' $ ' + fmt(ea)) for l in T[y].splitlines()), '%d statement expenses %s %s' % (y, eb, ea))
    need(line_has(y, 'Amortization of tangible capital assets', amb), '%d amortization budget %s' % (y, amb))
    need(line_has(y, 'Acquisition of tangible capital assets', cb, ca), '%d capital acquisitions %s %s' % (y, cb, ca))
for y in T:
    nm = [m.start() for m in re.finditer(r'Expenses by Object', T[y], re.I)]
    need(len(nm) >= 2, '%d has an Expenses by object note' % y)
print('all match' if bad == 0 else '%d MISMATCH' % bad); sys.exit(1 if bad else 0)
