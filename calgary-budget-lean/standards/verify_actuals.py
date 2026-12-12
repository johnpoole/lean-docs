"""Check every figure in sources/calgary-budget-vs-actual.txt against the full
report texts in sources/full/. Run: python3 standards/verify_actuals.py"""
import re, sys
import os; HERE=os.path.dirname(os.path.abspath(__file__)); U=os.path.join(HERE,'sources','full')+'/'
files={2023:U+'2023-annual-financial-report.txt',2024:U+'2024-annual-financial-report.txt',2025:U+'2025-annual-financial-report.txt'}
src=open(os.path.join(HERE,'sources','calgary-budget-vs-actual.txt')).read()
def table(head):
    out={}
    for line in src.split(head,1)[1].split('\n\n',1)[0].strip().splitlines()[1:]:
        c=[x.strip() for x in line.split('|')]; out[c[0]]=[int(x.replace(',','')) for x in c[1:]]
    return out
rev=table('Revenue line |'); exp=table('Expense line (excluding amortization) |')
num=r'\(?-?[\d,]+\)?'
def n(s): s=s.replace('$','').replace(',','').strip(); neg=s.startswith('(') or s.startswith('-'); v=int(s.strip('()-')); return -v if neg else v
bad=0
for i,(y,f) in enumerate(files.items()):
    t=open(f).read()
    # revenue table: block after the budget-to-actual heading's header "Budget \n<year>"
    k=t.index('Budget \n%d\nActual \n%d'%(y,y))
    blk=t[k:k+3000]
    for label,vals in rev.items():
        key=label.split(' (')[0] if not label.startswith('Equity') else 'ENMAX'
        if label.startswith('Total revenues'): key='Total revenues (before external transfers for infrastructure)'
        m=[l for l in blk.splitlines() if key in l][0]
        nums=re.findall(r'\(?[\d,]{3,}\)?', m.split(key,1)[1].replace('$',''))
        b,a=n(nums[0]),n(nums[1])
        if (b,a)!=(vals[2*i],vals[2*i+1]): bad+=1; print('MISMATCH',y,label,(b,a),vals[2*i:2*i+2])
        else: print('ok',y,label,b,a)
    k=t.index('Expenses – Budget to') if y!=2025 else t.index('Expenses – Budget to actual')
    blk=t[k:k+1500]
    for label,vals in exp.items():
        if label.startswith('Total'):
            m=[l for l in blk.splitlines() if l.startswith('$ ')][0]; nums=re.findall(r'\(?[\d,]{3,}\)?',m.replace('$',''))
        else:
            m=[l for l in blk.splitlines() if l.startswith(label)][0]; nums=re.findall(r'\(?[\d,]{3,}\)?',m[len(label):].replace('$',''))
        b,a=n(nums[0]),n(nums[1])
        if (b,a)!=(vals[2*i],vals[2*i+1]): bad+=1; print('MISMATCH',y,label,(b,a),vals[2*i:2*i+2])
        else: print('ok',y,label,b,a)
print('mismatches',bad)
