# Checks every quote in table.py against the extracted PDF text and finds its page.
import re, sys, os
HERE=os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0,HERE)
from table import SECTIONS
pages=open(os.path.join(HERE,'guidebook-text.txt'),encoding='utf-8').read().split('\f')[:147]
norm=lambda s: re.sub(r'[^a-z0-9]','',s.lower().replace('ﬁ','fi').replace('ﬂ','fl'))
NP=[norm(p) for p in pages]
WORDS={'shall','must','will','require','should','may','encourage','discourage','consider'}
ENT=[]; bad=0
for sec,title,body in SECTIONS:
    # heading page: where "<sec><title>" occurs
    key=norm(sec+title); hp=None
    for i,p in enumerate(NP):
        if key in p: hp=i; break
    if hp is None:
        key=norm(title)
        for i,p in enumerate(NP):
            if key in p and i>=18: hp=i; break
    rows=[r for r in body.strip().split('\n')]
    letters='abcdefghijklmnopqrstuvwxyz'
    for k,r in enumerate(rows):
        let,mods,quote=r.split('|',2)
        assert let==letters[k], (sec,let,k)
        ms=set() if mods=='-' else set(mods.split())
        assert ms<=WORDS,(sec,let,ms)
        q=norm(quote); pg=None
        for i in list(range(hp or 0,147))+[max(0,(hp or 1)-1)]:
            if q in NP[i]: pg=i; break
        if pg is None or (hp is not None and pg>hp+3):
            bad+=1; print('NOT FOUND / far', sec,let,repr(quote), 'heading pdf', hp and hp+1, 'found', pg and pg+1)
        ENT.append(dict(sec=sec,title=title,letter=let,mods=sorted(ms),quote=quote and r.split('|',2)[2],page=(pg+1-2) if pg is not None else None, hpage=(hp+1-2) if hp is not None else None))
print(len(ENT),'entries', len(SECTIONS),'sections', 'bad',bad)
if __name__=='__main__':
    for s in SECTIONS:
        e=[x for x in ENT if x['sec']==s[0]]
        print(s[0], 'p.',e[0]['hpage'], [x['page'] for x in e])
