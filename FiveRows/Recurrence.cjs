"use strict";
// Node.js, no dependencies. All multiplicities use BigInt.
function check(x,msg="verification failed"){if(!x)throw Error(msg)}
function choose(n,k){
 let r=1n;
 for(let i=1;i<=k;i++)r=r*BigInt(n+1-i)/BigInt(i);
 return r
}
function pow(a,k){return a**BigInt(k)}
function run(){
 const cols=Array.from({length:243},(_,x)=>[81,27,9,3,1].map(q=>Math.floor(x/q)%3));
 const W=cols.map(b=>b.reduce((x,y)=>x+y));
 const encode=b=>b.reduce((x,y)=>x*3+y,0);
 const cap=cols.map(b=>b.map((v,i)=>Math.max(0,2-v-(b[i-1]||0)-(b[i+1]||0))));
 const cover=(c,d)=>d.every((v,i)=>c[i]>=v);
 const id=new Int32Array(59049).fill(-1),states=[],init=[],end=[];
 for(let b=0;b<243;b++){
   for(let d=0;d<243;d++)if(cover(cap[b],cols[d])){
     id[243*b+d]=states.length;
     if(!d)end.push(states.length);
     if(encode(cap[b])===d)init.push(states.length);
     states.push([b,d])
   }
 }
 const incoming=states.map(()=>[]);
 for(let u=0;u<states.length;u++){
   const [b,d]=states[u];
   for(let c=0;c<243;c++)if(cover(cols[c],cols[d])){
     const delta=encode(cap[c].map((v,i)=>Math.max(0,v-cols[b][i])));
     const v=id[243*c+delta];check(v>=0);incoming[v].push(u)
   }
 }
 check(states.length===1595 && incoming.reduce((a,x)=>a+x.length,0)===161572);
 const N=598, size=states.length, A=[[],[],[]], old=[];
 let v=new Int32Array(size).fill(99999),f=Array(3*size).fill(0n);
 for(const i of init){v[i]=W[states[i][0]];f[3*i]=1n}
 for(let n=1;n<=N;n++){
   if(n>1){
     const w=new Int32Array(size).fill(99999), g=Array(3*size).fill(0n);
     for(let i=0;i<size;i++){
       let a=99999;
       for(const u of incoming[i])if(v[u]<a)a=v[u];
       if(a===99999)continue;
       w[i]=a+W[states[i][0]];
       for(const u of incoming[i]){
         const h=v[u]-a;
         for(let j=h;j<3;j++)g[3*i+j]+=f[3*u+j-h]
       }
     }
     v=w; f=g
   }
   if([30,40,68,78,88,98,108,118].includes(n))old[n]=[v,f];
   const best=Math.min(...end.map(i=>v[i]));
   check(best===Math.floor((23*n+26)/10)-Number([2,3,5,6,8,9,12,15,18].includes(n)));
   for(let j=0;j<3;j++) A[j][n]=end.reduce((sum,i)=>v[i]<=best+j?sum+f[3*i+best+j-v[i]]:sum,0n)
 }
 for(let i=0;i<size;i++){
   check(old[30][0][i]<99999 && old[40][0][i]===old[30][0][i]+23);
   let x=0n;
   for(let j=0;j<=5;j++)x+=pow(-1n,5-j)*choose(5,j)*old[68+j*10][1][3*i];
   check(x===0n)
 }
 check(A[0][48]===154570n&&A[0][68]===219356n);
 return A
}
function moddet(a,n,p){
 const P=BigInt(p);
 const H=Array.from({length:n},(_,i)=>Float64Array.from(a.slice(i+1,i+1+n),x=>Number(x%P)));
 let d=1;
 for(let k=0;k<n;k++){
   let j=k;while(j<n&&!H[j][k])j++;
   if(j===n)return 0n;
   if(j!==k){[H[k],H[j]]=[H[j],H[k]];d=-d}
   const u=H[k];
   d=(d*u[k])%p;
   let inv=1,b=u[k];
   for(let x=p-2;x>0;x>>=1){if(x%2)inv=inv*b%p;b=b*b%p}
   check((inv*u[k]%p+p)%p===1);
   for(let i=k+1;i<n;i++){
     const v=H[i],f=v[k]*inv%p;
     for(let l=k+1;l<n;l++)v[l]=(v[l]-u[l]*f)%p
   }
 }
 return BigInt((d+p)%p)
}
function certify(A){
 const report=[];
 for(let j=0;j<3;j++){
   const a=A[j], M=5*j+5, B=j?50*j+38:48, R=B+10*M;
   const N=Array(a.length).fill(0n);
   for(let n=1;n<a.length;n++)for(let h=0;h<=M&&n>10*h;h++)
     N[n]+=choose(M,h)*pow(-1n,h)*a[n-10*h];
   const gap=[1154n,3122n,6362n][j];
   check(N[R]===pow(-1n,M)*gap && N.slice(R+1).every(x=>!x));
   let residues=Array(10).fill(0n);
   N.forEach((x,i)=>residues[i%10]+=x);
   check(residues.every((x,i)=>x===(i===5?2n:i===8?16n:0n)));
   const D=pow(-1n,R*(R-1)/2)*pow(gap,B)*pow(16n**10n-2n**10n,M);
   const mods=[1009,10007,65537].map(p=>{
      const x=moddet(a,R,p),P=BigInt(p);
      check(x===(D%P+P)%P);return Number(x)
   });
   report.push({level:j,order:10*M,rank:R,mods,numerator:N.slice(0,R+1).map(String)});
 }
 for(const [mod,T] of [[2,1],[3,90],[4,80],[5,50],[6,90],[7,70],[8,160],[9,270],[10,50]]){
   const a=A[0],m=BigInt(mod);
   const matches=t=>a.slice(49,99).every((x,i)=>(x-a[i+49+t])%m===0n);
   check(matches(T));
   for(let t=1;t<T;t++)check(!matches(t))
 }
 return report
}
function det(H){
 const n=H.length;
 let den=1n, sign=1n;
 for(let k=0;k<n-1;k++){
   let p=k;
   while(p<n&&!H[p][k])p++;
   if(p===n)return 0n;
   if(p!==k){[H[k],H[p]]=[H[p],H[k]];sign=-sign}
   const u=H[k],d=u[k];
   for(let i=k+1;i<n;i++){
     const v=H[i],a=v[k];
     for(let j=k+1;j<n;j++){
       const x=v[j]*d-u[j]*a;
       check(x%den===0n);v[j]=x/den
     }
   }
   den=d
 }
 return sign*H[n-1][n-1]
}
function verify(A){
 const report=[];
 for(let j=0;j<3;j++){
   const a=A[j], M=5*j+5, B=j?50*j+38:48, R=B+10*M;
   const N=Array(a.length).fill(0n);
   for(let n=1;n<a.length;n++)for(let h=0;h<=M&&n>10*h;h++)
     N[n]+=choose(M,h)*pow(-1n,h)*a[n-10*h];
   const gap=[1154n,3122n,6362n][j];
   check(N[R]===pow(-1n,M)*gap && N.slice(R+1).every(x=>!x));
   let residues=Array(10).fill(0n);
   N.forEach((x,i)=>residues[i%10]+=x);
   check(residues.every((x,i)=>x===(i===5?2n:i===8?16n:0n)));
   const H=Array.from({length:R},(_,i)=>a.slice(i+1,i+1+R));
   const D=det(H);
   check(D===pow(-1n,R*(R-1)/2)*pow(gap,B)*pow(16n**10n-2n**10n,M));
   report.push([j,R,D.toString().length-Number(D<0n),N.slice(0,R+1).map(String)]);
 }
 for(const [mod,T] of [[2,1],[3,90],[4,80],[5,50],[6,90],[7,70],[8,160],[9,270],[10,50]]){
   check(T<=499);
   const a=A[0],m=BigInt(mod);
   const matches=t=>a.slice(49,99).every((x,i)=>(x-a[i+49+t])%m===0n);
   check(matches(T));
   for(let t=1;t<T;t++)check(!matches(t))
 }
 return report
}
const data=run(), report=certify(data);
if(process.argv.includes('--exact')){
 const full=verify(data);
 full.forEach(([j,R,digits,N])=>{
   check(N.join()===report[j].numerator.join());
   console.error('level',j,'rank',R,'exact determinant digits',digits);
 });
}
console.log(JSON.stringify(report,null,2));
