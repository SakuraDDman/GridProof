"""Independent backward generator based on EdgeRule.lean. Runtime cross-check."""
import json
from pathlib import Path
from itertools import product
from collections import Counter

def digits(x):
    return tuple((x//p)%3 for p in (81,27,9,3,1))

def num(xs):
    a=0
    for x in xs:
        a=3*a+x
    return a

def cap(b):
    x=(0,)+b+(0,)
    return tuple(max(0,2-x[i]-x[i+1]-x[i+2]) for i in range(5))

def predecessors(v):
    c,r=map(digits,divmod(v,243))
    choices=[range(a,3) if d==0 else (a-d,) if d<=a else ()
             for a,d in zip(cap(c),r)]
    for b in product(*choices):
        base=243*num(b)
        for ds in product(*(range(min(a,y)+1) for a,y in zip(cap(b),c))):
            yield base+num(ds)

def check():
    data=json.loads(Path('rows-v4.json').read_text())
    keys=data['keys']
    ix={k:i for i,k in enumerate(keys)}
    if len(ix)!=1595 or keys!=sorted(ix): raise ValueError('key order')
    rows=data['rows']
    if len(rows)!=118 or any(len(r)!=len(ix) for r in rows): raise ValueError('row dimensions')
    hist=Counter()
    total=0
    tight=0
    for j,v in enumerate(keys):
        pred=list(predecessors(v))
        if not pred or pred!=sorted(set(pred)): raise ValueError(('predecessors',v))
        if v<243 and pred!=[243*(242-v)]: raise ValueError(('zero',v))
        ids=[ix[u] for u in pred]
        hist[len(ids)]+=1
        total+=len(ids)
        w=sum(digits(v//243))
        for n,row in enumerate(rows[:-1],1):
            target,count=rows[n][j]
            best=0
            ways=0
            for i in ids:
                a,b=row[i]
                if not b: continue
                if ways==0 or a<best: best,ways=a,b
                elif a==best: ways+=b
                if n==30 and a+w==target: tight+=1
            if (target,count)!=((best+w if ways else 0),ways):
                raise ValueError(('step',n,v))
    if total!=161572: raise ValueError(total)
    print('Backward generation:',total,'edges,',len(keys)*117,'transitions checked.')
    print('Single predecessor:',hist[1], 'max degree:',max(hist))
    print('Optimal predecessor edges at 30 -> 31:',tight)
    print('All nonzero-column targets:',sum(k>=243 for k in keys))
if __name__=='__main__': check()
