"""Parse the numbered budget requests (pages 27-43) and Appendix B (pages 251-253)
from word positions (pdftotext -bbox: req.html, reqB.html). One entry per
request: item number, page, priority area, operating or capital, business
unit, amounts as printed, direction. Also the printed totals."""
import re, json, os, sys, html
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from extract import UNITS, num, CELL
DIRS = ('Explicit', 'Implicit', 'Risk-based', 'Commission', 'Provincial')
BUS = sorted(set(n for _, n in UNITS if n) | {'GM - Operational Services', 'GM - Community Services', 'GM - Infrastructure Services', 'GM - Planning & Development Services',
      'GM - Corporate Planning & Financial Services', 'GM - Law, Legislative Services & Security', 'GM - People, Innovation & Collaboration Services',
      'Chief Operating Office - Water Services', "Mayor's Office", 'Office of the Councillors', 'Audit Committee', 'Corporate Programs', 'Civic Partners', 'Calgary Police Service',
      'Calgary Fire Department'})
nz = lambda s: re.sub(r'[^a-z0-9]', '', s.lower().replace('&', 'and'))
BUN = {nz(b): b for b in BUS}; BUN[nz('Calgary Fire Department')] = 'Calgary Fire'
AREAS = ['Reliable and sustainable infrastructure', 'Safe City', 'Functional transportation network', 'Community livability and well-being', 'Balanced growth and evolving neighbourhoods', 'Trusted and collaborative government']
def pages(fn, first):
    out = []
    for i, pg in enumerate(open(os.path.join(HERE, fn), encoding='utf-8').read().split('<page ')[1:]):
        ws = [(float(a), float(b), float(c), float(d), html.unescape(t)) for a, b, c, d, t in re.findall(r'<word xMin="([\d.]+)" yMin="([\d.]+)" xMax="([\d.]+)" yMax="([\d.]+)">(.*?)</word>', pg)]
        out.append((first + i, ws))
    return out
def lines_of(ws):
    ls = []
    for w in sorted(ws, key=lambda w: ((w[1] + w[3]) / 2, w[0])):
        yc = (w[1] + w[3]) / 2
        if ls and abs(ls[-1]['y'] - yc) < 3: ls[-1]['w'].append(w)
        else: ls.append(dict(y=yc, w=[w]))
    for l in ls: l['w'].sort(key=lambda w: w[0]); l['t'] = ' '.join(w[4] for w in l['w']); l['y0'] = min(w[1] for w in l['w']); l['y1'] = max(w[3] for w in l['w'])
    return ls
