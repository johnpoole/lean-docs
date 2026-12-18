"""Loads the extracted units, classifies each by what it is in the document,
picks a short verbatim quote for each and checks it against the article text.

A unit is one paragraph or one list item the post itself sets out, in document
order (see extract.py). The post defines no directive words and has no
glossary, so units are not sorted by "must/shall/may". They are sorted by a
neutral, mechanically computed form:

  spec       the unit pins down a concrete value the checks can test:
             a hex literal, or a width in bits/bytes/kb.
  reference  no such value, but it points outside the document: a named
             standard, tool, repository, person, or a footnote marker.
  narrative  neither: prose about motivation or method.

Run:  python -I build.py
"""
import json, os, re
HERE = os.path.dirname(os.path.abspath(__file__))
D = json.load(open(os.path.join(HERE, 'extracted.json'), encoding='utf-8'))
TEXT = open(os.path.join(HERE, 'secoc-text.txt'), encoding='utf-8').read()
norm = lambda s: re.sub(r'[^a-z0-9]', '', s.lower())
NT = norm(TEXT)

HEX = re.compile(r'0x[0-9A-Fa-f]+')
WIDTH = re.compile(r'\b\d+\s?(?:-?bit|bits|byte|bytes|kb)\b', re.I)
REF = re.compile(r'NIST|RFC\s?\d|ISO\s?\d|AUTOSAR|\bSHE\b|JasPar|Vector|pycryptodome|ghidra|Dockerfile|repositor|I-CAN-hack|Charlie Miller|Chris Valasek|openpilot|Greg Hogan|User Manual|datasheet|\[\d\]', re.I)
FORM = dict(narrative=0, reference=1, spec=2)

ENT = []
for i, u in enumerate(D['units']):
    t = u['text']
    hasHex = bool(HEX.search(t)); hasWidth = bool(WIDTH.search(t))
    hasValue = hasHex or hasWidth
    form = 'spec' if hasValue else ('reference' if REF.search(t) else 'narrative')
    top = int(u['sec'].split('.')[0])
    ref = f"\u00a7{u['sec']}" + (f" ({u['item']})" if u['item'] else '')
    # a short verbatim quote: the longest of a few leading windows that is in the text
    words = re.sub(r'\[\d\]', '', t).split()
    quote = None
    for n in (12, 10, 8, 6):
        q = ' '.join(words[:n])
        if len(norm(q)) >= 20 and norm(q) in NT:
            quote = q; break
    if quote is None: quote = ' '.join(words[:8])
    ENT.append(dict(n=i + 1, sec=u['sec'], top=top, title=u['title'], kind=u['kind'],
                    item=u['item'] or 0, ref=ref, form=form, formN=FORM[form],
                    hasHex=hasHex, hasWidth=hasWidth, hasValue=hasValue,
                    notes=u['notes'], quote=quote))

cnt = lambda f: sum(1 for e in ENT if f(e))
ST = dict(N=len(ENT), spec=cnt(lambda e: e['form'] == 'spec'),
          reference=cnt(lambda e: e['form'] == 'reference'),
          narrative=cnt(lambda e: e['form'] == 'narrative'),
          paras=cnt(lambda e: e['kind'] == 'p'), items=cnt(lambda e: e['kind'] == 'li'),
          hasValue=cnt(lambda e: e['hasValue']), sections=len(D['sections']),
          topSections=len({e['top'] for e in ENT}),
          withNote=cnt(lambda e: e['notes']))
# per top-section counts 1..9
for s in range(1, 10):
    ST[f'sec{s}'] = cnt(lambda e, s=s: e['top'] == s)

if __name__ == '__main__':
    import collections
    bad = [e for e in ENT if norm(e['quote']) not in NT]
    print(len(ENT), 'units;', len(bad), 'with no verbatim quote')
    for e in bad: print('  NOT FOUND', e['ref'], e['quote'][:50])
    print('form:', collections.Counter(e['form'] for e in ENT))
    print('kind:', collections.Counter(e['kind'] for e in ENT))
    print('per section:', {s: ST[f'sec{s}'] for s in range(1, 10)})
