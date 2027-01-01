import json
from pathlib import Path
data=json.loads(Path('rows-v4.json').read_text())
def tree(xs):
    if len(xs)==1:return hex(xs[0][1])
    i=len(xs)//2
    return f'(if k < {xs[i][0]} then {tree(xs[:i])} else {tree(xs[i:])})'
def pack(seq): return sum(x<<(32*i) for i,x in enumerate(seq))
with open('Words6.lean','w',encoding='utf8') as f:
    print('import Packed\nnamespace Grid.Encoding.W6\nset_option maxRecDepth 4096\nset_option maxHeartbeats 8000000',file=f)
    print('def unit : Nat :=',hex(pack([1]*117)),file=f)
    for name in ['src','dst']:
        items=[]
        for k,row in zip(data['keys'],zip(*data['rows'])):
            w=sum((k//243//p)%3 for p in [81,27,9,3,1])
            x=pack(512+(a if b else 511) for a,b in row[:-1]) if name=='src' else pack(511-(a-w if b else 510) for a,b in row[1:])
            items.append((k,x))
        for j in range(15):
            print(f'def {name}{j} (k : Nat) : Nat :=',tree([(k,v) for k,v in items if k//4096==j]),file=f)
        print(f'def {name} (k : Nat) : Nat :=',file=f)
        for j in range(14): print(f'  if k < {(j+1)*4096} then {name}{j} k else',file=f)
        print(f'  {name}14 k',file=f)
    print('end Grid.Encoding.W6',file=f)
