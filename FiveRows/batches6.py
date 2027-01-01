from check_incoming import predecessors
import json
from pathlib import Path
keys=json.loads(Path('rows-v4.json').read_text())['keys']
for name,fn in [('Meta6','metaOK'),('Edges6','check')]:
    groups=[[]]
    size=0
    for k in keys:
        n=1 if fn=='metaOK' else (len(list(predecessors(k)))+20 if k>=243 else 0)
        if size+n>(32 if fn=='metaOK' else 2400):
            groups.append([])
            size=0
        groups[-1].append(k)
        size+=n
    with open(name+'.lean','w',encoding='utf8') as f:
        def out(x): print(x,file=f)
        out(f"""import Checks6
namespace Grid.Encoding.W6.{name}
set_option maxHeartbeats 64000000
set_option maxRecDepth 32768
def test (k : Nat) := {fn if fn=='metaOK' else 'if k < 243 then true else check'} k""".replace('then true else check k','then true else check k'))
        for i,g in enumerate(groups):
            out(f'def l{i} : List Nat := {g}')
            out(f'theorem t{i} : l{i}.all test = true := by decide +kernel')
        out("""theorem join {l r : List Nat} (a : l.all test = true) (b : r.all test = true) :
    (l ++ r).all test = true := by rw [List.all_append,a,b]; rfl""")
        def tree(i,j,t):
            if i+1==j:return t+str(i)
            m=(i+j)//2
            a,b=tree(i,m,t),tree(m,j,t)
            return f'({a} ++ {b})' if t=='l' else f'(join {a} {b})'
        out('def listed := '+tree(0,len(groups),'l'))
        out("""theorem cover : listed = (List.range 243).flatMap group := by
  apply eq_of_beq
  decide +kernel
theorem verifiedAll (k : Nat) (hk : k ∈ keys) : test k = true := by
  have h : listed.all test = true := """+tree(0,len(groups),'t')+"""
  rw [cover] at h
  obtain ⟨s,rfl⟩ := (keys_spec _).mp hk
  exact List.all_eq_true.mp h _ (List.mem_flatMap.mpr ⟨_,List.mem_range.mpr
    (encode_lt (lastCol s)),covers_key s⟩)
#print axioms verifiedAll
end Grid.Encoding.W6."""+name)
