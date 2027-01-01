// Standalone proof checks. 64-bit Node.js. No external modules or downloads.
// node StripReturn.cjs 5 7 8    or    node StripReturn.cjs all
// Residue arrays begin with n mod p = 0. Recover every polynomial case.
"use strict"
function run(M,p,delta,anchor,log=()=>{}){
const B=6**Math.ceil(M/2),N=6**(M-1),H=N/6,V=[0,0,0,1,1,2],G=[0,1,2,0,1,0],P=[0,3,5]
function full(a=0,x=0,prev=0,cap=2){
if(a===M){list.push(x);return}
for(let d=0;d<6;d++)if(V[d]<=cap&&(!G[d]||V[d]+G[d]+prev<=2))full(a+1,6*x+d,V[d],G[d]?2-V[d]-G[d]-prev:2)
}
let list=[];full();let states=Int32Array.from(list);list=null
const keys=[];const first=states,L=[],size=states.length
for(let r=0;r<M;r++){
let lo=new Int32Array(B),hi=lo.slice(),n=0,h=0
for(let s of states){if(!lo[s%B])lo[s%B]=++n;if(!hi[s/B|0])hi[s/B|0]=++h}
let map=new Int32Array(Math.min(30000000,6**M)),pos=new Int32Array(B).fill(-1),count=0
function key(x){let i=x/B|0;if(pos[i]===-1){pos[i]=count;count+=B;if(count>map.length)throw Error('oversize '+count)}return pos[i]+x%B}
let out=new Int32Array(Math.min(4000000,6**M)),sz=0,edges=new Int32Array(states.length*3),u=0
for(let s of states){
let x=s%6,y=s/N|0
for(let z=G[x];z<=2;z++){
let a=(s/6|0)-(r?Math.min(z,G[y])*H:0)+(P[z]+Math.max(0,2-z-V[x]-(r?V[y]:0)))*N
let j=key(a)
if(!map[j]){if(sz===out.length)throw Error('capacity');out[sz]=a;map[j]=++sz}
edges[u++]=(map[j]-1)*4+z
}}
let dest=out.slice(0,sz).sort()
for(let i=0;i<sz;i++)map[key(dest[i])]=i
for(let i=0;i<u;i++){let e=edges[i];edges[i]=4*map[key(out[e>>2])]+(e&3)}
if(r===M-1&&(sz!==size||dest.some((v,i)=>v!==first[i])))throw Error('order')
keys.push(states);L.push({edges:edges.slice(0,u),sz});log([r,states.length,n,h,sz,u])
states=dest
}

const advance=(cost,{edges,sz})=>{
let t=new Uint16Array(sz).fill(60000),i=0
for(let j=0;j<edges.length;j++){
let e=edges[j],z=e&3,k=e>>2,w=cost[i]+z
if(w<t[k])t[k]=w
i+=+(z===2)}
if(i!==cost.length)throw Error('length')
return t}
let terminal=[]
for(let i=0;i<size;i++){let s=first[i];while(s&&!G[s%6])s=s/6|0;if(!s)terminal.push(i)}
let cost=new Uint16Array(size).fill(60000);cost[0]=0
let layers=[],snap=Array.from({length:(M*p)},()=>null),history=[],mins=[],start=0
for(let n=1;n<=145;n++){
for(let r=0;r<M;r++){
let j=((n-1)%p)*M+r
if(n>anchor){if(!snap[j])snap[j]=new Uint8Array(cost.length);for(let i=0;i<cost.length;i++){
let x=cost[i]-(M===10?220:0)
if(x<0||x>255)throw Error("snapshot range")
snap[j][i]=x
}}
cost=advance(cost,L[r])}
let best=60000;for(let i of terminal)if(cost[i]<best)best=cost[i]
mins.push(best)
let a=history[n%p]
if(n%10===0)log([n,best])
if(a&&cost.every((x,i)=>x===a[i]+delta)){
start=n-p;log({start,mins,size});break
}
history[n%p]=cost
}
if(start!==anchor)throw Error('drift')

if(keys.length!==M)throw Error("layers")
// pred codes by local inverse and exact match to a reachable state
function rank(a,x){
let l=0,h=a.length
while(l<h){let k=(l+h)>>1;if(a[k]<x)l=k+1;else h=k}
return a[l]===x?l:-1}
let nodes=[],index=Array.from({length:(M*p)},()=>new Map),endpts=[]
function id(j,i){let map=index[j],v=map.get(i);if(v===undefined){v=nodes.length;map.set(i,v);nodes.push([j,i])}return v}
for(let k=start;k<start+p;k++){
let C=history[k%p],best=mins[k-1],t=[]
for(let i of terminal)if(C[i]===best)t.push(id(k%p*M,i))
endpts.push(t)}
log(['endpoints',nodes.length])
for(let a=0;a<nodes.length;a++){
let row=nodes[a],j=row[0],i=row[1],q=(j+M*p-1)%(M*p),r=q%M
let s=keys[(r+1)%M][i],d=s/N|0,z=V[d],u=(s/H|0)%6
let w=(snap[j][i]+(j===start%p*M?delta:0)-z)
for(let v=0;v<6;v++){
if(r?(V[v]!==V[u]||Math.max(0,G[v]-z)!==G[u]):v!==u)continue
for(let x=0;x<6;x++){
if(G[x]>z||G[d]!==Math.max(0,2-z-V[x]-(r?V[v]:0)))continue
let b=rank(keys[r],((s%N)+(v-u)*H)*6+x)
if(b>=0&&snap[q][b]===w){
let pred=keys[r][b], left=pred%6, upper=pred/N|0
let fwd=(pred/6|0)-(r?Math.min(z,G[upper])*H:0)+(P[z]+Math.max(0,2-z-V[left]-(r?V[upper]:0)))*N
if(z<G[left]||fwd!==s)throw Error("round trip")
row.push(id(q,b))
}
}}
if(row.length===2)throw Error('missing '+a+' '+j+' '+i)
if(a%100000===99999)log(['nodes',nodes.length])
}
log(['graph',nodes.length])
return {start,mins,nodes,endpts,columns:first}
}


