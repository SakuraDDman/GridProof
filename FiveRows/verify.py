"""Independent exact DP, Python 3.10+. Run in m2 with python -B verify.py."""
from itertools import product
from collections import Counter, defaultdict
from math import comb
import json
from pathlib import Path

def check(test):
    if not test:
        raise AssertionError()

C=list(product(range(3),repeat=5))
Z=C[0]
def state(a,b):
    return b,tuple(max(0,2-a[i]-sum(b[max(0,i-1):i+2])) for i in range(5))
def rep(s):
    b,d=s
    return min(s,(b[::-1],d[::-1]))

# Store totals over a reflection orbit. Each representative has exactly
# the same outgoing multiplicities to target orbits as its reflection.
S=sorted({rep(state(a,b)) for a in C for b in C})
idx={s:i for i,s in enumerate(S)}
E=[]
for b,d in S:
    edges=Counter((idx[rep(state(b,c))],sum(c)) for c in product(*(range(x,3) for x in d)))
    E.append([(t,w,m) for (t,w),m in edges.items()])
T=[i for i,(b,d) in enumerate(S) if d==Z]
def solve(N):
    inf=10*N+1
    V=[[inf]*len(S)]
    F=[[0]*len(S)]
    for b in C:
        i=idx[rep(state(Z,b))]
        V[0][i]=sum(b)
        F[0][i]+=1
    A=[0]
    W=[0]
    for n in range(1,N+1):
        v,f=V[-1],F[-1]
        if n>1:
            u,g=[inf]*len(S),[0]*len(S)
            for i,edges in enumerate(E):
                if not f[i]: continue
                for j,w,m in edges:
                    x=v[i]+w
                    if x<u[j]:
                        u[j],g[j]=x,f[i]*m
                    elif x==u[j]:
                        g[j]+=f[i]*m
            v,f=u,g
            V.append(v)
            F.append(f)
        W.append(min(v[i] for i in T))
        A.append(sum(f[i] for i in T if v[i]==W[n]))
    return [None]+V,[None]+F,W,A

def diff(a,n,k):
    return sum((-1)**(k-i)*comb(k,i)*a[n+10*i] for i in range(k+1))

def run():
    V,F,W,A=solve(158)
    h=next(n for n in range(1,149) if all(x+23==y for x,y in zip(V[n],V[n+10])))
    q=next(n for n in range(h,109) if all(diff(row,0,5)==0 for row in zip(*F[n:n+51])))
    check(all(W[n]==(23*n+26)//10-int(n in (2,3,5,6,8,9,12,15,18)) for n in range(1,159)))
    check(h==30 and q==68 and all(min(F[n])>0 for n in range(30,41)))
    data=[]
    for r in range(10):
        last=max([n for n in range(1,q) if n%10==r and diff(A,n,5)] or [r-10 if r else 0])
        b=last+10
        co=[diff(A,b,k) for k in range(5)]
        check(all(A[n]==sum(c*comb((n-b)//10,k) for k,c in enumerate(co)) for n in range(b,159,10)))
        data.append([r,b,co,diff(A,last,5) if last>0 else None])
    print(len(S),sum(map(len,E)),h,q)
    print(data)
    print(A[1:16],A[48],A[-5:])
    return dict(states=len(S),cost_start=h,vector_start=q,rows=data,weight=W[1:],count=A[1:])

if __name__=='__main__':
    result=run()
    Path(__file__).with_name('results.json').write_text(json.dumps(result,indent=1)+'\n',encoding='utf8')
