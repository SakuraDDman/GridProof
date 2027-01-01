"""Check the fixed-excess decomposition from scratch. No external packages."""
from itertools import product
from collections import Counter
C=list(product(range(3),repeat=5))
Z=C[0]
B=[C[i] for i in (4,90,91,28,30,84,91,10,108,7,108,10,91,84,30,28,91,90,4,135)]
K={(B[i],B[(i+1)%20]):i for i in range(20)}
H=[0,7,4,1,-2,5,2,-1,6,3]*2
def q(b): return 10*sum(b)-23
def check(x):
    if not x: raise AssertionError()
check(len(K)==20 and all(B[i][::-1]==B[(i+10)%20] and H[(i+1)%20]-H[i]==q(B[(i+2)%20]) for i in range(20)))
def label(a,b):
    d=tuple(max(0,2-x-y-l-r) for x,y,l,r in zip(a,b,(0,)+b,b[1:]+(0,)))
    return (b,d,K.get((a,b),-1))
S=sorted({label(a,b) for a in C for b in C})
I={s:i for i,s in enumerate(S)}
N=len(S)
core=[i for i,(_,_,j) in enumerate(S) if j>=0]
T=[i for i,(_,d,_) in enumerate(S) if d==Z]
check(len(core)==20 and set(core).isdisjoint(T))
# Delete the twenty normal edges. All other edges pay one unit in
# the potential test, including edges from or to a marked vertex.
E=[[] for s in S]
for u,(b,d,j) in enumerate(S):
    for c in product(*(range(x,3) for x in d)):
        v=I[label(b,c)]
        if j>=0 and c==B[(j+2)%20]:
            check(S[v][2]==(j+1)%20)
        else: E[u].append((v,q(c)))
check(sum(map(len,E))==163588-20)
def potential():
    h=[0]*N
    for step in range(N):
        old=h.copy()
        for i,row in enumerate(E):
            for j,w in row:
                h[j]=min(h[j],h[i]+5*w-1)
        if h==old: return h
    raise AssertionError('no potential')
h=potential()
check(all(h[j]-h[i]<=5*w-1 for i,row in enumerate(E) for j,w in row))
print('vertices, nonregular edges, potential range',N,sum(map(len,E)),min(h),max(h))
# Explore a path until first hitting K, retaining every possible stop at T.
# At each node retain only min and min+1, since any further extension
# is available to a cheaper prefix at the very same vertex.
def pieces(entry):
    start=Counter()
    if entry:
        for b in C: start[I[label(Z,b)],q(b)]+=1
    else:
        for i in core:
            j=S[i][2]
            if j<10:
                for v,w in E[i]: start[v,H[j]+w]+=1
    inf=10**9
    dist=[inf]*N
    for i,x in start: dist[i]=min(dist[i],x)
    for step in range(N):
        old=dist.copy()
        for i,row in enumerate(E):
            if S[i][2]>=0 or dist[i]==inf: continue
            for j,w in row: dist[j]=min(dist[j],dist[i]+w)
        if old==dist: break
    else: raise AssertionError()
    for i,row in enumerate(E):
        if S[i][2]<0 and dist[i]<inf:
            check(all(dist[j]<=dist[i]+w for j,w in row))
    hit,stop=Counter(),Counter()
    while start:
        nxt=Counter()
        for (i,x),m in start.items():
            if x>dist[i]+1: continue
            _,d,j=S[i]
            if j>=0: hit[x-H[j]]+=m
            else:
                if d==Z: stop[x]+=m
                for v,w in E[i]:
                    if x+w<=dist[v]+1: nxt[v,x+w]+=m
        start=nxt
    def first(c):
        p=min(c)
        return p,c[p],c[p+1]
    return first(hit),first(stop)
