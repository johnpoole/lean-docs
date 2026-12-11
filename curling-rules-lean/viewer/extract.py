"""Builds extracted.json, the catalogue of rules, from the rulebook text.

    pdftotext -raw Rules-of-Curling-2026.pdf curling-rules-text.txt
    python extract.py

Unit: one entry per lettered paragraph of each rule, R1 (a) to C10 (h). A rule
with no lettered paragraphs (R13, R18, R19) is one entry. The numbered items
under Minimum Standards and Eligibility are entries MS 1 to 3 and EL 1 to 9.
Roman-numbered sub-items stay inside their paragraph.
"""
import re, json, os
HERE = os.path.dirname(os.path.abspath(__file__))
PAGES = open(os.path.join(HERE, 'curling-rules-text.txt'), encoding='utf-8').read().split('\f')
HEAD = re.compile(r'^(R|C)(\d+)\.\s*([A-Z][A-Z /\-()]+)$')
LET = re.compile(r'^\(([a-z])\)\s*(.*)$')
NUM = re.compile(r'^(\d)\.\s+(.*)$')
FOOT = re.compile(r'^(?=.*Page)(?=.*1 September 2026)[Page\d\s]*1 September 2026[Page\d\s]*$')
out, cur, rule, title, section = [], None, None, None, None
def close():
    global cur
    if cur:
        cur['text'] = re.sub(r'\s+', ' ', cur['text']).strip()
        out.append(cur)
    cur = None
for pi, page in enumerate(PAGES):
    pg = pi + 1
    if pg < 4 or pg > 52: continue            # cover, spirit, contents; play-off diagrams and glossary
    if pg in (5, 29, 30): continue            # diagrams
    for line in page.split('\n'):
        line = line.strip()
        if not line or FOOT.match(line): continue
        if line in ('THE RULES OF CURLING', 'RULES OF COMPETITION'): continue
        if line in ('MINIMUM STANDARDS', 'ELIGIBILITY'):
            close(); section = 'MS' if line.startswith('MIN') else 'EL'; rule = section
            title = line.title(); continue
        m = HEAD.match(line)
        if m and section is None:
            close(); rule = m.group(1) + m.group(2); title = m.group(3).strip().title()
            cur = dict(rule=rule, title=title, letter='', page=pg, text=''); continue
        if section is None:
            m = LET.match(line)
            # a paragraph letter must follow the previous one in the rule (so "(b) to (g)" in running text is not a start)
            if m and rule:
                prev = [e['letter'] for e in out if e['rule'] == rule and e['letter']] + ([cur['letter']] if cur and cur['rule'] == rule and cur['letter'] else [])
                expect = chr(ord(prev[-1]) + 1) if prev else 'a'
                if m.group(1) == expect:
                    if cur and cur['letter'] == '' and cur['text'].strip() == '':
                        cur = None                      # the empty entry opened by the heading
                    else:
                        close()
                    cur = dict(rule=rule, title=title, letter=m.group(1), page=pg, text=m.group(2) + ' '); continue
        else:
            m = NUM.match(line)
            if m:
                prev = [e['letter'] for e in out if e['rule'] == section] + ([cur['letter']] if cur and cur['rule'] == section else [])
                if m.group(1) == str(len(prev) + 1):
                    close(); cur = dict(rule=section, title=title, letter=m.group(1), page=pg, text=m.group(2) + ' '); continue
        if cur is not None: cur['text'] += line + ' '
close()
lettered = {e['rule'] for e in out if e['letter']}
out = [e for e in out if e['text'] and not (e['letter'] == '' and e['rule'] in lettered)]
json.dump(out, open(os.path.join(HERE, 'extracted.json'), 'w'), ensure_ascii=False, indent=0)
if __name__ == '__main__':
    import collections
    print(len(out), 'entries')
    c = collections.OrderedDict()
    for e in out: c.setdefault(e['rule'], []).append(e['letter'] or '-')
    for r, ls in c.items(): print(r, ''.join(ls))
