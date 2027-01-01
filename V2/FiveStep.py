"""Exact finite inputs to the five-step argument. Standard library only.
The graph check uses no spectral vectors, walk-count tables or block families.
read(name) reads authenticated literals from the local companion."""
from collections import Counter
from itertools import permutations
import ast, re
import json
from pathlib import Path

if not __debug__:
    raise RuntimeError('Run without -O')
inputs={}

def decompose(adj, m):
    # Positive lengths move forward one phase. Determine components by
    # reachability, then check closure and all the arcs, including wrap.
    n=len(adj)
    assert all(row and len(row)==len(set(row)) for row in adj)
    assert all(0<=j<n for row in adj for j in row)
    seen=set()
    types=[]
    roots={}
    target={1:((1,),),2:((2,1),(1,0)),
            4:((4,2,2,1),(2,0,1,0),(2,1,0,0),(1,0,0,0))}
    for root in range(n):
        if root in seen: continue
        phase={root:0}
        queue=[root]
        for i in queue:
            for j in adj[i]:
                a=(phase[i]+1)%5
                if j not in phase:
                    phase[j]=a
                    queue.append(j)
                assert phase[j]==a
        comp=set(queue)
        assert not (comp & seen)
        seen.update(comp)
        back={root}
        for _ in queue:
            back.update(i for i in comp if set(adj[i]) & back)
        assert back==comp
        k=len(comp)//5
        types.append(k)
        choices=[]
        for a in range(5):
            level=sorted(i for i in comp if phase[i]==a)
            assert len(level)==k
            counts={}
            for i in level:
                ends=[i]
                for _ in range(5):
                    ends=[j for u in ends for j in adj[u]]
                assert set(ends)<=set(level)
                counts[i]=Counter(ends)
            for order in permutations(level):
                mat=tuple(tuple(counts[i][j] for j in order) for i in order)
                if mat==target[k]: choices.append(order)
        assert choices
        if m in (11,12):
            for order in choices:
                if k==4: roots[order[0]]=order
    assert sorted(types)==([1]*4+[2]*4 if m==9 else [1]*2+[2]*2+[4]*3)
    print(f'Graph {m}: {n} states, {sum(map(len,adj))} arcs; five-step types {sorted(types)}')
    return roots

def core(m,read,state,advance,charge):
    data=read('SmallGraph'+str(m))
    def field(key):
        return ast.literal_eval(re.search(r'^  '+key+r' := fun i => (.+)\.getD i\.val ',data,re.M)[1])
    nodes={}
    for k,s in re.findall(r'^def st(\d+) .*?stateOf (.*)$',data,re.M):
        a,b=[ast.literal_eval(lit) for lit in re.findall(r'(\[[0-2,]+\]) : List',s)]
        assert len(a)==len(b)==m
        nodes[int(k)]=state(a,b)
    ref=re.search(r'^  st := fun i => (.+)\.getD i\.val ',data,re.M)[1]
    assert list(map(int,re.findall(r'st(\d+)',ref)))==list(range(90))
    score,rev=field('score'),field('revScore')
    assert len(set(nodes.values()))==len(nodes)==len(score)==len(rev)==90
    adj=[[] for _ in nodes]
    for i,(b,g) in nodes.items():
        assert rev[i]+64*charge(b)+score[i]>960
        for j,(c,h) in nodes.items():
            if all(x<=y for x,y in zip(g,c)) and state(b,c)==nodes[j]:
                cost=64*charge(c)+score[j]-score[i]
                assert cost>=0
                if cost==0:adj[i].append(j)
    assert sum(map(len,adj))==120
    roots=decompose(adj,m)
    start,path,order,lens,charges=(
        (40,[40,71,16,89,1,40],(89,88,62,61),[10,26,22,18,9],[20,16,17,18,19])
        if m==11 else
        (1,[1,77,49,28,60,1],(77,76,33,32),[10,21,12,28,19],[20,19,18,17,16]))
    assert roots[order[0]]==order and order[0] in path
    assert all(j in adj[i] for i,j in zip(path,path[1:]))
    data=read('SmallData'+str(m))
    cols={name:tuple(ast.literal_eval(lit)) for name,lit in re.findall(r'def (c\d+) : Col \d+ := fun i => \((\[.*?\]) : List',data)}
    def words(key):
        a=re.search(r'^  '+key+r' := fun i => (.+)\.getD i\.val ',data,re.M)[1]
        return ast.literal_eval(re.sub(r'c\d+',lambda t:str(cols[t[0]]),a))
    z=(0,)*m
    lead,tail=words('lead'),words('tail')
    assert len(lead)==len(tail)==5
    for r,(a,b) in enumerate(zip(lead,tail)):
        assert all(len(c)==m and set(c)<={0,1,2} for c in a+b)
        assert advance((z,z),a)==nodes[start] and advance(nodes[start],b)[1]==z
        assert len(a)+len(b)==lens[r] and lens[r]%5==r
        assert sum(map(charge,a+b))==charges[r]<=20
    print(f'Core {m}: all 8100 pairs checked, order {order}, connectors {path}, five end pairs verified')
    inputs[str(m)]={'states':[nodes[i] for i in range(90)],'score':score,
                    'reverse':rev,'lead':lead,'tail':tail}
    return (order,path,lens,charges)

