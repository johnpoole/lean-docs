"""Builds table.json, the catalogue of lettered policies, from the PDF.

Needs two extractions of the PDF (poppler):
    pdftotext -raw  calgary-plan.pdf calgary-plan-text.txt     (kept here)
    pdftotext -tsv  calgary-plan.pdf words.tsv                 (not kept: 2.4 MB)
Run:  python extract.py path/to/words.tsv

The plan is set in two columns with a DRAFT watermark, so plain text
extraction interleaves columns. This script uses word positions instead:
a policy is everything under its letter, in its own column, down to the next
letter. Text that runs on into the next column is joined on.
"""
import re, collections, json, sys, os
HERE = os.path.dirname(os.path.abspath(__file__))
TSV = sys.argv[1] if len(sys.argv) > 1 else os.path.join(HERE, 'words.tsv')
PAGE_OFFSET = 4          # printed page = PDF page - 4

# The plan's numbered sections that carry lettered policies, in order, with the
# letters each is expected to hold. Typed from the headings in the PDF.
SECTIONS = [
 ('2.1.1','Strategic growth objectives','a','p'), ('2.1.2','Housing','a','k'),
 ('2.1.3','Economic growth and participation','a','h'), ('2.2.1','Greater Downtown','a','z'),
 ('2.2.2','Neighbourhood – High Activity','a','k'), ('2.2.3','Neighbourhood – Moderate Activity','a','i'),
 ('2.2.4','Neighbourhood – Light Activity','a','f'), ('2.2.5','Industrial','g','t'),
 ('2.3.1','Public realm design','a','f'), ('2.3.2','Site design','a','j'),
 ('2.3.3','Architecture design','a','j'), ('2.3.4','Heritage','a','n'),
 ('2.3.5','Public art','a','f'), ('2.3.6','Natural and other hazards','a','e'),
 ('2.3.7','Flood hazard areas','a','l'), ('3.1.1','Ecological network','a','r'),
 ('3.1.2','Water','a','l'), ('3.1.3','Land','a','p'), ('3.1.4','Urban forest','a','g'),
 ('3.1.5','Natural areas','a','d'), ('3.2.1','General mobility','a','h'),
 ('3.2.2','Walking','a','e'), ('3.2.3','Wheeling','a','f'), ('3.2.4','Transit','a','h'),
 ('3.2.5','Streets','a','k'), ('3.2.6','Goods movement','a','g'), ('3.2.7','Parking','a','h'),
 ('4.1','Park system','a','n'), ('4.2','Public recreation system','a','h'),
 ('4.3','Municipal civic facilities','a','l'), ('4.4','Water and sanitary systems','a','e'),
 ('4.5','Stormwater system','a','i'), ('4.6','Waste system','a','f'), ('4.7','Energy system','a','c'),
 ('5.1.1','Planning in developing areas: area structure plans','a','o'),
 ('5.1.2','Planning in redeveloping areas: local area plans','a','d'),
 ('5.1.3','Outline plans','a','j'), ('5.1.4','Reserve lands','a','k'),
 ('5.1.5','Municipal Government Act requirements','a','h'), ('5.1.6','Sand and gravel resources','a','c'),
 ('5.2.1','City policies','a','c'), ('5.2.2','Incentives','a','e'), ('5.2.3','Indigenous peoples policies','a','a'),
 ('5.2.4','Provincial, federal, school board and utility policies','a','d'),
 ('5.2.5','Regional policies','a','e'), ('5.3.1','Amendments','a','d'), ('5.3.2','Monitoring and reporting','a','b'),
]

W = collections.defaultdict(list)
for line in open(TSV, encoding='utf-8').read().split('\n')[1:]:
    f = line.split('\t', 11)          # the text field can itself contain a tab ("i.<tab>Have")
    if len(f) < 12 or f[0] != '5': continue
    x, y, w, h = map(float, f[6:10])
    toks = [t for t in re.split(r'[\x00-\x20\u200b]+', f[11]) if t]
    for k, t in enumerate(toks):
        W[int(f[1])].append(dict(x=x if k == 0 else x + w - 12 + k, y=y, w=w if len(toks) == 1 else (8 if k == 0 else 10), h=h, t=t))

