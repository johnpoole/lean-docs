"""Loads the catalogue, codes each rule's wording, picks a short verbatim quote
for each and checks every quote against the rulebook text.

Run:  python verify.py
"""
import json, os, re
HERE = os.path.dirname(os.path.abspath(__file__))
ENT = json.load(open(os.path.join(HERE, 'extracted.json'), encoding='utf-8'))
PAGES = open(os.path.join(HERE, 'curling-rules-text.txt'), encoding='utf-8').read().split('\f')
norm = lambda s: re.sub(r'[^a-z0-9]', '', s.lower())
NP = [norm(p) for p in PAGES]

# The rulebook does not define its directive words. These are recorded as used.
WORDS = dict(must=r'\bmust\b', shall=r'\bshall\b', may=r'\bmay\b', will=r'\bwill\b', should=r'\bshould\b',
             can=r'\bcan(?:not)?\b')
NEG = r'\b(?:must|shall|may|can|will|should|are|is) not\b|\bcannot\b|\bnot allowed\b|\bnot permitted\b|\bprohibited\b|\bforbidden\b|\bno player\b'
# What happens when a rule is broken or a situation arises.
OUTCOME = dict(removed=r'removed from play|will be removed|is removed|be removed', replaced=r'\breplaced\b|\brepositioned\b',
               redelivered=r'redeliver', replayed=r'replayed', forfeit=r'forfeit',
               option=r'has the option|have the option|has the choice|the option of',
               judgement=r'reasonably consider|discretion|extenuating|in the sole opinion|deems? it necessary')
bad = []
for e in ENT:
    t = e['text']; low = t.lower()
    e['ref'] = e['rule'] + (f" ({e['letter']})" if e['letter'] and e['rule'] not in ('MS', 'EL') else (f" {e['letter']}" if e['letter'] else ''))
    e['part'] = 'R' if e['rule'].startswith('R') else ('C' if e['rule'].startswith('C') else 'E')
    e['mods'] = [k for k, rx in WORDS.items() if re.search(rx, low)]
    firm = [re.search(WORDS[k], low).start() for k in ('must', 'shall') if k in e['mods']]
    # form: the firmest kind of wording the rule uses
    e['form'] = 'firm' if firm else ('may' if 'may' in e['mods'] or 'can' in e['mods'] else 'plain')
    e['neg'] = bool(re.search(NEG, low))
    e['outcomes'] = [k for k, rx in OUTCOME.items() if re.search(rx, low)]
    e['sub'] = len(re.findall(r'(?<![A-Za-z])(?:I|II|III|IV|V|VI|VII|VIII|IX)\. ', t))
    words = t.split(); e['quote'] = None
    page = NP[e['page'] - 1] + (NP[e['page']] if e['page'] < len(NP) else '')
    for start in range(0, max(1, len(words) - 4)):
        for n in (14, 11, 8, 6, 4):
            q = ' '.join(words[start:start + n])
            if len(norm(q)) >= 18 and norm(q) in page: e['quote'] = q; break
        if e['quote']: break
    if not e['quote']: bad.append(e)
    elif start != 0: e['quote_offset'] = True

if __name__ == '__main__':
    import collections
    print(len(ENT), 'entries;', len(bad), 'with no verbatim quote found')
    for e in bad: print('  NOT FOUND', e['ref'], e['text'][:80])
    print('offset quotes:', [(e['ref'], e['quote'][:40]) for e in ENT if e.get('quote_offset')])
    print('part:', collections.Counter(e['part'] for e in ENT))
    print('form:', collections.Counter(e['form'] for e in ENT))
    print('words:', collections.Counter(k for e in ENT for k in e['mods']))
    print('outcomes:', collections.Counter(k for e in ENT for k in e['outcomes']), 'neg', sum(e['neg'] for e in ENT))
