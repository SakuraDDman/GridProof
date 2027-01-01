"""Export canonical numeric DP rows for Grid.Encoding.from_table. Runtime only."""
from pathlib import Path
from itertools import product
import json, math

def encode(col):
    return sum(x*w for x,w in zip(col,(81,27,9,3,1)))

def build():
    cols=list(product(range(3), repeat=5))
    caps=[tuple(max(0,2-sum(b[max(0,i-1):i+2])) for i in range(5)) for b in cols]
    keys=[243*b+encode(d) for b,c in enumerate(caps)
          for d in product(*(range(x+1) for x in c))]
    ix={k:i for i,k in enumerate(keys)}
    assert keys==sorted(ix) and len(ix)==1595
    pred=[[] for _ in keys]
    for i,k in enumerate(keys):
        b,d=divmod(k,243)
        for c in product(*(range(v,3) for v in cols[d])):
            x=encode(c)
            r=encode(max(0,y-z) for y,z in zip(caps[x],cols[b]))
            pred[ix[243*x+r]].append(i)
    assert sum(map(len,pred))==161572
    weights=[sum(cols[k//243]) for k in keys]
    end=[i for i,k in enumerate(keys) if k%243==0]
    def merge(row,ids,w):
        best=count=0
        for i in ids:
            a,b=row[i]
            if b and (not count or a<best):
                best,count=a,b
            elif b and a==best:
                count+=b
        return (best+w,count) if count else (0,0)
    rows=[None,[(weights[i],1) if k%243==encode(caps[k//243]) else (0,0)
                for i,k in enumerate(keys)]]
    for n in range(2,119):
        rows.append([merge(rows[-1],p,w) for p,w in zip(pred,weights)])
    sample=json.loads(Path('results.json').read_text())['count']
    for n in range(1,118):
        assert merge(rows[n],end,0)[1]==sample[n-1],n
    for i in range(len(keys)):
        assert rows[40][i][0]==rows[30][i][0]+23
        assert sum((-1)**(5-j)*math.comb(5,j)*rows[68+10*j][i][1] for j in range(6))==0
    return dict(keys=keys,rows=rows[1:])

if __name__=='__main__':
    import sys
    p=Path('rows-v4.json')
    raw=(json.dumps(build(),separators=(',',':'))+'\n').encode()
    if '--check' in sys.argv:
        if raw!=p.read_bytes(): raise ValueError('DP table mismatch')
    else:
        p.write_bytes(raw)
    print('118 rows x 1595 keys, drift, fifth differences and 117 counts checked at runtime.')
