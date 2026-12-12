"""The Planning & Development fee schedules are printed once per year (2026 to
2030). Read each year's rows and compare the same fee from year to year."""
import re, json, os, sys, collections
HERE = os.path.dirname(os.path.abspath(__file__))
PAGES = open(os.path.join(HERE, 'budget-text.txt'), encoding='utf-8').read().split('\f')
SCHED = {'Planning Applications': [(291, 293), (294, 297), (298, 301), (302, 305), (306, 309)],
         'Subdivision': [(310, 311), (312, 313), (314, 315), (316, 317), (318, 319)],
         'Business Licence': [(320, 323), (324, 327), (328, 331), (332, 335), (336, 339)],
         'Building & Trade Permit': [(340, 342), (343, 345), (346, 348), (349, 351), (352, 354)],
         'Planning Documents & Records': [(355, 355), (356, 356), (357, 357), (358, 358), (359, 359)]}
CLAIM = {'Business Licence': [3.5, 3.5, 3.5, 3.5]}
DEFAULT = [15.0, 10.0, 3.5, 3.5]
AMT = re.compile(r'^\$[\d,]+(?:\.\d+)?\*{0,2}$|^--$|^n/a$|^[\d,]+\.\d\d$')
def val(c):
    m = re.match(r'^\$?([\d,]+(?:\.\d+)?)', c); return float(m.group(1).replace(',', '')) if m else None
def rows(a, b):
    out = []
    for p in range(a, b + 1):
        prev = ''
        for line in PAGES[p - 1].split('\n'):
            s = line.strip()
            if not s or 'ISC: CONFIDENTIAL' in s or s.startswith('C2026-0802') or s == 'Attachment 2': continue
            ch = [c for c in re.split(r'\s{2,}', s) if c]; cells = []
            while ch and all(AMT.match(x) for x in ch[-1].split(' ')): cells = ch.pop().split(' ') + cells
            if len(cells) >= 2 and any(val(c) is not None for c in cells):
                label = ' '.join(ch) or prev
                out.append(dict(page=p, label=re.sub(r'[¹²³⁴⁵⁶⁷⁸⁹⁰\d]+$', '', label).strip(), cells=cells))
            elif not cells: prev = s
    return out
nz = lambda s: re.sub(r'[^a-z]', '', s.lower())
RES = {}
for name, spans in SCHED.items():
    yrs = [rows(a, b) for a, b in spans]
    claim = CLAIM.get(name, DEFAULT); res = []
    for y in range(1, 5):
        old, new = yrs[y - 1], yrs[y]
        idx = collections.defaultdict(list)
        for r in old: idx[(nz(r['label']), len(r['cells']))].append(r)
        seen = collections.Counter(); st = collections.Counter(); odd = []
        for r in new:
            k = (nz(r['label']), len(r['cells'])); cand = idx.get(k, [])
            if seen[k] >= len(cand): st['no match in the year before'] += 1; continue
            o = cand[seen[k]]; seen[k] += 1
            for co, cn in zip(o['cells'], r['cells']):
                vo, vn = val(co), val(cn)
                if vo is None or vn is None: continue
                if vo == 0: continue
                pc = (vn - vo) / vo * 100
                tol = max(0.75 / vo * 100, 0.06)      # amounts are rounded, mostly to the dollar
                if abs(pc - claim[y - 1]) <= tol: st['at the stated rate'] += 1
                elif abs(pc) < 1e-9: st['unchanged'] += 1
                else: st['other'] += 1; odd.append((r['page'], r['label'][:50], co, cn, round(pc, 1)))
        res.append(dict(year=2026 + y, claim=claim[y - 1], rows_new=len(new), rows_old=len(old), counts=dict(st), odd=odd))
    RES[name] = res
json.dump(RES, open(os.path.join(HERE, 'yearly_fees.json'), 'w'), indent=0)
if __name__ == '__main__':
    for name, res in RES.items():
        print(name)
        for r in res:
            print('  ', r['year'], 'stated +%s%%' % r['claim'], '| rows', r['rows_old'], '->', r['rows_new'], '|', r['counts'])
            c = collections.Counter(o[4] for o in r['odd'])
            if r['odd']: print('      other changes:', c.most_common(8), '| e.g.', r['odd'][:3])