P,U=pieces(True)
D,X=pieces(False)
print('minimum, multiplicity, next multiplicity',dict(P=P,D=D,X=X,avoid=U))
check(U==(11,4,2))
check((P,D,X)==((6,2,8),(2,1,0),(11,1,4)))
def slack(entry):
    # Length is the number of actual columns read.
    inf=10**9
    a=[inf]*N
    if entry:
        for b in C:
            i=I[label(Z,b)]
            a[i]=5*q(b)-1
    else:
        for u in core:
            for v,w in E[u]:
                a[v]=min(a[v],5*(H[S[u][2]]+w)-1)
    for _ in range(N):
        prev=a.copy()
        for u,row in enumerate(E):
            if S[u][2]<0 and a[u]!=inf:
                for v,w in row: a[v]=min(a[v],a[u]+5*w-1)
        if prev==a: break
    else: raise AssertionError()
    return min(a[v]-5*H[S[v][2]] for v in core),min(a[v] for v in T)
print('slack P,U,D,X',*slack(True),*slack(False))
check((slack(True),slack(False))==((26,52),(7,53)))
check(all(all(x>=y for x,y in zip(B[(j+2)%20],d)) for _,d,j in S if j>=0))
def avoid(limit):
    inf=10**9
    cost=[inf]*N
    ways=[0]*N
    for b in C:
        u=I[label(Z,b)]
        cost[u]=q(b)
        ways[u]=1
    rows=[]
    for n in range(1,limit+1):
        e=min(cost[u] for u in T)
        rows.append((e,n,sum(ways[u] for u in T if cost[u]==e),5*e-n))
        c=[inf]*N
        f=[0]*N
        for u,row in enumerate(E):
            if not ways[u]: continue
            for v,w in row:
                if S[v][2]>=0: continue
                x=cost[u]+w
                if x<c[v]: c[v],f[v]=x,ways[u]
                elif x==c[v]: f[v]+=ways[u]
        cost,ways=c,f
    return rows
R=avoid(48)
for e,m in enumerate([31,34,72,82,171,198,410,478,987,1154],17):
    n=3*e-30
    check(R[n-1][:3]==(e,n,m))
print('Avoiding counts at all ten last exceptions checked.')
# Minimum slack over pieces of at least a prescribed length.
def long_slack(entry,length):
    inf=10**9
    a=[inf]*N
    if entry:
        for b in C: a[I[label(Z,b)]]=5*q(b)-1
    else:
        for u in core:
            for v,w in E[u]: a[v]=min(a[v],5*(H[S[u][2]]+w)-1)
    for _ in range(1,length):
        b=[inf]*N
        for u,row in enumerate(E):
            if S[u][2]<0 and a[u]<inf:
                for v,w in row:
                    x=a[u]+5*w-1
                    if x<b[v]: b[v]=x
        a=b
    for _ in range(N):
        old=a.copy()
        for u,row in enumerate(E):
            if S[u][2]<0 and a[u]<inf:
                for v,w in row:
                    x=a[u]+5*w-1
                    if x<a[v]: a[v]=x
        if old==a: break
    else: raise AssertionError()
    return min(a[v]-5*H[S[v][2]] for v in core),min(a[v] for v in T)
bounds=long_slack(True,49)[1],long_slack(True,25)[0],long_slack(False,24)[1]
print('long U,P,X slack',bounds)
check(all(x>=y for x,y in zip(bounds,(84,32,59))))
loop=[171,10,28,111,3,118,1,120,3,109,10,90,85,27,40,81,94,27,31,84,90,11,108,6,108,11,90,84,31,27,94,81,40,27,85,90,10,109,3,120,1,118,3,111,28,10,171,4,54,4]
def follow(u,word):
    for x in word:
        b,d,j=S[u]
        check(j<0 and all(y>=z for y,z in zip(C[x],d)))
        u=I[label(b,C[x])]
    check(S[u][2]<0)
    return u
base=follow(I[label(Z,C[55])],[4])
tail=loop[:23]+[87]
check(len(loop)==50 and follow(base,loop)==base and follow(base,tail) in T)
check(sum(q(C[x]) for x in loop)==10 and sum(q(C[x]) for x in [55,4]+tail)==22)
print('Infinite sharpness family checked.')
