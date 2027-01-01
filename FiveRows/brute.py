"""Direct checks without boundary states or column encoding."""
from itertools import product
for n in [1,2]:
    cells=list(product(range(5),range(n)))
    windows=[[j for j,(x,y) in enumerate(cells) if abs(x-a)+abs(y-b)<=1] for a,b in cells]
    best,m=100,0
    for f in product(range(3),repeat=5*n):
        w=sum(f)
        if w<=best and all(sum(f[j] for j in W)>=2 for W in windows):
            if w<best: best,m=w,0
            m+=1
    print(n,best,m)
    if (best,m)!=[(4,6),(6,7)][n-1]: raise AssertionError()