ITEMS, TOTALS = [], []
LAST = {}
for pno, ws in pages('req.html', 27) + pages('reqB.html', 251):
    ls = lines_of(ws); future = pno >= 251
    # table segments: a header line sets the columns, a title line sets area and kind
    tables = []; area = kind = None; cols = None
    for l in ls:
        t = l['t']
        if 'Business unit' in t or (future and ('considered' in t or ('Ongoing' in t and 'One-time' in t))):
            cols = dict(y=l['y'])
            for w in l['w']:
                if w[4] == 'Business': cols['bu'] = w[0]
                if w[4] in ('Ongoing', 'One-time', 'Capital', 'Direction', 'considered') and (w[0] > cols.get('bu', 200)): cols[w[4]] = (w[0] + w[2]) / 2
            near = [w for l2 in ls if abs(l2['y'] - l['y']) < 16 for w in l2['w']]
            for w in near:
                if w[4] in ('Ongoing', 'One-time', 'considered') and w[0] > 300 and w[4] not in cols: cols[w[4]] = (w[0] + w[2]) / 2
            if future:
                if 'One-time' in cols and 'Ongoing' in cols: kind = 'operating'
                else: kind = 'capital'; cols['Capital'] = cols.get('considered', 520)
                tables.append(dict(top=l['y1'], area=LAST.get('area'), kind=kind, cols=cols, items=[], cont=True))
            continue
        m = re.search(r'(.+?) — 2027–20\d\d\+? (one-time operating|operating|capital) budget requests', t)
        if m: area, kind = m.group(1).strip(), ('operating' if 'operating' in m.group(2) else 'capital'); tables.append(dict(top=l['y1'], area=area, kind=kind, cols=cols, items=[])); continue
        if future and t.strip() in AREAS: area = t.strip(); LAST['area'] = area; tables.append(dict(top=l['y1'], area=area, kind=kind, cols=cols, items=[])); continue
        if re.match(r'^Total\b', t) and (future or 'priority' in t):
            nums = [w for w in l['w'] if CELL.match(w[4])] or [w for l2 in ls if 0 < l2['y'] - l['y'] < 16 or 0 < l['y'] - l2['y'] < 8 for w in l2['w'] if CELL.match(w[4]) and w[0] > 300]
            TOTALS.append(dict(page=pno, area=None if future else area, kind=kind, label=t[:40], cells=[w[4] for w in nums], vals=[num(w[4]) for w in nums])); 
            if tables: tables[-1]['bottom'] = l['y0']
            continue
        if not tables or cols is None: continue
        first = l['w'][0]
        if re.match(r'^\d{1,3}$', first[4]) and first[0] < 80 and l['y'] > tables[-1]['top']:
            tables[-1]['items'].append(dict(item=int(first[4]), y=(first[1] + first[3]) / 2))
    body = [w for w in ws if 60 < (w[1] + w[3]) / 2 < 745]
    for tb in tables:
        its = tb['items']; c = tb['cols']
        if not its: continue
        nxt_top = min([t2['top'] for t2 in tables if t2['top'] > tb['top']] + [tb.get('bottom', 760), 760])
        amt_x = min(v for k, v in c.items() if k in ('Ongoing', 'One-time', 'Capital')) - 40
        # the amounts and the direction sit at the vertical centre of each row; pair them with the item numbers in order
        region = [w for w in body if tb['top'] < (w[1] + w[3]) / 2 < nxt_top]
        cy = sorted((w[1] + w[3]) / 2 for w in region if w[4] in DIRS) if not future else []
        if len(cy) != len(its):
            ys = sorted((w[1] + w[3]) / 2 for w in region if w[0] >= amt_x and CELL.match(w[4]))
            cy = []
            for y in ys:
                if not cy or y - cy[-1] > 4: cy.append(y)
        if len(cy) == len(its):
            for it, y in zip(its, cy): it['y'] = y
        else: print('UNPAIRED', pno, tb['area'], tb['kind'], len(cy), len(its))
        # row bands: rows are stacked, each centre is the middle of its row
        tops = [tb['top']]
        for k, it in enumerate(its):
            h = 2 * (it['y'] - tops[-1])
            nxt = its[k + 1]['y'] if k + 1 < len(its) else None
            if h < 8 or (nxt and tops[-1] + h > nxt - 3): h = (nxt - it['y']) if nxt else 14; tops[-1] = it['y'] - h / 2
            tops.append(tops[-1] + h)
        for k, it in enumerate(its):
            lo, hi = tops[k] - 1, tops[k + 1] + 1
            inrow = sorted([w for w in body if lo <= (w[1] + w[3]) / 2 <= hi and tb['top'] < (w[1] + w[3]) / 2 < nxt_top], key=lambda w: (round((w[1] + w[3]) / 2 / 3), w[0]))
            bu_x = c.get('bu', amt_x)
            name = ' '.join(w[4] for w in inrow if 80 <= w[0] < bu_x - 3)
            bu = ' '.join(w[4] for w in inrow if bu_x - 3 <= w[0] < amt_x and not (CELL.match(w[4]) and w[0] > amt_x - 25))
            amts = [w for w in inrow if w[0] >= amt_x and CELL.match(w[4])]
            d = next((w[4] for w in inrow if w[4] in DIRS), '')
            e = dict(item=it['item'], page=pno, area=tb['area'], kind=tb['kind'], name=name, bu=BUN.get(nz(bu)), bu_raw=bu, direction=d, future=future)
            if tb['kind'] == 'operating':
                for w in amts:
                    xc = (w[0] + w[2]) / 2
                    which = min([k2 for k2 in ('Ongoing', 'One-time') if k2 in c], key=lambda k2: abs(c[k2] - xc))
                    e['ongoing' if which == 'Ongoing' else 'onetime'] = w[4]
            else:
                e['capital'] = amts[-1][4] if amts else None
            ITEMS.append(e)
# business units: read the column's words in order and cut them into known names, one per request
BUN[nz('Chief Operating Officer')] = 'Chief Operating Officer'
from itertools import groupby
for (pg, ar, kd), grp in groupby([i for i in ITEMS if not i['future']], key=lambda i: (i['page'], i['area'], i['kind'])):
    grp = list(grp); W = ' '.join(i['bu_raw'] for i in grp).split(); out = []; p = 0
    for i in grp:
        hit = next((n for n in range(min(9, len(W) - p), 0, -1) if nz(' '.join(W[p:p + n])) in BUN), None)
        if hit is None: out = None; break
        out.append(BUN[nz(' '.join(W[p:p + hit]))]); p += hit
    if out and p == len(W):
        for i, b_ in zip(grp, out): i['bu'] = b_
json.dump(dict(items=ITEMS, totals=TOTALS), open(os.path.join(HERE, 'requests.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
if __name__ == '__main__':
    cur = [i for i in ITEMS if not i['future']]
    print(len(cur), 'requests;', len([i for i in ITEMS if i['future']]), 'future-consideration lines')
    nums = [i['item'] for i in cur]
    print('item numbers', min(nums), '-', max(nums), 'missing', [n for n in range(1, max(nums) + 1) if n not in nums], 'dupes', [n for n in set(nums) if nums.count(n) > 1])
    print('no business unit:', [(i['item'], i['page'], i.get('bu_raw')) for i in cur if not i['bu']][:40])
    print('no amount:', [(i['item'], i['page']) for i in ITEMS if not (i.get('capital') or i.get('ongoing') or i.get('onetime'))])
    for t in TOTALS: print(t['page'], t['area'], t['kind'], t['cells'])
