"""Reads the blog post's HTML and writes the units the post itself defines.

Usage:  python -I extract.py <path-to-saved-html>

The post has a numbered table of contents (sections 1 to 9). A unit is one
paragraph or one list item, in document order, under its section. Figure
titles (a paragraph holding only an image) are not units; the figures are
described in figures.json. Footnote markers are kept as [n].

Writes secoc-text.txt (the full text, one unit per line, headings included)
and extracted.json (the units, with section, kind and the footnote markers
each one carries).
"""
import json, os, re, sys
from bs4 import BeautifulSoup
HERE = os.path.dirname(os.path.abspath(__file__))

def main(path):
    s = BeautifulSoup(open(path, encoding='utf-8').read(), 'html.parser')
    main_ = s.find('main')
    toc = [li.find('a').get_text(' ', strip=True) if li.find('a') else li.get_text(' ', strip=True)
           for li in main_.select('ul.blog-toc-list li')]
    # footnote list: id -> position (the number a reader sees) and text
    fsec = main_.find('section', class_='footnotes')
    fns = {}
    for i, li in enumerate(fsec.find_all('li'), 1):
        for a in li.find_all('a', attrs={'data-footnote-backref': True}): a.decompose()
        fns[li.get('id')] = dict(pos=i, text=re.sub(r'\s+', ' ', li.get_text('', strip=False)).strip().rstrip('↩').strip())
    refs = []
    for sup in main_.find_all('sup'):
        a = sup.find('a')
        if a and a.has_attr('data-footnote-ref'):
            refs.append(dict(shown=int(a.get_text(strip=True)), target=a['href'].lstrip('#')))
            sup.replace_with(f"[{a.get_text(strip=True)}]")
    title = main_.find('h1').get_text(' ', strip=True)
    secs, cur, units, lines = [], None, [], [title]
    headings = main_.find_all(['h2', 'h3'])
    num = {}
    n2 = n3 = 0
    for h in headings:
        t = h.get_text(' ', strip=True)
        if h.name == 'h2':
            n2 += 1; n3 = 0; num[id(h)] = f"{n2}"
        else:
            n3 += 1; num[id(h)] = f"{n2}.{n3}"
        secs.append(dict(num=num[id(h)], title=t, level=int(h.name[1])))
    body = fsec.find_previous_siblings() if False else None
    for el in main_.find_all(['h2', 'h3', 'p', 'li']):
        if el.find_parent('ul', class_='blog-toc-list'): continue
        if el.find_parent('section', class_='hero'): continue
        if el.name in ('h2', 'h3'):
            cur = dict(num=num[id(el)], title=el.get_text(' ', strip=True)); lines.append(f"{cur['num']} {cur['title']}"); idx = 0; continue
        if cur is None: continue
        if el.name == 'p' and el.find('img') and not el.get_text(strip=True).replace(el.find('img').get('alt', ''), '').strip():
            continue      # a figure title
        text = re.sub(r'\s+', ' ', el.get_text('', strip=False)).strip()
        if el.name == 'p' and el.find('img'): text = text.replace(el.find('img').get('alt', ''), '').strip()
        if not text: continue
        if el.name == 'li':
            text = text.rstrip('↩').strip()
            lst = el.find_parent(['ol', 'ul']); item = lst.find_all('li', recursive=False).index(el) + 1
        else:
            item = None
        idx += 1
        units.append(dict(sec=cur['num'], title=cur['title'], kind=el.name, item=item, text=text,
                          notes=[int(m) for m in re.findall(r'\[(\d)\]', text)]))
        lines.append(text)
    json.dump(dict(title=title, toc=toc, sections=secs, footnoteRefs=refs, footnotes=fns, units=units),
              open(os.path.join(HERE, 'extracted.json'), 'w', encoding='utf-8'), ensure_ascii=False, indent=1)
    open(os.path.join(HERE, 'secoc-text.txt'), 'w', encoding='utf-8').write('\n'.join(lines) + '\n')
    print(len(units), 'units in', len(secs), 'sections;', len(refs), 'footnote markers')

if __name__ == '__main__':
    main(sys.argv[1])
