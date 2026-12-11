"""Loads the catalogue (extracted.json), codes each policy's wording, picks a
short verbatim quote for each and checks every quote against the PDF text.

Run:  python verify.py      (prints a summary; other scripts import ENT)
"""
import json, os, re
HERE = os.path.dirname(os.path.abspath(__file__))
ENT = json.load(open(os.path.join(HERE, 'extracted.json'), encoding='utf-8'))
PAGES = open(os.path.join(HERE, 'calgary-plan-text.txt'), encoding='utf-8').read().split('\f')
norm = lambda s: re.sub(r'[^a-z0-9]', '', s.lower())
NP = [norm(p) for p in PAGES]
PAGE_OFFSET = 4

# Words the plan defines on page 5 (must, should, may) and other directive wording it does not define.
WORDS = dict(
    must=r'\bmust\b', should=r'\bshould\b', may=r'\bmay\b', will=r'\bwill\b',
    required=r'\b(?:is|are) required\b',
    encourage=r'\bencourag', discourage=r'\bdiscourag', consider=r'\b(?:consider|explore)',
)
NEG = r'\b(?:must|should|may) not\b'
# Wording that makes a policy conditional on feasibility, availability or need.
QUAL = r'\b(?:where|when|if|as) (?:it is )?(?:feasible|possible|appropriate|available|necessary|viable|needed|warranted|required|applicable)\b'

bad = []
for e in ENT:
    t = e['text']; low = t.lower()
    e['mods'] = [k for k, rx in WORDS.items() if re.search(rx, low)]
    firsts = sorted((re.search(WORDS[k], low).start(), k) for k in ('must', 'should', 'may') if k in e['mods'])
    e['form'] = firsts[0][1] if firsts else 'other'          # the first defined word the policy uses
    e['both'] = 'must' in e['mods'] and 'should' in e['mods']
    e['neg'] = bool(re.search(NEG, low))
    m = re.search(QUAL, low)
    e['qual'] = m.group(0) if m else ''
    e['sub'] = len(re.findall(r'(?<![a-z])(?:i|ii|iii|iv|v|vi|vii|viii|ix|x|xi)\. [A-Z]', t))
    # quote: the first run of up to 14 words that appears verbatim on the policy's page
    words = t.split()
    e['quote'] = None
    page = NP[e['page'] + PAGE_OFFSET - 1]
    for start in range(0, max(1, len(words) - 5)):
        for n in (14, 11, 8, 6):
            q = ' '.join(words[start:start + n])
            if len(norm(q)) >= 24 and norm(q) in page:
                e['quote'] = q; break
        if e['quote']: break
        if start == 0 and ':' in t[:60]:                      # short lead-in to a list, such as "Development should:"
            q = t[:t.index(':') + 1]
            if norm(q) in page: e['quote'] = q; break
    if not e['quote']: bad.append(e)
    elif e['quote'] != ' '.join(words[:len(e['quote'].split())]): e['quote_offset'] = True

if __name__ == '__main__':
    import collections
    print(len(ENT), 'policies;', len(bad), 'with no verbatim quote found')
    for e in bad: print('  NOT FOUND', e['sec'], e['letter'], e['text'][:80])
    print('quotes not starting at the first word:', sum(1 for e in ENT if e.get('quote_offset')))
    print('form:', collections.Counter(e['form'] for e in ENT))
    print('words:', collections.Counter(k for e in ENT for k in e['mods']))
