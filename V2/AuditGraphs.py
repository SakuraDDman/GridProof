"""Second check of the printed graph argument. Standard library, no prover.
Use powers of an integer adjacency matrix, not phase discovery by edge walks."""
import json, re, hashlib
from pathlib import Path
from itertools import permutations,product
from collections import Counter
if not __debug__: raise RuntimeError("Run with assertions enabled")
root=Path(__file__).resolve().parent
tex=(root/'Grid.tex').read_text(encoding='utf8')
raw=(root/'GraphInputs.json').read_bytes()
data=json.loads(raw)
assert hashlib.sha256(raw).hexdigest()=='b82b5bfc1de30bca39f9ab1052358e5da080117bdb9604ac9bdf309f600acc0d'
print('GraphInputs.json',hashlib.sha256(raw).hexdigest())
P=[[2,1],[1,0]]
target={1:[[1]],2:P,4:[[P[i//2][j//2]*P[i%2][j%2] for j in range(4)] for i in range(4)]}

def mul(A,B):
    cols=list(zip(*B))
    return [[sum(x*y for x,y in zip(row,col)) for col in cols] for row in A]

def classes(A):
    # Reflexive transitive closure, then mutual accessibility.
    R=[sum(1<<j for j,w in enumerate(row) if w or j==i) for i,row in enumerate(A)]
    for k in range(len(A)):
        for i in range(len(A)):
            if R[i]>>k&1: R[i]|=R[k]
    return {tuple(j for j in range(len(A)) if R[i]>>j&1 and R[j]>>i&1) for i in range(len(A))}

def edge(s,t,m):
    a,g=s
    b,h=t
    for i in range(m):
        if b[i]<g[i] and (m!=9 or i!=8):return False
        z=a[i]+b[i]+(b[i-1] if i else 0)+(b[i+1] if i+1<m else 0)
        if h[i]!=max(0,2-z):return False
    return True

def direct(cols,m):
    for t,c in enumerate(cols):
        for i,v in enumerate(c):
            s=v+(c[i-1] if i else 0)+(c[i+1] if i<m-1 else 0)
            s+=(cols[t-1][i] if t else 0)+(cols[t+1][i] if t+1<len(cols) else 0)
            assert s>=2
    n=len(cols)
    assert sum(map(sum,cols))==((2*m+2)*n+20)//5

def audit(m):
    d=data[str(m)]
    S=d['states']
    N=len(S)
    A=[[0]*N for _ in S]
    for i,j in product(range(N),repeat=2):
        if m==9:
            if j in d['adj'][i]:
                assert edge(S[i],S[j],m)
                A[i][j]=1
        elif edge(S[i],S[j],m):
            charge=5*sum(S[j][0])-2*m-2
            gap=d['score'][i]-d['score'][j]
            assert gap<=64*charge
            A[i][j]=int(gap==64*charge)
    assert sum(map(sum,A))==(68 if m==9 else 120)
    B=mul(A,A)
    F=mul(mul(B,B),A)
    phases=classes(F)
    reps=[]
    for comp in sorted(classes(A)):
        group=[s for s in phases if s[0] in comp]
        assert len(group)==5 and sorted(sum(group,()))==list(comp)
        size=len(comp)//5
        nxt={}
        for s in group:
            assert len(s)==size
            out={j for i in s for j in range(N) if A[i][j]}
            nxt[s]=tuple(sorted(out))
            assert nxt[s] in group
            assert all(not F[i][j] or j in s for i in s for j in range(N))
        u=group[0]
        orbit=[]
        for k in range(5):
            orbit.append(u)
            u=nxt[u]
        assert u==orbit[0] and set(orbit)==set(group)
        choices=[q for s in group for q in permutations(s) if [[F[i][j] for j in q] for i in q]==target[size]]
        assert choices
        reps.append(min(choices))
    assert Counter(map(len,reps))==({1:4,2:4} if m==9 else {1:2,2:2,4:3})
    appendix=tex.split(r'\label{independent}',1)[1]
    block=appendix.split('\n'+str(m)+'&')[1].split(r'\\\midrule')[0].split(r'\\\bottomrule')[0]
    cells=block.split(r'\\')
    printed=[]
    for k,line in enumerate(cells):
        items=line.strip().split('&')
        if k==0:
            printed.extend((int(t),) for t in re.findall(r'\d+',items[0]))
        for arity,part in zip((2,4),items[-2:],strict=True):
            for digits in re.findall(r'\((\d+(?:,\d+)+)\)',part):
                q=tuple(map(int,digits.split(',')))
                assert len(q)==arity
                printed.append(q)
    assert sorted(printed)==sorted(reps),(printed,reps)
    print('Graph',m,'ordered classes',sorted(reps,key=lambda s:(len(s),s)))
    if m==9:return
    order,path=(({11:([89,88,62,61],[40,71,16,89,1,40]),12:([77,76,33,32],[1,77,49,28,60,1])})[m])
    assert tuple(sorted(order)) in phases
    assert [[F[i][j] for j in order] for i in order]==target[4]
    assert all(F[i][j]==0 for i in order for j in range(N) if j not in order)
    assert all(A[i][j] for i,j in zip(path,path[1:]))
    assert path[0]==path[-1]
    # Read real cells, without a state representation. Include every closed
    # five-step walk based at the insertion vertex, and the empty insertion.
    anchor=path.index(order[0])
    walks=[[order[0]]]
    for _ in range(5):
        walks=[a+[j] for a in walks for j in range(N) if A[a[-1]][j]]
    ins=[a[1:] for a in walks if a[-1]==order[0]]
    assert len(ins)==4
    for r in range(5):
        words=set()
        for extra in [[]]+ins:
            middle=path[1:anchor+1]+extra+path[anchor+1:]
            cols=d['lead'][r]+[S[i][0] for i in middle]+d['tail'][r]
            assert len(cols)%5==r
            direct(cols,m)
            words.add(tuple(map(tuple,cols)))
        assert len(words)==5
    print('Graph',m,'25 physical witnesses checked, including 20 one-block insertions')

for m in [9,11,12]:audit(m)
words=[(int(a),tuple(map(int,w))) for a,row in re.findall(r'^([0-4])&(\d{6}&\d{6}&\d{6}&\d{6})\\',tex,re.M) for w in row.split('&')]
assert len(words)==20 and len({w for a,w in words})==20
pairs=Counter()
for (a,u),(b,v) in product(words,repeat=2):
    if any((i-j)%3 for i,j in zip(u,v)):continue
    if any(sum(i%3 for i in u[k-1:k+2])+u[k]//3+v[k]//3!=2 for k in range(1,5)):continue
    assert (a+b)%5==3
    pairs[a,b]+=1
assert pairs=={(a,(3-a)%5):4 for a in range(5)}
print('Physical meeting rule on all 400 ordered pairs:',sorted(pairs.items()))
print('All direct checks passed.')
