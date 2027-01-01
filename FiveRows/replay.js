"use strict";
function compactTransfer() {

const size=243;
const pow=[1,3,9,27,81];
const digit=Array.from({length:size},(_,x)=>pow.map(p=>Math.floor(x/p)%3));
const weights=digit.map(d=>d.reduce((a,b)=>a+b,0));
const vertical=digit.map(d=>d.map((x,i)=>x+(d[i-1]??0)+(d[i+1]??0)));
function deficit(left,center) {
  return vertical[center].reduce((sum,x,i)=>sum+pow[i]*Math.max(0,2-x-digit[left][i]),0);
}
const pairs=Array.from({length:size},()=>new Int16Array(size));
const id=new Map(), states=[];
for(let b=0;b<size;b++) for(let a=0;a<size;a++){
  const d=deficit(a,b);
  const key=b*size+d;
  if(!id.has(key)){id.set(key,states.length);states.push([b,d]);}
  pairs[a][b]=id.get(key);
}
const incoming=states.map(()=>[]);
for(let i=0;i<states.length;i++){
  const [b,d]=states[i];
  for(let c=0;c<size;c++){
    if(digit[c].every((x,j)=>x>=digit[d][j]))incoming[pairs[b][c]].push(i);
  }
}
const cost=[null,new Int32Array(states.length).fill(1000000)];
const count=[null,new Float64Array(states.length)];
for(let b=0;b<size;b++){cost[1][pairs[0][b]]=weights[b];count[1][pairs[0][b]]=1;}
const totals=[];
for(let n=1;n<=190;n++){
  const cur=cost[n], ways=count[n];
  let best=1000000,k=0;
  for(let t=0;t<states.length;t++) if(states[t][1]===0){
    if(cur[t]<best){best=cur[t];k=0;}
    if(cur[t]===best)k+=ways[t];
  }
  if(!Number.isSafeInteger(k))throw Error("unsafe total");
  totals[n]=[best,k];
  if(n===190)break;
  const next=new Int32Array(states.length).fill(1000000),nextCount=new Float64Array(states.length);
  for(let t=0;t<states.length;t++){
    let m=1000000,s=0;
    for(const f of incoming[t]){
       if(cur[f]<m){m=cur[f];s=0;}
       if(cur[f]===m)s+=ways[f];
    }
    if(m<1000000)next[t]=m+weights[states[t][0]];
    if(!Number.isSafeInteger(s))throw Error("unsafe state count");
    nextCount[t]=s;
  }
  cost.push(next);
  count.push(nextCount);
}
return {cost, count, totals, stateCount: states.length, edges: incoming.reduce((sum, edges) => sum + edges.length, 0)};
}
function orderedPairTransfer(expected) {

const q=243, infinity=0x3fffffff;
const pp=[1,3,9,27,81];
const cells=Array.from({length:q},(_,x)=>pp.map(l=>Math.floor(x/l)%3));
const sum=cells.map(v=>v.reduce((a,b)=>a+b,0));
const gate=new Uint16Array(q*q);
for(let b=0;b<q;b++)for(let c=0;c<q;c++){
  let rem=0;
  for(let i=0;i<5;i++)rem+=pp[i]*Math.max(0,2-cells[c][i]-cells[b][i]-(cells[b][i-1]??0)-(cells[b][i+1]??0));
  gate[b*q+c]=rem;
}
// Index is current column times q plus predecessor.
let dist=new Int32Array(q*q).fill(infinity), count=new Float64Array(q*q);
for(let b=0;b<q;b++){dist[b*q]=sum[b];count[b*q]=1;}
const mincost=[],ways=[],versus=expected;
for(let n=1;n<=190;n++){
  let mn=infinity,num=0;
  for(let b=0;b<q;b++)for(let a=0;a<q;a++){
    const idx=b*q+a;
    if(gate[idx]!==0)continue;
    if(dist[idx]<mn){mn=dist[idx];num=0;}
    if(dist[idx]===mn)num+=count[idx];
  }
  if(!Number.isSafeInteger(num)||mn!==versus[n][0]||num!==versus[n][1])throw Error("Mismatch n="+n);
  mincost[n]=mn;ways[n]=num;
  if(n===190)break;
  // Suffix transform on each current column. The three slices merged at each
  // coordinate are disjoint groups of predecessors, so ties add their counts once.
  for(let b=0;b<q;b++)for(let step of pp){
    const off=b*q;
    for(let base=0;base<q;base+=3*step)for(let j=base;j<base+step;j++){
      for(let k=1;k>=0;k--){
        const p=off+j+k*step, h=p+step;
        if(dist[h]<dist[p]){dist[p]=dist[h];count[p]=count[h];}
        else if(dist[h]===dist[p])count[p]+=count[h];
        if(!Number.isSafeInteger(count[p]))throw Error("Unsafe count n="+n);
      }
    }
  }
  const nd=new Int32Array(q*q).fill(infinity), nc=new Float64Array(q*q);
  for(let b=0;b<q;b++)for(let c=0;c<q;c++){
    const p=b*q+gate[b*q+c],t=c*q+b;
    if(dist[p]<infinity){nd[t]=dist[p]+sum[c];nc[t]=count[p];}
  }
  dist=nd;count=nc;
}
return {verified:ways.length-1,example:ways[155],until:ways[190]};

}

