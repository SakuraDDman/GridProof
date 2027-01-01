from pathlib import Path
import json
data=json.loads(Path('rows-v4.json').read_text())
def tree(items):
    if not items:return '0'
    if len(items)==1:return hex(items[0][1])
    i=len(items)//2
    return f'(if k < {items[i][0]} then {tree(items[:i])} else {tree(items[i:])})'
items=[]
for k,row in zip(data['keys'],zip(*data['rows'])):
    assert all(0<=a<512 and 0<=b<2**23 for a,b in row)
    items.append((k,sum((a+512*b)<<(32*i) for i,(a,b) in enumerate(row))))
with open('Packed.lean','w',encoding='utf8') as f:
    print('import Numeric\nnamespace Grid.Encoding\nset_option maxRecDepth 4096\nset_option maxHeartbeats 8000000',file=f)
    for j in range(15):
        print(f'def block{j} (k : Nat) : Nat :=',tree([(k,v) for k,v in items if k//4096==j]),file=f)
    print('def packed (k : Nat) : Nat :=',file=f)
    for j in range(14):print(f'  if k < {(j+1)*4096} then block{j} k else',file=f)
    print('  block14 k',file=f)
    print("""def cert : Table := fun n k =>
  let x := (packed k >>> (32*(n-1))) % 4294967296
  (Int.ofNat (x%512),Int.ofNat (x/512))
end Grid.Encoding""",file=f)
