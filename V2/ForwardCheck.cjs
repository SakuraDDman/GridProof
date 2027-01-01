// Independent check for Sections 3-5. Only Node built-ins.
// The kernel enumerates legal insertions from the empty prefix. The dual
// calculation never guesses a return route or inverts a cell update.
'use strict'
const assert = require('node:assert/strict')
const fs = require('node:fs')
const path = require('node:path')
const reference = fs.readFileSync(path.join(__dirname,'expected.jsonl'),'utf8')
  .trim().split(/\r?\n/).map(JSON.parse)
// Rows of the finite-check table. [height, L, period, cost increment]
const inputs = [
  [1,3,3,2], [2,5,2,2], [3,15,4,6], [4,67,10,19], [5,30,10,23],
  [6,30,15,41], [7,24,11,34], [8,34,13,46], [9,38,3,12], [10,61,26,114]
]
// Fixed row positions in the integer, with pairs ordered by deficit first.
const value=[0,1,2,0,1,0], gap=[0,0,0,1,1,2], offset=[0,3,5]
const digit=(s,p)=>Math.floor(s/p)%6
function accepts(code) {
  while(code) {
    if(code%6>=3) return false
    code=Math.floor(code/6)
  }
  return true
}
// Each new edge is generated forward exactly once. Bucket by destination,
// using contiguous predecessor lists, with no filtering for cost here.
function layer(m,r,src,lookup) {
  const place=6**r, edge=new Int32Array(3*src.length).fill(-1)
  const buf=new Int32Array(Math.min(6**m,edge.length))
  let size=0, count=0
  for(let i=0;i<src.length;i++) {
    const s=src[i], d=digit(s,place), up=r===0?0:digit(s,place/6)
    for(let z=gap[d];z<=2;z++) {
      const newGap=Math.max(0,2-z-value[d]-value[up])
      const newUp=value[up]+offset[Math.max(0,gap[up]-z)]
      const dest=s+(z+offset[newGap]-d)*place+(r?(newUp-up)*(place/6):0)
      if(dest<0||dest>=lookup.length) throw Error('state code')
      if(!lookup[dest]) {buf[size]=dest;lookup[dest]=++size}
      edge[3*i+z]=dest
      count++
    }
  }
  const codes=buf.slice(0,size)
  if(r===m-1) codes.sort()
  for(let i=0;i<size;i++) lookup[codes[i]]=i
  const ptr=new Int32Array(size+1), from=new Int32Array(count)
  for(let k=0;k<edge.length;k++) if(edge[k]>=0) ptr[lookup[edge[k]]+1]++
  for(let i=1;i<=size;i++) ptr[i]+=ptr[i-1]
  const head=ptr.slice(0,size)
  for(let k=0;k<edge.length;k++) if(edge[k]>=0) from[head[lookup[edge[k]]]++]=k
  for(let i=0;i<size;i++) lookup[codes[i]]=0
  return {codes,ker:{ptr,from}}
}
function advance({ptr,from},D,F) {
  const cost=new Uint16Array(ptr.length-1)
  const counts=F?new Array(cost.length):null
  for(let j=0;j<cost.length;j++) {
    let best=65535, ways=0n
    for(let a=ptr[j];a<ptr[j+1];a++) {
      const k=from[a], i=Math.floor(k/3), t=D[i]+k%3
      if(t<best) {
        best=t
        if(F) ways=F[i]
      } else if(F && t===best) ways+=F[i]
    }
    if(best>=65535) throw Error('unreachable state or cost overflow')
    cost[j]=best
    if(F) counts[j]=ways
  }
  return [cost,counts]
}
function terminals(codes,D) {
  let best=Infinity, ids=[]
  for(let i=0;i<D.length;i++) if(D[i]<=best && accepts(codes[i])) {
    if(D[i]<best) {best=D[i];ids=[]}
    ids.push(i)
  }
  assert(ids.length>0)
  return ids
}
function kernels(m,L,p,h,needCounts) {
  let lookup=new Int32Array(6**m)
  let codes=Int32Array.of(0), D=Uint16Array.of(0), F=needCounts?[1n]:null
  let base, initial, baseCost=0
  const rec=[], costs=[], series=[], ends=[]
  function snapshot() {
    const save=new Uint8Array(D.length)
    for(let i=0;i<D.length;i++) {
      const x=D[i]-baseCost
      if(x<0||x>255) throw Error('snapshot out of range')
      save[i]=x
    }
    costs.push(save)
  }
  for(let n=1;n<=L+p;n++) {
    for(let r=0;r<m;r++) {
      if(n>L) snapshot()
      let ker
      if(n<=4) {
        const next=layer(m,r,codes,lookup)
        codes=next.codes
        ker=next.ker
        if(n===4) rec.push(ker)
      } else ker=rec[r]
      ;[D,F]=advance(ker,D,F)
    }
    if(n===3) base=codes
    if(n===4) {
      assert.deepEqual(codes,base,'support not stationary')
      lookup=null
    }
    if(F) series[n]=terminals(codes,D).reduce((a,i)=>a+F[i],0n)
    if(n===L) {
      initial=F
      F=null
      baseCost=65535
      for(const d of D) baseCost=Math.min(baseCost,d)
    }
    if(n>=L&&n<L+p) ends.push(terminals(codes,D))
  }
  snapshot()
  assert.equal(costs.length,m*p+1)
  assert.equal(costs[0].length,D.length)
  for(let i=0;i<D.length;i++)
    if(costs[m*p][i]!==costs[0][i]+h) throw Error('drift mismatch')
  return {rec,costs,initial,series,ends,widthStates:D.length}
}
// Close the terminal sets under all tight incoming edges. Local node
// numbers index arrays within a phase. Phase zero uses D_(L+p) on entry.
function graph(m,p,{rec,costs,initial,series,ends,widthStates}) {
  const T=m*p, layers=Array.from({length:T},()=>[])
  const seen=layers.map(()=>new Map()), queue=[]
  function id(t,i) {
    const old=seen[t].get(i)
    if(old!==undefined) return old
    const v=layers[t].length
    const node={rank:i,pre:[]}
    layers[t].push(node);seen[t].set(i,v);queue.push([t,node])
    return v
  }
  const roots=ends.map((row,i)=>row.map(j=>id(i*m,j)))
  let edges=0
  for(let u=0;u<queue.length;u++) {
    const [t,node]=queue[u], z=t===0?T:t, j=node.rank
    const {ptr,from}=rec[(z-1)%m]
    for(let a=ptr[j];a<ptr[j+1];a++) {
      const k=from[a], i=Math.floor(k/3)
      if(costs[z-1][i]+k%3===costs[z][j]) {
        node.pre.push(id(z-1,i));edges++
      }
    }
    if(!node.pre.length) throw Error('empty predecessor list')
  }
  const prefix=initial?layers[0].map(s=>initial[s.rank]):null
  return {layers,roots,prefix,series,widthStates,vertices:queue.length,edges}
}
// Test the dual linear functional for one width class on the entire
// phase-zero basis. Vanishing is propagated by right multiplication.
function polynomial(m,L,p,g,record) {
  const {layers,roots,prefix,series}=g, T=m*p
  function back(row,z) {
    const prev=new Array(layers[(z+T-1)%T].length).fill(0n)
    for(let i=0;i<row.length;i++) if(row[i]!==0n)
      for(const k of layers[z][i].pre) prev[k]+=row[i]
    return prev
  }
  const degrees=[]
  for(let a=0;a<p;a++) {
    const r=(L+a)%p, d=record.degree[r], b=record.onset[r]
    assert(b>=L+a && (b-L-a)%p===0)
    let row=new Array(layers[a*m].length).fill(0n)
    for(const i of roots[a]) row[i]=1n
    for(let j=a*m;j>0;j--) row=back(row,j)
    const samples=[]
    for(let n=L+a;n<=b+(d+1)*p;n+=p) {
      if(n>L+a) for(let t=T;t>0;t--) row=back(row,t%T)
      if(n>=b) samples.push(row)
      if(prefix) series[n]=row.reduce((s,x,i)=>s+x*prefix[i],0n)
    }
    let diff=samples
    for(let k=0;k<d;k++) diff=diff.slice(1).map((v,i)=>v.map((x,j)=>x-diff[i][j]))
    assert.equal(diff.length,2)
    assert.deepEqual(diff[0],diff[1],'nonzero order '+(d+1)+' at '+b)
    assert(diff[0].every(x=>x>=0n)&&diff[0].some(x=>x>0n),'leading difference')
    degrees[r]=d
  }
  let checked=0
  if(record.details) {
    const {rows,initial,first}=record.details
    assert.equal(rows.length,p)
    assert.equal(initial.length,first-1)
    assert.equal(first,Math.max(...rows.map(v=>v.b))-p+1)
    for(let r=0;r<p;r++) {
      const {r:res,b,c}=rows[r]
      assert.equal(res,r)
      assert(b>=1 && b%p===r && b<=record.onset[r])
      assert.equal(c.length,degrees[r]+1)
      assert(BigInt(c.at(-1))>0n)
      if(b>p) {
        const prediction=c.reduce((s,v,i)=>s+(i%2?-1n:1n)*BigInt(v),0n)
        assert.notEqual(series[b-p],prediction,'earlier base in residue '+r)
      }
    }
    for(let n=1;n<series.length;n++) {
      if(series[n]===undefined) continue
      if(n<first) assert.equal(series[n],BigInt(initial[n-1]))
      const {b,c}=rows[n%p]
      if(n>=b) {
        const t=BigInt((n-b)/p)
        let binom=1n,total=0n
        for(let i=0;i<c.length;i++) {
          total+=BigInt(c[i])*binom
          binom=binom*(t-BigInt(i))/BigInt(i+1)
        }
        assert.equal(series[n],total,'table at width '+n)
      }
      checked++
    }
    for(let r=0;r<p;r++)
      for(let n=r||p;n<=record.onset[r]+(degrees[r]+1)*p;n+=p)
        assert(series[n]>0n,'missing sample')
  }
  return {degrees,uniform:Math.max(...record.onset)-p+1,scalarChecks:checked,
    ...(m===10?{sharp:record.details.first,values:series.slice(1).map(x=>x===undefined?null:String(x))}:{})}
}
// Finite alternative to countdown labels: iteratively keep vertices with
// two K-step walks ending in the set. Paths may leave the set mid-block.
function branching(g,K) {
  const {layers,roots}=g,T=layers.length
  let keep=layers.map(v=>new Uint8Array(v.length).fill(1)),rounds=0
  for(;;) {
    let ways=keep
    for(let s=0;s<K;s++) {
      const old=ways
      ways=layers.map((layer,t)=>{
        const v=new Uint8Array(layer.length), a=old[(t+T-1)%T]
        for(let i=0;i<layer.length;i++){
          let n=0
          for(const j of layer[i].pre) n+=a[j]
          v[i]=Math.min(2,n)
        }
        return v
      })
    }
    let changed=false,size=0
    rounds++
    for(let t=0;t<T;t++) for(let i=0;i<keep[t].length;i++) if(keep[t][i]){
      if(ways[t][i]===2) size++
      else {keep[t][i]=0;changed=true}
    }
    if(!size) throw Error('empty branching set')
    if(!changed) {
      const m=T/roots.length
      roots.forEach((ids,i)=>assert(ids.some(j=>keep[i*m][j]),'terminal phase missed'))
      return {K,retained:size,rounds}
    }
  }
}
const requested=process.argv.slice(2)
const heights=requested[0]==='all'?inputs.map(a=>a[0]):requested.length?requested.map(Number):[5]
for(const m of heights) {
  const [,L,p,h]=inputs[m-1],record=reference[m-1]
  assert.equal(m,record.m)
  const g=graph(m,p,kernels(m,L,p,h,!!record.details))
  const test=record.steps?branching(g,record.steps):polynomial(m,L,p,g,record)
  console.log(JSON.stringify({m,L,p,h,states:g.widthStates,nodes:g.vertices,edges:g.edges,...test}))
}