def lines_of(ws):
    ws = sorted(ws, key=lambda w: (w['y'], w['x']))
    out, cur = [], []
    for w in ws:
        if cur and abs(w['y'] - cur[0]['y']) > 3: out.append(sorted(cur, key=lambda w: w['x'])); cur = []
        cur.append(w)
    if cur: out.append(sorted(cur, key=lambda w: w['x']))
    return out
ROMAN = re.compile(r'^(i|ii|iii|iv|v|vi|vii|viii|ix|x|xi)\.$')
pols, joins = [], []
for pg in sorted(W):
    if pg < 9: continue
    ws = [w for w in W[pg] if 9.5 <= w['h'] <= 12.5 and 55 < w['y'] < 750]   # body text only: drops headings, watermark, folios
    marks = []
    for m in ws:
        if not re.fullmatch(r'[a-z]\.', m['t']): continue
        if any(abs(w['y'] - m['y']) < 3 and 0 < m['x'] - (w['x'] + w['w']) < 14 for w in ws): continue   # mid-line "e." etc.
        marks.append(m)
    if not marks: continue
    cols = []
    for x in sorted(set(round(m['x']) for m in marks)):
        if cols and x - cols[-1] < 16: continue          # sub-item "i." sits about 13pt right of the column
        cols.append(x)
    prev_last = None
    for ci, c in enumerate(cols):
        cm = sorted([m for m in marks if abs(m['x'] - c) < 4], key=lambda m: m['y'])
        nextc = cols[ci + 1] if ci + 1 < len(cols) else c + 235
        colwords = [w for w in ws if c - 2 <= w['x'] < min(c + 232, nextc - 4)]
        # text sitting directly above this column's first letter may be the tail of the previous column's last policy
        top = lines_of([w for w in colwords if w['y'] < cm[0]['y'] - 3])
        block, y = [], cm[0]['y']
        for l in reversed(top):
            if y - l[0]['y'] > 24: break
            block.insert(0, l); y = l[0]['y']
        if block and prev_last is not None:
            tail = ' '.join(w['t'] for l in block for w in l)
            first = block[0][0]['t']
            if not re.search(r'[.:)]$', prev_last['text'].strip()) or ROMAN.match(first):
                prev_last['text'] += ' ' + tail
                joins.append((prev_last['pdf'] - PAGE_OFFSET, prev_last['letter'], tail[:90]))
        for i, m in enumerate(cm):
            y1 = cm[i + 1]['y'] - 3 if i + 1 < len(cm) else 751
            body = [w for w in colwords if m['y'] - 3 <= w['y'] < y1 and w is not m]
            keep, prev = [], None
            for l in lines_of(body):
                if prev is not None and l[0]['y'] - prev > 34: break     # a big gap ends the policy block
                keep.append(l); prev = l[0]['y']
            p = dict(pdf=pg, col=ci, y=round(m['y']), letter=m['t'][0], text=' '.join(w['t'] for l in keep for w in l))
            pols.append(p)
        prev_last = pols[-1]
pols.sort(key=lambda p: (p['pdf'], p['col'], p['y']))

# assign sections: a new section starts at each expected first letter
out, si = [], -1
for p in pols:
    if si + 1 < len(SECTIONS) and p['letter'] == SECTIONS[si + 1][2] and (si < 0 or prev['letter'] == SECTIONS[si][3]):
        si += 1
    sec, title, a, z = SECTIONS[si]
    out.append(dict(sec=sec, title=title, letter=p['letter'], page=p['pdf'] - PAGE_OFFSET, text=re.sub(r'\s+', ' ', p['text']).replace('​', '').strip()))
    prev = p
# completeness: every section holds exactly its expected run of letters
L = 'abcdefghijklmnopqrstuvwxyz'
for sec, title, a, z in SECTIONS:
    got = ''.join(e['letter'] for e in out if e['sec'] == sec)
    assert got == L[L.index(a):L.index(z) + 1], (sec, got)
json.dump(out, open(os.path.join(HERE, 'extracted.json'), 'w'), ensure_ascii=False, indent=0)
print(len(out), 'policies in', len(SECTIONS), 'sections')
for j in joins: print('joined:', j)
