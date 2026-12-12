"""Parse the five-column user fee schedules (pages 257-280): one entry per fee
row with its current (2026) and proposed 2027-2030 amounts as printed."""
import re, json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
PAGES = open(os.path.join(HERE, 'budget-text.txt'), encoding='utf-8').read().split('\f')
MONEY = re.compile(r'^\$[\d,]+(?:\.\d+)?$|^Free$|^N/A$|^[-–—]{1,2}$|^\$[\d,.]+/\S+$|^[\d,]+\.\d\d$')
SECT = [(257, 'Calgary Fire'), (263, None)]
def val(c):
    m = re.match(r'^\$?([\d,]+(?:\.\d+)?)$', c)
    return float(m.group(1).replace(',', '')) if m else (0.0 if c == 'Free' else None)
FEES = []; unit = None; heads = {}
UNITHEAD = re.compile(r'^(Calgary Fire Department|Emergency Management & Community Safety|Partnerships|Recreation & Social Programs|Calgary Police Service|Assessment & Tax|Calgary Transit|Mobility|Parks & Open Spaces|Community Planning|Development, Business & Building Services|City Clerk.s Office)\s*(Current.*)?$')
for pno in range(257, 281):
    lines = PAGES[pno - 1].split('\n')
    for li, line in enumerate(lines):
        s = line.strip()
        m = UNITHEAD.match(s)
        if m and (len(s) < 60): unit = m.group(1); heads.setdefault(unit, pno)
        ch = [c for c in re.split(r'\s{2,}', s) if c]
        cells = []
        while ch and all(MONEY.match(x) for x in ch[-1].split(' ')): cells = ch.pop().split(' ') + cells
        if len(cells) == 5:
            label = ' | '.join(ch)
            if not label:   # the label is on the lines around the amounts
                up = lines[li - 1].strip() if li else ''; dn = lines[li + 1].strip() if li + 1 < len(lines) else ''
                label = re.sub(r'\s{2,}', ' | ', (up + ' ' + dn).strip())
            FEES.append(dict(page=pno, unit=unit, label=label, cells=cells, vals=[val(c) for c in cells]))
json.dump(dict(fees=FEES, heads=heads), open(os.path.join(HERE, 'fees.json'), 'w'), ensure_ascii=False, indent=0)
if __name__ == '__main__':
    import collections
    print(len(FEES), 'fee rows', collections.Counter(f['unit'] for f in FEES)); print(heads)
    num = [f for f in FEES if all(v is not None for v in f['vals'])]
    print(len(num), 'with five amounts')
    ch = [(f, y, (f['vals'][y] - f['vals'][y - 1]) / f['vals'][y - 1] * 100) for f in num for y in range(1, 5) if f['vals'][y - 1] > 0]
    inc = [c for c in ch if c[2] > 0.0001]; dec = [c for c in ch if c[2] < -0.0001]; flat = len(ch) - len(inc) - len(dec)
    print('year-over-year changes:', len(ch), 'increases', len(inc), 'of which <= 4%:', sum(1 for c in inc if c[2] <= 4.0000001), '| decreases', len(dec), '| unchanged', flat)
    print('decreases by year:', collections.Counter(2026 + c[1] for c in dec), collections.Counter(c[0]['unit'] for c in dec))
    for c in dec[:40]: print('  DEC', c[0]['page'], c[0]['unit'], c[0]['label'][:60], c[0]['cells'], 2026 + c[1], round(c[2], 1))