const cases=[[1,3,2,3],[2,2,2,5],[5,10,23,30],[7,11,34,24],[8,13,46,34],[10,26,114,61]]
// Produce candidate labels. SCCs are used only for search. The checker below
// needs neither an SCC decomposition nor a matrix power.
// Search only. The checker below does not need to verify Tarjan's algorithm.
// Each proposed return is a sequence of edge indices, one period long.
function proposeReturns(g,m,p){
 const {nodes}=g,n=nodes.length,seen=new Int32Array(n),low=seen.slice(),comp=seen.slice().fill(-1)
 const stack=[],stay=new Int32Array(n).fill(-1);let clock=0,group=0
 function visit(i){
   seen[i]=low[i]=++clock;stack.push(i)
   for(let j=2;j<nodes[i].length;j++){
     const k=nodes[i][j]
     if(!seen[k]){visit(k);low[i]=Math.min(low[i],low[k])}
     else if(comp[k]<0)low[i]=Math.min(low[i],seen[k])
   }
   if(seen[i]!==low[i])return
   const members=[];let v
   do{v=stack.pop();comp[v]=group;members.push(v)}while(v!==i)
   for(const u of members)for(let j=2;j<nodes[u].length;j++)
     if(comp[nodes[u][j]]===group){
       if(stay[u]>=0)throw Error("branch on cycle")
       stay[u]=j
     }
   group++
 }
 for(let i=0;i<n;i++)if(!seen[i])visit(i)
 return stay
}
function certifyReturns(g,m,stay){
 const {nodes,endpts,start:L}=g,p=endpts.length,T=m*p,n=nodes.length
 const d=new Int32Array(n).fill(-1),b=new Int32Array(n)
 let same=0,mirror=0
 function solve(v){
   if(d[v]>=0)return
   if(d[v]===-2)throw Error("circular dependency")
   d[v]=-2
   const a=(nodes[v][0]-L*m%T+T)%T
   let best=-1,first=0
   if(stay[v]>=0&&a%m===0){
     let k=v
     for(let s=1;s<=T;s++){
       const j=stay[k],row=nodes[k]
       if(j<2||j>=row.length)throw Error("invalid spine")
       for(let z=2;z<row.length;z++)if(z!==j){
         const w=row[z];solve(w)
         best=Math.max(best,d[w])
         first=Math.max(first,b[w]-(s<=a?1:0))
       }
       k=row[j]
     }
     if(k===v)same++
     else{
       let x=g.col?g.col[v]:g.columns[nodes[v][1]],r=0
       for(let i=0;i<m;i++){r=r*6+x%6;x=Math.floor(x/6)}
       if((g.col?g.col[k]:g.columns[nodes[k][1]])!==r)throw Error("failed reflection")
       mirror++
     }
     d[v]=best+1
   }else{
     for(let j=2;j<nodes[v].length;j++){
       const w=nodes[v][j];solve(w)
       best=Math.max(best,d[w])
       first=Math.max(first,b[w]+(a===0?1:0))
     }
     if(best<0)throw Error("no predecessor")
     d[v]=best
   }
   b[v]=first
 }
 const onset=[],degree=[]
 for(let r=0;r<p;r++){
   const ends=endpts[r],res=(L+r)%p
   if(!ends.length)throw Error("empty terminals")
   ends.forEach(solve)
   onset[res]=L+r+p*Math.max(...ends.map(v=>b[v]))
   degree[res]=Math.max(...ends.map(v=>d[v]))
 }
 return {onset,degree,uniform:Math.max(...onset)-p+1,same,mirror}
}

