// Standalone exact runtime experiment. Optional comparison after recomputation.
// 117 lanes of 32 bits. Cost 511 means unreachable. Target threshold 510
// forbids every live predecessor at a dead target. Counts use 23 bits.
// No overflow can occur on the tested rows: each partial sum is bounded
// by the independently computed full nonnegative tie sum.
function verify(){
const ok=(x,msg)=>{if(!x)throw Error(msg||'failed')};
const cols=Array.from({length:243},(_,x)=>[81,27,9,3,1].map(q=>Math.floor(x/q)%3));
const code=a=>a.reduce((x,y)=>3*x+y,0);
const product=arr=>arr.reduce((l,ds)=>l.flatMap(x=>ds.map(y=>3*x+y)),[0]);
const cap=cols.map(c=>c.map((x,i)=>Math.max(0,2-x-(c[i-1]||0)-(c[i+1]||0))));
const range=n=>[0,1,2].slice(0,n);
const keys=cap.flatMap((a,b)=>product(a.map(v=>range(v+1))).map(d=>243*b+d));
const ix=new Map(keys.map((k,i)=>[k,i])), N=keys.length, B=keys.map(k=>Math.floor(k/243)),D=keys.map(k=>k%243),W=B.map(b=>cols[b].reduce((a,x)=>a+x));
const pred=keys.map((v,i)=>{
 let c=B[i],r=cols[D[i]];
 const bs=product(cap[c].map((a,j)=>!r[j]?[0,1,2].slice(a):[a-r[j]]));
 return bs.flatMap(b=>product(cap[b].map((x,j)=>range(Math.min(x,cols[c][j])+1))).map(d=>ix.get(243*b+d)));
});
const other=keys.map(()=>[]);
for(let i=0;i<N;i++)for(let c=0;c<243;c++)if(cols[D[i]].every((x,j)=>x<=cols[c][j])){
 let r=code(cap[c].map((a,j)=>Math.max(0,a-cols[B[i]][j])));
 other[ix.get(243*c+r)].push(i);
}
ok(N===1595 && pred.every((p,i)=>p.join()==other[i].join()));
let C=[B.map((b,i)=>code(cap[b])===D[i]?W[i]:511)],F=[C[0].map(c=>+(c<511))];
let ties=0,pilot;
for(let t=0;t<117;t++){
 let a=[],z=[];
 for(let v=0;v<N;v++){
  let m=511,y=0,nt=0;
  for(const u of other[v]){
   if(C[t][u]<m){m=C[t][u];y=F[t][u];nt=1}
   else if(C[t][u]===m){y+=F[t][u];nt++}
  }
  if(y)ties+=nt;
  if(y&&nt>1&&pred[v].length<=4&&!pilot)pilot=[keys[v],t+2,pred[v].map(u=>keys[u]),y];
  a.push(y?m+W[v]:511);z.push(y);
  ok(Number.isSafeInteger(y)&&y<2**21&&(!y||m+W[v]<510));
 }
 C.push(a);F.push(z)
}
const L=32n,unit=((1n<<(117n*L))-1n)/((1n<<L)-1n),guard=unit*512n;
const pack=f=>{let x=0n;for(let j=116;j>=0;j--)x=(x<<L)+BigInt(f(j));return x};
const cost=B.map((_,i)=>pack(j=>C[j][i])),cnt=B.map((_,i)=>pack(j=>F[j][i]));
let used=0, skipped=0, nonzero=0;
function test(v,change=0){
 const target=pack(j=>C[j+1][v]===511?510:C[j+1][v]-W[v]);
 let sum=0n;
 for(const u of pred[v]){
  // Guard bit 9 is set exactly where cost >= threshold.
  const d=guard+cost[u]-target;
  if((d&guard)!==guard)return false;
  // Decrement once per lane. A guard clears exactly at equality.
  const hit=((d-unit)&guard)^guard;
  if(hit){sum+=cnt[u]&((hit>>9n)*8388607n);if(!change)used++}
  else if(!change)skipped++;
 }
 return sum===pack(j=>F[j+1][v])+BigInt(change)
}
for(let i=0;i<N;i++){ok(test(i));if(B[i])nonzero+=pred[i].length}
ok(!test(ix.get(243),1));
// Perturb every lane on one optimal edge of the three-predecessor test.
const totals={used,skipped};
let detected=0;
const v=ix.get(244);
for(let j=0;j<117;j++){
 const u=pred[v].find(u=>C[j][u]+W[v]===C[j+1][v]);
 const offset=1n<<BigInt(j*32);
 const a=cnt[u],c=cost[u];
 cnt[u]+=offset;ok(!test(v));detected++;cnt[u]=a;
 cost[u]-=offset;ok(!test(v));detected++;cost[u]=c;
}
ok(test(v));
const answer=n=>{let m=511,r=0;for(let i=0;i<N;i++)if(!D[i]){if(C[n-1][i]<m){m=C[n-1][i];r=0}if(C[n-1][i]===m)r+=F[n-1][i]}return r};
const equal=keys.every((_,i)=>C[39][i]===C[29][i]+23&&F[117][i]-5*F[107][i]+10*F[97][i]-10*F[87][i]+5*F[77][i]===F[67][i]);
ok(equal&&answer(48)===154570&&answer(118)===466176);
if(process.argv.includes('--compare')){
 const data=JSON.parse(require('node:fs').readFileSync('rows-v4.json','utf8'));
 ok(data.keys.length===N&&data.rows.length===118&&keys.every((k,i)=>k===data.keys[i]));
 for(let j=0;j<118;j++){
  ok(data.rows[j].length===N);
  for(let i=0;i<N;i++){
   const [a,b]=data.rows[j][i];
   ok(b===F[j][i]&&a===(b?C[j][i]:0),`width ${j+1}, key ${keys[i]}`);
  }
 }
 console.log('All 118 rows match rows-v4.json.');
}
return {N,nonzero,...totals,detected,ties,pilot,answers:[48,68,118].map(answer)}
}
console.log(JSON.stringify(verify(),null,2));
