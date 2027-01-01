"""Read the typeset data directly from Grid.tex, using only the standard library.
This checks the arithmetic of the paper. It does not generate the DP counts.
With arguments m n, also print A_m(n) at any positive width in the six tables.
"""
from pathlib import Path
from math import comb
import re
import sys

if not __debug__:
    raise RuntimeError('Run without -O')
tex = Path(__file__).with_name('Grid.tex').read_text(encoding='utf-8')
periods = {1:3, 2:2, 5:10, 7:11, 8:13, 10:26}
rows = {m:{} for m in periods}
initial = {m:[] for m in periods}
raw = {}
pattern = r'^(?:(\d+)&)?(\d+)&(\d+)&(\d+)&(\d+)&\\raggedright ([\d, ]+)\\tabularnewline'
for B,m,r,b,d,c in re.findall(pattern,tex,re.M):
    m,r,b,d = map(int,(m,r,b,d))
    c = tuple(map(int,c.split(',')))
    assert b>0 and b%periods[m]==r and d+1==len(c) and c[-1]>0
    assert r not in rows[m]
    rows[m][r] = (b,c)
    if m==10:
        raw[r] = int(B)
        assert int(B)>=b and (int(B)-b)%26==0
for m,block in re.findall(r'Initial counts for \\\(m=(\d+)\\\)(.*?)\\end{tabular}',tex,re.S):
    data = initial[int(m)]
    for n,line in re.findall(r'\\\(n=(\d+)\\\)&([\d&]+)\\\\',block):
        assert int(n)==1+len(data)
        data.extend(map(int,line.split('&')))

def tail(m,n):
    b,c = rows[m][n%periods[m]]
    t = (n-b)//periods[m]
    binom,total = 1,0
    for i,coef in enumerate(c):
        total += coef*binom
        binom = binom*(t-i)//(i+1)
    return total

def count(m,n):
    if m not in periods or n<1:
        raise ValueError('Use height 1, 2, 5, 7, 8 or 10 and a positive width')
    return initial[m][n-1] if n<=len(initial[m]) else tail(m,n)

for m,p in periods.items():
    assert sorted(rows[m])==list(range(p))
    assert max(b for b,c in rows[m].values())-p==len(initial[m])
    for n,a in enumerate(initial[m],1):
        b,_ = rows[m][n%p]
        if n>=b:
            assert a==tail(m,n)
        if n==b-p:
            assert a!=tail(m,n)
    for n in periods:
        assert count(m,n)==count(n,m)

# The six gaps are computed from the printed unrefined bases.
assert max(raw.values())==132
assert max(len(c) for b,c in rows[10].values())==5
gaps = [n for n in range(81,107) if n<raw[n%26]]
assert len(gaps)==6
header = r'\(a_5\)&\(D\)\\\midrule'
block = tex.split(header)[1].split(r'\bottomrule')[0]
table = [list(map(int,line.split('&'))) for line in re.findall(r'^([\d&-]+)\\\\',block,re.M)]
assert [line[0] for line in table]==gaps+[80]
for n,*a,D in table:
    assert a==[count(10,n+26*i) for i in range(6)]
    assert n==80 or n+26==raw[n%26]
    assert sum((-1)**(5-i)*comb(5,i)*v for i,v in enumerate(a))==D
    assert D==tail(10,n)-a[0]==(-512 if n==80 else 0)
def tiny():
    """Count boards directly, without column states, on at most 12 cells."""
    from itertools import product
    pairs = [(m,n) for m in periods for n in range(1,12//m+1)]
    for m,n in pairs:
        sites = range(m*n)
        adj = [[k for k in sites if abs(j//n-k//n)+abs(j%n-k%n)<=1] for j in sites]
        opt,total = 2*m*n+1,0
        for board in product(range(3),repeat=m*n):
            w = sum(board)
            if w<=opt and all(sum(board[k] for k in block)>=2 for block in adj):
                if w<opt:
                    opt,total = w,0
                total += 1
        assert count(m,n)==total, (m,n)
    print(len(pairs),'small rectangles passed by direct enumeration.')

def main():
    if sys.argv[1:]==['--tiny']:
        return tiny()
    if len(sys.argv)==3:
        print(count(int(sys.argv[1]),int(sys.argv[2])))
        return
    if len(sys.argv)!=1:
        raise SystemExit('Usage: python PaperCheck.py [m n | --tiny]')
    print('Paper arithmetic OK. 65 rows, 198 initial counts, transpose and seven fifth differences.')
    print('n     actual      tail  difference')
    for n,*a,D in table:
        print(f'{n:3} {a[0]:9} {tail(10,n):9} {D:11}')

if __name__=='__main__':
    main()
