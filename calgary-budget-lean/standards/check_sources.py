"""Check the copied budget-versus-actual tables and print the figures the
Lean file uses. Run: python3 standards/check_sources.py (from the project)."""
import os, re, math, sys
HERE = os.path.dirname(os.path.abspath(__file__))
txt = open(os.path.join(HERE, 'sources', 'calgary-budget-vs-actual.txt'), encoding='utf-8').read()
def table(head):
    rows = {}
    blk = txt.split(head, 1)[1].split('\n\n', 1)[0].strip().splitlines()[1:]
    for line in blk:
        cells = [c.strip() for c in line.split('|')]
        rows[cells[0]] = [int(c.replace(',', '')) for c in cells[1:]]
    return rows
rev = table('Revenue line |'); exp = table('Expense line (excluding amortization) |')
ok = True
for name, t, tot in (('revenue', rev, 'Total revenues (before external transfers for infrastructure)'), ('expense', exp, 'Total (unlabelled in the reports)')):
    parts = [v for k, v in t.items() if k != tot]
    for i in range(6):
        s = sum(p[i] for p in parts)
        if s != t[tot][i]:
            ok = False; print(f'{name} column {i}: rows add to {s:,}, printed total {t[tot][i]:,}')
# printed variances, from the reports (actual minus budget), revenue then expense, 2023..2025
VAR = {'Total revenues (before external transfers for infrastructure)': [82642, 122841, 523152],
       'Investment income': [109497, 201963, 238874], 'Net taxes available for municipal purposes': [237072, 83283, 17382],
       'Sales of goods and services': [-34167, -36189, 36922], 'Total (unlabelled in the reports)': [37955, 74562, 103493]}
for k, v in VAR.items():
    r = rev.get(k) or exp.get(k)
    for i in range(3):
        d = r[2 * i + 1] - r[2 * i]
        if k.startswith('Total (') : d = r[2 * i] - r[2 * i + 1]   # expense variance printed as budget minus actual
        if d != v[i]: ok = False; print(k, 2023 + i, 'variance', d, 'printed', v[i])
print('tables consistent' if ok else 'TABLES DO NOT CHECK')
print('\nLine: smallest whole-per-cent tolerance that covers all three years (misses in each year)')
for k, r in list(rev.items()) + list(exp.items()):
    miss = [abs(r[2 * i + 1] - r[2 * i]) * 100 / r[2 * i] for i in range(3)]
    print(f'{k}: {math.ceil(max(miss))}%  ({", ".join(f"{m:.1f}" for m in miss)})')
sys.exit(0 if ok else 1)
