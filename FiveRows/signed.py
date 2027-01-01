"""Signed boundary certificate. Run python -B signed.py, no input files.

The proof and the dependence on the piece bounds are given in SHARP.md.
Only exact integers are used. State (u,w,g) tracks vertex, slack and total
reverse length after m actual column reads, with net width m-g.
"""
from collections import Counter
from functools import lru_cache
from itertools import product
from math import comb

MAX_SLACK = 92
MAX_REVERSE = MAX_SLACK - (26 + 53)
START, STEP, ORDER = 64, 25, 3
ANCHORS = [76, 79, 82, 85, 88]
LAST = max(ANCHORS) + (ORDER-1)*STEP + MAX_REVERSE
B = [4,90,91,28,30,84,91,10,108,7,108,10,91,84,30,28,91,90,4,135]
H = [0,7,4,1,-2,5,2,-1,6,3]*2
C = list(product(range(3), repeat=5))
q = [10*sum(c)-23 for c in C]
mark = {(B[i-1],B[i]):(i-1)%20 for i in range(20)}


def check(ok):
    if not ok:
        raise AssertionError("signed certificate failed")


def vertex(a,b):
    r = (0,)+C[b]+(0,)
    need = tuple(max(0, 2-C[a][i]-sum(r[i:i+3])) for i in range(5))
    return b, need, mark.get((a,b),-1)


def graph():
    columns = range(len(C))
    pair = [[vertex(a,b) for b in columns] for a in columns]
    states = sorted(set().union(*map(set,pair)))
    index = {s:i for i,s in enumerate(states)}
    first = [(index[pair[0][b]],5*q[b]-1) for b in columns]
    sinks = {u for u,(_,need,_) in enumerate(states) if max(need)==0}
    core = {i:u for u,(_,_,i) in enumerate(states) if i>=0}
    check(len(states)==1615 and len(core)==20)
    check(set(core.values()).isdisjoint(sinks | {u for u,_ in first}))
    raw = [[] for _ in states]
    for u,(b,need,i) in enumerate(states):
        for c in columns:
            if any(x<y for x,y in zip(C[c],need)):
                continue
            if i>=0 and c==B[(i+2)%20]:
                continue
            raw[u].append((index[pair[b][c]],5*q[c]-1,0))
    check(sum(map(len,raw))==163568)
    # A marked vertex must take one negative-length run and then an
    # ordinary nonregular edge, including the possibility of a new hit.
    edges = raw.copy()
    for i,u in core.items():
        edges[u] = []
        for t in range(1,MAX_REVERSE+1):
            j = (i-t)%20
            for v,w,_ in raw[core[j]]:
                edges[u].append((v,w+5*(H[j]-H[i])+t,t))
    return first,sinks,edges


def lower_bound(sinks,edges):
    # Only the final inequalities matter, so the initial cap is arbitrary.
    d = [0 if u in sinks else 10**7 for u in range(len(edges))]
    for _ in range(len(edges)):
        old = d.copy()
        for u,row in enumerate(edges):
            for v,w,_ in row:
                d[u] = min(d[u],w+d[v])
        if d==old:
            break
    check(all(d[u]<=0 for u in sinks))
    check(all(d[u]<=w+d[v] for u,row in enumerate(edges) for v,w,_ in row))
    return d


def certificate():
    first,sinks,edges = graph()
    d = lower_bound(sinks,edges)

    @lru_cache(None)
    def advance(u,w,g):
        return [(v,w+a,g+t,-1 if t else 1) for v,a,t in edges[u]
                if g+t<=MAX_REVERSE and w+a+d[v]<=MAX_SLACK]

    f = Counter((u,w,0) for u,w in first if w+d[u]<=MAX_SLACK)
    delta = Counter()
    sample = []
    for m in range(1,LAST+1):
        if START<=m<=START+ORDER*STEP and (m-START)%STEP==0:
            sample.append(f)
        nxt = Counter()
        for (u,w,g),x in f.items():
            if u in sinks and w<=MAX_SLACK:
                delta[m-g,w] += x
            if x:
                for v,b,h,sign in advance(u,w,g):
                    nxt[v,b,h] += sign*x
        f = nxt
    check(len(sample)==4)
    check(all(-sample[0][s]+3*sample[1][s]-3*sample[2][s]+sample[3][s]==0
              for s in set().union(*sample)))
    print("Signed vector third difference vanishes at 64, step 25.")
    return delta


def verify():
    delta = certificate()
    small = [4,2,7,6,14,14,31,34,72,82,171,198,410,478,987,1154,
             2388,2794,5897,6986,15796]
    for e,z in enumerate(small,11):
        b = 3*e-30
        check(delta[b,5*e-b]==z)
    # For small e, widths later than b have smaller slack. The table
    # covers every n with 52<=5e-n<5e-b for e<=31.
    for e in range(11,32):
        for n in range(3*e-30+10,5*e-52+1,10):
            check(n+MAX_REVERSE<=LAST and delta[n,5*e-n]==0)
    print("Sharp last widths 3e-30 checked for 11 <= e <= 31.")
    check(all(delta[n,w]==0 for n in range(START,START+ORDER*STEP)
              for w in range(52,84)))
    print("All slack 52..83 terminal differences vanish at widths 64..138.")
    for r,(b,coeff) in enumerate(zip(ANCHORS,[(8,0,0),(8,0,0),(202,48,0),
                                               (324,64,0),(3122,1476,288)])):
        w = 5*(32+r)-b
        for t in range(3):
            check(b+STEP*t+MAX_REVERSE<=LAST)
            check(delta[b+STEP*t,w]==sum(a*comb(t,i) for i,a in enumerate(coeff)))
        print("r",r,"slack",w,"Newton coefficients",coeff)


if __name__ == "__main__":
    verify()
