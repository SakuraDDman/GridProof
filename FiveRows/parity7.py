"""Exact reflection-fixed DP. Costs and parity of minimum paths only."""
from itertools import product
from math import gcd

columns = [(a,b,c,b,a) for a,b,c in product(range(3),repeat=3)]
zero = columns[0]

def state(a,b):
    return b,tuple(max(0,2-a[i]-sum(b[max(0,i-1):i+2])) for i in range(5))

states = sorted({state(a,b) for a in columns for b in columns})
edges = [[(states.index(state(b,c)),sum(c)) for c in columns
          if all(x>=y for x,y in zip(c,d))] for b,d in states]
ends = [i for i,(b,d) in enumerate(states) if d==zero]
row = {states.index(state(zero,b)):(sum(b),1) for b in columns}

def check(test):
    if not test:
        raise AssertionError()

for n in range(1,69):
    if n>=20:
        best = min(row[i][0] for i in ends if i in row)
        parity = sum(row[i][1] for i in ends if i in row and row[i][0]==best)%2
        check(3*best-7*n==3+(-n)%3)
        if n%3==0:
            check(parity==int(n%12==9))
        normalized = {i:(3*v-7*n,f) for i,(v,f) in row.items()}
        if n==20:
            anchor = normalized
        if n==68:
            check(anchor==normalized)
    nxt = {}
    for i,(v,f) in row.items():
        for t,w in edges[i]:
            if t not in nxt or v+w<nxt[t][0]:
                nxt[t]=(v+w,f)
            elif v+w==nxt[t][0]:
                nxt[t]=(v+w,nxt[t][1]^f)
    row=nxt

for j in range(2):
    hits=[]
    for s in range(39,49):
        n=30*j+s
        gap=3*((23*n+26)//10+j)-7*n-3-(-n)%3
        check(gap<=0)
        if gap==0:
            check(n%3==0)
            if n%12==9:
                hits.append(s)
    check(hits==[45-6*j])
print(len(states),'states. Certified parity drift 20 -> 68 and last odd widths.')

# For j>=1 put x=j-1. Common odd factors of D and E divide 1109.
check(576*81**2-2664*81*32+3122*32**2==64*1109)
check(gcd(64*1109,164)==4)
check(all(1109%i for i in range(2,34)))
check((324+128*448)%1109==0)
check((3122+2664*448+576*448**2)%1109==0)
print('Exceptional simultaneous divisors checked.')

# Separate comparison with the unrestricted seven-layer DP table.
from pathlib import Path
import json
from math import comb
rows = json.loads(Path(__file__).with_name('levels.json').read_text())
for j in range(7):
    by_residue = {r['residue']:r for r in rows if r['level']==j}
    def value(n):
        r=by_residue[n%10]
        if n<r['base']:
            return r['earlier'][(n-1)//10]
        return sum(c*comb((n-r['base'])//10,i) for i,c in enumerate(r['coeff']))
    last=48 if not j else 50*j+38
    order=5*j+5
    check(max(n for n in range(1,last+51) if value(n)%2)==30*j+45-6*(j%2))
    changes=[]
    g=0
    for n in range(last+10,0,-1):
        h=sum((-1)**i*comb(order,i)*value(n+10*i) for i in range(order+1))
        if gcd(g,h)!=g:
            g=gcd(g,h)
            changes.append((n,g))
        if g==1:
            break
    x=j-1
    expected=[(48,1154),(45,1)] if not j else [
        (last,3122+2664*x+576*x*x),(last-3,2),(30*j+45-6*(j%2),1)]
    check(changes==expected)
    print('Layer',j,'suffix gcd changes',changes)