const primary = compactTransfer();
const assert = (condition, msg) => { if (!condition) throw new Error(msg); };
assert(primary.stateCount === 1595 && primary.edges === 161572, "graph census");
assert(primary.cost[30].every((v, i) => v < 1000000 && primary.cost[40][i] === v + 23),
       "minimum-vector periodicity");
const differences = [-1n, 5n, -10n, 10n, -5n, 1n];
for (let n = 68; n <= 77; n++) {
  for (let i = 0; i < primary.stateCount; i++) {
    const delta = differences.reduce((total, coeff, j) =>
      total + coeff * BigInt(primary.count[n + 10*j][i]), 0n);
    assert(delta === 0n, "state-vector fifth difference at width " + n);
  }
}
const table = [[49,5654,820,66,2,0],[50,192,16,0,0,0],[51,2,0,0,0,0],[52,18232,2920,284,16,0],[53,576,64,2,0,0],[54,16,0,0,0,0],[55,59354,10414,1134,70,2],[56,1892,246,16,0,0],[57,62,2,0,0,0],[58,184382,34974,4330,338,16]];
function choose(k, i) {
  let b = 1n;
  for (let j = 1n; j <= BigInt(i); j++) b = b * (k + 1n - j) / j;
  return b;
}
function predicted(n) {
  const [base, ...coeffs] = table.find(([b]) => b % 10 === n % 10);
  const k = BigInt((n-base)/10);
  return coeffs.reduce((sum, c, j) => sum + BigInt(c)*choose(k, j), 0n);
}
for (let n = 49; n <= 190; n++) {
  assert(BigInt(primary.totals[n][1]) === predicted(n), "count formula at width " + n);
}
assert(primary.totals[48][1] === 154570 && predicted(48) === 153416n, "width 48 exception");
for (let n = 19; n <= 190; n++) {
  assert(primary.totals[n][0] === Math.floor((23*n+26)/10), "cost formula at width " + n);
}
const independent = orderedPairTransfer(primary.totals);
console.log(JSON.stringify({independent, graph: [primary.stateCount, primary.edges],
  shift: "D40 = D30 + 23", fifthDifferences: "zero at every state for widths 68 to 77",
  countFormula: "verified for widths 49 to 190", countAt1000005: predicted(1000005).toString()}));
assert(predicted(1000004) === 16n && predicted(1000005) === 8342837113033671984n, "million-column comparison");
console.log(JSON.stringify({at1000004:predicted(1000004).toString(),at1000005:predicted(1000005).toString(),at48:primary.totals[48][1], extrapolationAt48:predicted(48).toString()}));

