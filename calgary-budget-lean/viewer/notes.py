"""Statements in the notes under the budget tables (pages 78-250) that give a
total and list its parts, and the capital notes that name a business case.
One entry per statement, with the page it starts on and the unit it belongs to."""
import re, json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0, HERE)
from extract import PAGES, DEPTS, UNITS, at
stream = []           # (page, line)
for pno in range(78, 251):
    for l in PAGES[pno - 1].split('\n'):
        s = l.strip()
        if not s or s.startswith('C2026-0802') or s == 'Attachment 2' or 'ISC: CONFIDENTIAL' in s: continue
        stream.append((pno, s))
M = r'\$([\d,]+(?:\.\d+)?) (million|billion)'
LISTS, CASES = [], []
i = 0
while i < len(stream):
    pno, s = stream[i]
    s2 = re.sub(r'^Note \d+\s+', '', s)
    m = re.match(r'^(Ongoing operating increase of|Ongoing operating decrease of|One-time operating funding totals|One-time operating funding of|Operating (?:increase|decrease|adjustments?) (?:totals?|of)) ' + M, s2)
    if m:
        head = s2; j = i + 1; bullets = []
        while j < len(stream) and not re.match(r'^(•|Note \d|Ongoing operating|One-time operating|Operating (increase|decrease|adjust)|Refer to|Capital budget|Full time|\$[\d.]+ million one-time|Water Utilities-related)', stream[j][1]) and len(head) < 400 and not head.rstrip().endswith(':') and not head.rstrip().endswith('.'):
            head += ' ' + stream[j][1]; j += 1
        while j < len(stream):
            t = stream[j][1]
            if t.startswith('•'):
                bullets.append([stream[j][0], t]); j += 1
            elif bullets and not re.match(r'^(Note \d|Ongoing operating|One-time operating|Operating (increase|decrease|adjust)|Refer to|Capital budget|Capital program|Full time|\$[\d.]+ million|Water Utilities-related|[A-Z][a-z]+ Services$)', t) and not re.search(r'\d{4}\s+\d{4}\s+\d{4}', t) and (t[:1].islower() or not re.search(r'\.$', bullets[-1][1])) and len(bullets[-1][1]) < 500:
                bullets[-1][1] += ' ' + t; j += 1
            else: break
        kind = ('ongoing' if m.group(1).startswith('Ongoing') else 'onetime' if m.group(1).startswith('One-time') else 'offset')
        parts = []
        for bp, bt in bullets:
            mm = re.match(r'^•\s*' + M, bt)
            rf = re.search(r'refinement reducing the budget by ' + M, bt)
            if mm:
                a_ = float(mm.group(1).replace(',', ''))
                neg = re.search(r'million (decrease|reduction|reduced)|million in (reduced )?(revenues?|recoveries|withdrawals?)', bt) is not None
                parts.append(dict(page=bp, amount=-a_ if neg else a_, text=bt[1:].strip()))
            elif rf: parts.append(dict(page=bp, amount=-float(rf.group(1).replace(',', '')), text=bt[1:].strip()))
        if re.search(r'operating decrease of', head): total_sign = -1
        else: total_sign = 1
        LISTS.append(dict(page=pno, dept=at(DEPTS, pno), unit=at(UNITS, pno), kind=kind, total=total_sign * float(m.group(2).replace(',', '')), head=head, parts=parts, lists=head.rstrip().endswith(':') or 'includes' in head))
        i = j; continue
    i += 1
text = ''; starts = []
for p, s_ in stream:
    starts.append((len(text), p)); text += s_ + '\n'
def page_at(pos):
    cur = 78
    for st, p in starts:
        if st <= pos: cur = p
        else: break
    return cur
clean = lambda z: ' '.join(z.split())
CARRY = [dict(page=p, dept=at(DEPTS, p), unit=at(UNITS, p), amount=float(m.group(1).replace(',', '')), text=s_) for p, s_ in stream for m in [re.match(r'^\$([\d,.]+) million one-time budget carryforward', s_)] if m]
starts_ = [m.start() for m in re.finditer(r'Includes (?:an )?increase of ', text)]
NOCASE = []
for k, st in enumerate(starts_):
    en = starts_[k + 1] if k + 1 < len(starts_) else st + 1500
    seg = text[st:min(en, st + 1500)]
    seg = re.split(r'\nNote \d+\s', seg)[0]
    m = re.match(r'Includes (?:an )?increase of ' + M + r'(?: and ' + M + r')?', seg)
    if not m: continue
    amount = float(m.group(1).replace(',', '')) * (1000 if m.group(2) == 'billion' else 1)
    if m.group(3): amount += float(m.group(3).replace(',', '')) * (1000 if m.group(4) == 'billion' else 1)
    pno = page_at(st)
    r = re.search(r'Refer\s+to\s+capital\s+business\s+cases?\s*(.+)$', seg, re.S)
    if not r:
        NOCASE.append(dict(page=pno, unit=at(UNITS, pno), dept=at(DEPTS, pno), amount=amount, text=clean(seg)[:200])); continue
    names = [clean(x) for x in re.findall(r'[“"”]\s*([^“"”]+?)\s*[”"“]', r.group(1))]
    names = [n for n in names if len(n) > 3 and n not in (',', 'and')]
    CASES.append(dict(page=pno, dept=at(DEPTS, pno), unit=at(UNITS, pno), amount=round(amount, 1), text=clean(seg[:r.start()]), case=names[0] if names else '', cases=names))
json.dump(dict(lists=LISTS, cases=CASES, nocase=NOCASE, carry=CARRY), open(os.path.join(HERE, 'notes.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=0)
if __name__ == '__main__':
    import collections
    print(len(LISTS), 'statements with a total;', collections.Counter(l['kind'] for l in LISTS), '|', sum(1 for l in LISTS if l['parts']), 'list their parts;', len(CASES), 'capital business-case notes')
    print('Includes-increase mentions in the text:', len(re.findall(r'Includes (?:an )?increase of', text)), '| "Refer to capital business case" mentions:', len(re.findall(r'Refer\s+to\s+capital\s+business\s+case', text)))
    for l in LISTS[:6]: print(l['page'], l['unit'] or l['dept'], l['kind'], l['total'], [p['amount'] for p in l['parts']], '|', l['head'][:70])
