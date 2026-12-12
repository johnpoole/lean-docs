"""Parse every table row of the 2027-2030 Budget out of budget-text.txt (pdftotext -layout).

One entry per table row: page, table number on the page, the heading over the
table, the column headers, the row label and its cells exactly as printed.
Writes extracted.json. Nothing here interprets the numbers.
"""
import re, json, os, sys
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
HERE = os.path.dirname(os.path.abspath(__file__))
PAGES = open(os.path.join(HERE, 'budget-text.txt'), encoding='utf-8').read().split('\f')
CELL = re.compile(r'^\(?-?\$?[\d,]*\d(?:\.\d+)?%?\)?%?$|^[-–—]{1,2}$')
YEAR = re.compile(r'^(20\d\d\+?|Change|in 2027)$')
NOTE = re.compile(r'^(Notes?( \d+)?(, ?\d+)*|on increase|Notes on increase)$')
DEPTS = [(78, 'Community Services'), (100, 'Calgary Police Service'), (105, 'Civic Partners'), (112, 'Operational Services'),
         (140, 'Infrastructure Services'), (167, 'Planning & Development Services'), (187, 'Council'), (192, 'Corporate Services'),
         (238, 'Corporate Programs'), (241, None)]
UNITS = [(82, 'Calgary Fire'), (85, 'Chief Housing Office'), (88, 'Community Strategies'), (90, 'Emergency Management & Community Safety'),
         (94, 'Partnerships'), (97, 'Recreation & Social Programs'), (100, None), (101, 'Calgary Police Service'), (105, None), (106, 'Civic Partners'),
         (112, None), (117, 'Calgary Transit'), (121, 'Facilities'), (125, 'Fleet & Inventory'), (128, 'Mobility'), (133, 'Parks & Open Spaces'),
         (136, 'Waste & Recycling Services'), (138, 'Water Services'), (140, None), (144, 'Capital Planning & Business Services'),
         (147, 'Green Line LRT - SE Project'), (149, 'Project Development'), (153, 'Public Spaces Delivery'), (160, 'Real Estate & Development Services'),
         (164, 'Utilities Delivery'), (167, None), (171, 'City & Regional Planning'), (174, 'Community Planning'),
         (177, 'Development, Business & Building Services'), (180, 'Downtown Strategy'), (183, 'Environmental Risk & Resilience'), (187, None),
         (190, "City Auditor's Office"), (192, None), (198, '311 & Insights'), (200, 'Assessment & Tax'), (202, "Chief Administrator's Office"),
         (204, 'Chief Operating Office - City Services'), (207, "City Clerk's Office"), (210, 'Corporate Security'), (213, 'Cyber Security'),
         (216, 'Finance'), (219, 'Human Resources'), (222, 'Information Technology'), (226, 'Law'), (229, 'Marketing & Communications'),
         (232, 'Occupational Health & Safety'), (235, 'Supply Management'), (238, None), (239, 'Corporate Programs'), (241, None)]
def at(table, page):
    cur = None
    for p, n in table:
        if p <= page: cur = n
    return cur
def num(c):
    """A printed cell as a number; a dash is a true zero (the document says so on page 4)."""
    if re.match(r'^[-–—]{1,2}$', c): return 0.0
    neg = c.startswith('(') or c.startswith('-')
    v = float(re.sub(r'[^\d.]', '', c))
    return -v if neg else v
def chunks(line):
    return [c for c in re.split(r'\s{2,}', line.strip()) if c]
def split(line):
    ch = chunks(line); noted = False
    while ch and NOTE.match(ch[-1]): ch.pop(); noted = True
    cells = []
    while ch and all(CELL.match(x) for x in ch[-1].split(' ')):
        cells = ch.pop().split(' ') + cells
    return ch, cells, noted