function prefix(m,limit){
const N=6**(m-1),B=N/6,idx=new Int32Array(6*N),value=[0,0,0,1,1,2],gap=[0,1,2,0,1,0],base=[0,3,5]
// Use only exactly representable nonnegative integers during the dense
// sweep. Reject any unsafe sum, including a tie later superseded by a
// cheaper candidate. All terminal sums and sparse counts use BigInt.
let counts=Float64Array.of(1),series=[0n]
let states=new Int32Array([0]),cost=new Int16Array([0]),layers=[],mins=[]
for(let n=1;n<=limit;n++){
for(let r=0;r<m;r++){
let step=layers[r]
if(!step||step.source!==states){
let targets=[],off=new Int32Array(states.length+1),edges=[]
for(let i=0;i<states.length;i++){
let s=states[i],x=s%6,prev=Math.floor(s/N),v=r?value[prev]:0
for(let z=gap[x];z<=2;z++){
let a=Math.floor(s/6)-(r?Math.min(z,gap[prev])*B:0)+(base[z]+Math.max(0,2-z-value[x]-v))*N
if(!idx[a]){targets.push(a);idx[a]=targets.length}
edges.push((idx[a]-1)*3+z)}
off[i+1]=edges.length}
let dest=Int32Array.from(targets)
if(r===m-1){
dest.sort()
for(let i=0;i<dest.length;i++)idx[dest[i]]=i
for(let i=0;i<edges.length;i++){let e=edges[i];edges[i]=3*idx[targets[Math.floor(e/3)]]+e%3}
}
for(let a of dest)idx[a]=0
if(r===m-1&&layers[0]&&dest.length===layers[0].source.length&&dest.every((v,i)=>v===layers[0].source[i]))dest=layers[0].source
step=layers[r]={source:states,dest,off,edges:Int32Array.from(edges)}
}
let {off,edges,dest}=step,t=new Int16Array(dest.length).fill(32000)
let next=new Float64Array(dest.length)
for(let i=0;i<states.length;i++)for(let k=off[i];k<off[i+1];k++){
let e=edges[k],j=Math.floor(e/3),a=cost[i]+e%3
if(a<t[j]){t[j]=a;next[j]=counts[i]}
else if(a===t[j]){
 if(next[j]>Number.MAX_SAFE_INTEGER-counts[i])throw Error('unsafe dense sum')
 next[j]+=counts[i]
}}
counts=next;states=dest;cost=t
}
let total=0n,best=32000
for(let i=0;i<states.length;i++)if(cost[i]<=best){
let s=states[i];while(s&&!gap[s%6])s=Math.floor(s/6);if(!s){if(cost[i]<best)total=0n;best=cost[i];total+=BigInt(counts[i])}}
series.push(total);mins.push(best)
}
return {states,counts,series}
}