def compact():
    root=Path(__file__).resolve().parent
    tables=json.loads((root/'GraphInputs.json').read_text(encoding='utf8'))
    tex=(root/'Grid.tex').read_text(encoding='utf8')
    def need(b):
        return [max(0,2-sum(b[max(i-1,0):i+2])) for i in range(len(b))]
    def step(b,c):
        return [c,[max(0,x-y) for x,y in zip(need(c),b,strict=True)]]
    def charge(c):
        return 5*sum(c)-2*len(c)-2
    def follow(st,words):
        for c in words:
            assert len(c)==m and set(c)<={0,1,2}
            assert all(x<=y for x,y in zip(st[1],c,strict=True))
            st=step(st[0],c)
        return st
    for m in (9,11,12):
        data=tables[str(m)]
        states=data['states']
        assert len(states)==(60 if m==9 else 90)
        assert len({tuple(b+g) for b,g in states})==len(states)
        for b,g in states:
            assert len(b)==len(g)==m and set(b+g)<={0,1,2}
            assert all(x<=y for x,y in zip(g,need(b)))
        if m==9:
            adj=data['adj']
            assert len(adj)==60 and sum(map(len,adj))==68
            for i,(b,g) in enumerate(states):
                for j in adj[i]:
                    c=states[j][0]
                    assert all(g[k]<=c[k] for k in range(8))
                    assert states[j]==step(b,c)
            decompose(adj,m)
            continue
        score=data['score']
        adj=[[] for _ in states]
        for i,(b,g) in enumerate(states):
            assert data['reverse'][i]+64*charge(b)+score[i]>960
            for j,(c,h) in enumerate(states):
                if all(x<=y for x,y in zip(g,c)) and step(b,c)==states[j]:
                    loss=64*charge(c)+score[j]-score[i]
                    assert loss>=0
                    if loss==0:adj[i].append(j)
        assert sum(map(len,adj))==120
        roots=decompose(adj,m)
        row=next(line for line in tex.splitlines() if line.startswith(str(m)+'&') and r'&\(' in line and line.count('&')==3)
        start=int(row.split('&')[1])
        order,path=[tuple(map(int,s.split(','))) for s in re.findall(r'\(([\d,]+)',row)]
        assert len(path)==6 and start==path[0]==path[-1]
        assert order==roots[order[0]] and order[0] in path
        assert all(j in adj[i] for i,j in zip(path,path[1:]))
        z=[0]*m
        lengths,charges=[],[]
        assert len(data['lead'])==len(data['tail'])==5
        for r,(a,b) in enumerate(zip(data['lead'],data['tail'])):
            assert follow([z,z],a)==states[start] and follow(states[start],b)[1]==z
            lengths.append(len(a)+len(b))
            charges.append(sum(map(charge,a+b)))
            assert lengths[-1]%5==r and lengths[-1]+5<=33 and charges[-1]<=20
        assert str(m)+'&'+str(tuple(lengths)).replace(' ','')+'&'+str(tuple(charges)).replace(' ','') in tex
    lines=re.findall(r'^([0-4])&(\d{6}&\d{6}&\d{6}&\d{6})\\',tex,re.M)
    assert [a for a,_ in lines]==list('01234')
    for a,row in lines:
        for word in row.split('&'):
            assert word[0]==word[5]
            x=[int(v)%3 for v in word[:5]]
            y=[int(v)//3 for v in word[:5]]
            assert sum(x)==sum(y)==2
            X,Y=[sum(k*t for k,t in enumerate(z)) for z in (x,y)]
            assert any((X-s*(int(a)+1))%5==(Y-s*int(a))%5==0 for s in (1,-1))
    print('Circuits, end pairs, charges and the 20 moment identities passed.')

if __name__=='__main__':
    compact()