rows, headers = [], []
for pi, page in enumerate(PAGES):
    pno = pi + 1
    if pno > 253: break            # fee schedules and bylaws are parsed separately
    lines = page.split('\n')
    tno, cols, heading, group, pending = 0, None, '', '', ''
    # a table that ran off the bottom of the page before continues here without a header row
    if rows and rows[-1]['page'] == pno - 1 and not rows[-1]['label'].lower().startswith('total') and re.match(r'(Capital budget \(\$ millions\)|Full time equivalents)', rows[-1]['heading']) \
            and not re.search(r'(Capital budget \(\$ millions\)|Full time equivalents)\s*\n', '\n'.join(l.strip() for l in lines[:6]) + '\n'):
        cols, heading, cont = rows[-1]['cols'], rows[-1]['heading'], (rows[-1]['page'], rows[-1]['table'])
        if rows[-1].get('cont'): cont = tuple(rows[-1]['cont'])
    else: cont = None
    for li, line in enumerate(lines):
        if 'ISC: CONFIDENTIAL' in line or not line.strip(): continue
        ch = chunks(line)
        # a header line: at least three year tokens
        toks = re.split(r'\s+', line.strip())
        yrs = [t for t in toks if re.match(r'^20\d\d\+?$', t)]
        words = [t for t in toks if not re.match(r'^20\d\d\+?$', t)]
        if (len(yrs) >= 3 or (len(yrs) == 2 and yrs == ['2024', '2025'])) and len(words) <= 9 and not any(re.search(r'[\d$%]', w.replace('($', '')) for w in words) \
                and not re.search(r'(fall|spring|Actual)', line):
            tno += 1; cols = yrs; group = ''
            cont = None
            h = ''
            for back in range(li - 1, max(li - 5, -1), -1):
                s = lines[back].strip()
                if s and not re.match(r'^(C2026-0802|Attachment 2|Capital program or project.*|\(\$ millions\).*|in 2027.*|Change)$', s) and not CELL.match(s.split()[-1]):
                    h = s; break
            heading = re.sub(r'\s{2,}', ' ', h)
            if 'Change' in line or (li > 0 and 'Change' in lines[li - 1]): cols = cols + ['Change in 2027']
            if 'Per cent' in line or (li > 0 and 'Per cent' in lines[li - 1]): cols = cols + ['Per cent change']
            headers.append(dict(page=pno, table=tno, heading=heading, cols=cols))
            continue
        if cols is None: continue
        ch, cells, noted = split(line)
        note = re.search(r'Note \d+(?:, ?\d+)*\s*$', line)
        note = note.group(0).strip() if note else ''
        if pending and cells:
            ch = [pending + ' ' + (ch[0] if ch else '')] + ch[1:]; pending = ''
        if len(cells) >= min(3, len(cols)) and len(cells) <= len(cols) + 1:
            label = ' | '.join(ch)
            if len(ch) == 2: group = ch[0]
            rows.append(dict(page=pno, table=tno, heading=heading, cols=cols, group=group if len(ch) < 2 else ch[0], label=(ch[-1] if ch else ''),
                             raw=' '.join(line.split()), cells=cells, vals=[num(c) for c in cells], note=note,
                             dept=at(DEPTS, pno), unit=at(UNITS, pno), cont=list(cont) if cont else None))
        elif not cells and len(ch) == 1 and not noted and len(line) - len(line.lstrip()) < 12 and len(ch[0]) < 60 \
                and not re.match(r'^(Note|•|Refer|Includes|Operating|Capital|Full time|Full-time|One-time|Ongoing|Sources|This table|\$|\*|Total$)', ch[0]):
            nxt = next((l for l in lines[li + 1:li + 2] if l.strip()), '')
            nch, ncells, _ = split(nxt)
            after_row = bool(rows) and rows[-1]['page'] == pno and rows[-1]['table'] == tno and lines[li - 1].strip() and rows[-1]['raw'] == ' '.join(lines[li - 1].split())
            is_prefix = len(ncells) >= min(3, len(cols)) and len(nch) == 1 and (nch[0][:1].islower() or nch[0] == 'Services' or re.search(r'(\band|&|,|\bof|\bthe|–|-|\bto)$', ch[0]))
            if is_prefix: pending = ch[0]
            elif after_row: rows[-1]['label'] = (rows[-1]['label'] + ' ' + ch[0]).strip(); rows[-1]['wrapped'] = True
from image_tables import IMAGE_ROWS
for r in IMAGE_ROWS:
    r = dict(r); r['vals'] = [num(c) for c in r['cells']]; rows.append(r)
for i, r in enumerate(rows): r['id'] = i
json.dump(dict(rows=rows, headers=headers), open(os.path.join(HERE, 'extracted.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
if __name__ == '__main__':
    import collections
    print(len(rows), 'rows in', len(headers), 'tables on', len(set(r['page'] for r in rows)), 'pages')
    c = collections.Counter(h['heading'][:45] for h in headers)
    for k, v in c.most_common(40): print(v, '|', k)