// Optional recovery of the least onset and all Newton coefficients.
// Needs the full count vector only at L. For later widths use the sparse graph.
function recover(m,g,res){
 let {nodes,endpts,start:L}=g,p=endpts.length,T=m*p
 let {states,counts,series}=prefix(m,L)
 let values=[],phases=Array.from({length:T},()=>[])
 for(let i=0;i<nodes.length;i++){
   let j=(nodes[i][0]+T-(L*m)%T)%T
   phases[j].push(i)
   if(j===0){
     if(states[nodes[i][1]]!==g.columns[nodes[i][1]])throw Error("prefix alignment")
     values[i]=BigInt(counts[nodes[i][1]])
   }
 }
 const last=Math.max(...res.onset.map((b,r)=>b+res.degree[r]*p))
 for(let t=0;t<=m*(last-L);t++){
   if(t)for(const v of phases[t%T]){
     let a=0n
     for(let k=2;k<nodes[v].length;k++)a+=values[nodes[v][k]]
     values[v]=a
   }
   if(t%m===0){
    let v=endpts[(t/m)%p].reduce((a,i)=>a+values[i],0n)
    if(t===0&&v!==series[L])throw Error("start")
    series[L+t/m]=v
   }
 }
 function diff(n,d){
   let y=Array.from({length:d+1},(_,i)=>series[n+i*p])
   while(y.length>1)y=y.slice(1).map((x,i)=>x-y[i])
   return y[0]
 }
 let rows=res.onset.map((b,r)=>{
   const d=res.degree[r]
   while(b>p&&diff(b-p,d+1)===0n)b-=p
   const c=Array.from({length:d+1},(_,i)=>String(diff(b,i)))
   if(BigInt(c[d])<=0n)throw Error("degree mismatch")
   return {r,b,c}
 })
 const first=Math.max(...rows.map(o=>o.b))-p+1
 return {first,previous:first>1?String(diff(first-1,res.degree[(first-1)%p]+1)):null,rows,initial:series.slice(1,first).map(String)}
}

// Candidate labels for exponential growth. -1 means unused.
function splitLabels({nodes}){
 const n=nodes.length, rev=Array.from({length:n},()=>[])
 for(let v=0;v<n;v++)for(let k=2;k<nodes[v].length;k++)rev[nodes[v][k]].push(v)
 let old=new Int32Array(n),size=n
 while(size){
   const q=[], h=new Int32Array(n).fill(-1)
   for(let v=0;v<n;v++)if(old[v]>=0){
     let count=0
     for(let k=2;k<nodes[v].length;k++)if(old[nodes[v][k]]>=0)count++
     if(count>=2){q.push(v);h[v]=0}
   }
   for(let i=0;i<q.length;i++){
     const v=q[i]
     for(const w of rev[v])if(old[w]>=0&&h[w]===-1){h[w]=h[v]+1;q.push(w)}
   }
   if(q.length===size)return h
   old=h;size=q.length
 }
 throw Error("no branching region")
}
function certifySplit({nodes,endpts},h){
 if(h.length!==nodes.length)throw Error("shape")
 let max=0,active=0,branches=0
 for(let v=0;v<h.length;v++){
   if(!Number.isSafeInteger(h[v])||h[v]<-1)throw Error("label")
   if(h[v]<0)continue
   active++;max=Math.max(max,h[v])
   let count=0
   for(let k=2;k<nodes[v].length;k++){
     const w=nodes[v][k]
     if(!Number.isInteger(w)||w<0||w>=h.length)throw Error("edge")
     if(h[w]>=0&&(h[v]===0||h[w]<h[v]))count++
   }
   if(count<(h[v]===0?2:1))throw Error("no split")
   if(h[v]===0)branches++
 }
 for(const ends of endpts)if(!ends.some(v=>h[v]>=0))throw Error("uncovered residue")
 return {vertices:nodes.length,active,branches,steps:max+1}
}
const exponential=[[3,4,6,15],[4,10,19,67],[6,15,41,30],[9,3,12,38]]


function review(m){
 const a=cases.find(x=>x[0]===m),cfg=a||exponential.find(x=>x[0]===m)
 if(!cfg)throw Error("choose heights 1 through 10")
 const g=run(...cfg)
 if(!a)return {m,type:"exponential",...certifySplit(g,splitLabels(g))}
 const q=certifyReturns(g,m,proposeReturns(g,m,a[1]))
 const details=recover(m,g,q)
 return {m,type:"quasipolynomial",...q,details}
}
const input=process.argv.slice(2)
for(const m of (!input.length?[5]:input[0]==="all"?[1,2,3,4,5,6,7,8,9,10]:input.map(Number)))console.log(JSON.stringify(review(m)))
