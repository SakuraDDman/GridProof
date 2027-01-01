"""Test and export fixed levels independently of the core decomposition."""
from math import comb
from verify import S,E,C,T,Z,idx,rep,state,diff,check
import json
from pathlib import Path
from argparse import ArgumentParser
parser=ArgumentParser()
parser.add_argument('--levels', type=int, default=3)
parser.add_argument('--export',action='store_true',help='write levels.json next to this program')
args=parser.parse_args()
levels=args.levels
check(levels>=1)
N=max(159,38+100*levels)
inf=10*N+1
v=[inf]*len(S)
f=[[0]*levels for _ in S]
for b in C:
    i=idx[rep(state(Z,b))]
    v[i]=sum(b)
    f[i][0]+=1
A=[[0] for _ in range(levels)]
for n in range(1,N+1):
    best=min(v[t] for t in T)
    for r in range(levels):
        A[r].append(sum(f[t][best+r-v[t]] for t in T if v[t]<=best+r))
    if n==N: break
    u=[inf]*len(S)
    for i,row in enumerate(E):
        for j,w,m in row:
            if v[i]+w<u[j]: u[j]=v[i]+w
    g=[[0]*levels for _ in S]
    for i,row in enumerate(E):
        for j,w,m in row:
            d=v[i]+w-u[j]
            if d<levels:
                for r in range(levels-d): g[j][d+r]+=m*f[i][r]
    v,f=u,g
check(A[0][1:159]==json.loads(Path(__file__).with_name('results.json').read_text())['count'])
upper={}
records=[]
for e in range(17,17+10*levels):
    k=(e-17)//2
    r=(e-17)//10
    last=3*e-30+10*max(0,(e-27)//5)
    b=last+10
    gap=diff(A[r],last,k+1)*(-1)**(k+1)
    if e<32:
        expected=[31,34,72,82,171,198,410,478,987,1154,2388,2794,5897,6986,15796][e-17]
    else:
        t,i=divmod(e-32,5)
        expected=[8,8,202+48*t,324+64*t,3122+1476*t+144*t*(t-1)][i]
    check(gap==expected)
    # Use every available complete window.
    L=list(range(b,N-10*k+1,10))
    check(L and all(diff(A[r],n,k)==(2 if e%2 else 16) for n in L))
    print(e,k,b,len(L),gap)

    eps=(e-17)%2
    shift,rem=divmod(b-11-3*eps-6*k,10)
    check(rem==0 and shift>0)
    # Translate forward differences at shift back to t=0 as polynomials.
    co=[diff(A[r],b,i) for i in range(k+1)]
    for n in range(b,N+1,10):
        check(sum(c*comb((n-b)//10,i) for i,c in enumerate(co))==A[r][n])
    records.append(dict(level=r,residue=b%10,base=b,coeff=co,earlier=A[r][b%10 or 10:b:10]))
    for row in range(k+1):
        z=sum((-1)**j*comb(shift+j-1,j)*co[k-row+j] for j in range(row+1))
        upper.setdefault((eps,row),[]).append(z)
        if row==1: check(z==(50+4*k if eps==0 else 90+54*k))
tested=0
for (eps,row),v in sorted(upper.items()):
    if len(v)<row+1: continue
    for _ in range(row): v=[b-a for a,b in zip(v,v[1:])]
    target=2**row*(2 if eps==0 else 16+11*row)
    check(v and all(a==target for a in v))
    tested+=len(v)
print('Upper diagonal differences verified:',tested,'windows, both parities, max order', (5*levels-1)//2)

if not args.export and levels<=7:
    existing=json.loads(Path(__file__).with_name('levels.json').read_text())
    check(records==existing[:len(records)])
if args.export:
    Path(__file__).with_name('levels.json').write_text(json.dumps(records,indent=1)+'\n',encoding='utf8')
