'use strict'
const fs=require('node:fs'), assert=require('node:assert/strict')
process.chdir(__dirname)
const read=f=>fs.readFileSync(f,'utf8').replace(/\r/g,'')
const expected=read('expected.jsonl').trim().split('\n').map(JSON.parse)
const tex=read('Grid.tex'), tables=read('StripExactTables.md')
const forward=read('ForwardResults.jsonl').trim().split('\n').map(JSON.parse)
assert.equal(forward.length,10)
const polynomial=expected.filter(e=>e.degree)
for(const [key,values] of [
 ['Height \\(m\\)',polynomial.map(e=>e.m)],
 ['Least quasiperiod \\(p\\)',polynomial.map(e=>e.degree.length)],
 ['Degree \\(d\\)',polynomial.map(e=>Math.max(...e.degree))],
 ['Onset \\(N\\)',polynomial.map(e=>e.details?.first??e.uniform)]
]) assert(tex.includes([key,...values].join('&')+'\\\\'))
for(const [i,f] of forward.entries()){
 const e=expected[i], {m,L,p,h}=f
 assert.equal(m,e.m)
 const row=tex.replace(/\\\\\n&&&&/g,' ').split('\n').find(s=>s.startsWith([m,L,p,h,''].join('&')))
 assert(row,'missing drift row '+m)
 if(e.steps){assert.equal(e.steps,f.K);assert(row.includes('K='+f.K));continue}
 assert.deepEqual(e.degree,f.degrees)
 assert.equal(e.uniform,f.uniform)
 assert.equal(p,e.degree.length)
 if(m===8) assert(e.degree.every((d,r)=>d===(6*r+7)%13))
 else assert(row.includes(e.degree.join(', ')))
 for(let g=1;g<p;g++) if(p%g===0){
  const sig=m===2?e.details.rows.map(a=>a.c[0]):e.degree
  assert(sig.some((s,j)=>s!==sig[j%g]))
 }
}
assert.equal(expected[9].onset[2],132)
assert.equal(forward.slice(0,9).reduce((s,f)=>s+(f.scalarChecks??0),0),325)
assert.equal(forward[9].sharp,expected[9].details.first)
// Direct finite-difference certificate from the separate forward computation.
{
 const {degree,onset,details}=expected[9], values=forward[9].values
 const count=n=>{assert(typeof values[n-1]==='string');return BigInt(values[n-1])}
 function predict(n){
  const k=degree[n%26]+1
  let sum=0n,c=1n
  for(let i=1;i<=k;i++){
   c=c*BigInt(k+1-i)/BigInt(i)
   sum+=(i%2?c:-c)*count(n+26*i)
  }
  return sum
 }
 const cases=[]
 for(let n=106;n>=81;n--) if(n<onset[n%26]){
  assert.equal(n+26,onset[n%26])
  assert.equal(count(n),predict(n))
  cases.unshift(n)
 }
 assert.deepEqual(cases,[81,86,91,96,104,106])
 assert.equal(Math.max(...degree),4)
 for(const n of [...cases,80]){
  const a=Array.from({length:6},(_,i)=>count(n+26*i))
  let diff=a
  for(let k=0;k<5;k++)diff=diff.slice(1).map((x,i)=>x-diff[i])
  assert.equal(diff[0],predict(n)-a[0])
  assert(tex.includes('\n'+[n,...a,diff[0]].join('&')+'\\\\'))
 }
 assert.equal(count(80),9004552n)
 assert.equal(predict(80),9004040n)
 assert.equal(predict(80)-count(80),BigInt(details.previous))
 for(const {r,b,c} of details.rows){
  assert(tex.includes('\n'+onset[r]+'&10&'+r+'&'+b+'&'))
  let base=onset[r]
  while(base>26&&count(base-26)===predict(base-26))base-=26
  assert.equal(base,b)
  let v=c.map((_,i)=>count(base+26*i))
  for(const coefficient of c){
   assert.equal(v[0],BigInt(coefficient))
   v=v.slice(1).map((x,i)=>x-v[i])
  }
 }
 details.initial.forEach((x,i)=>assert.equal(count(i+1),BigInt(x)))
 console.log('Ten rows: six extensions, 26 least bases, 80 initial counts. At 80: actual 9004552, prediction 9004040.')
}
assert.equal(BigInt(expected[7].details.rows[3].c[0])+BigInt(expected[7].details.rows[3].c[1]),1823482n)
console.log('Classification, period witnesses and ten drift rows agree.')
assert.deepEqual(expected.map(x=>x.m),[1,2,3,4,5,6,7,8,9,10])
let nr=0,ni=0
for(const {m,degree,details,steps,uniform,same,mirror} of expected){
 if(steps){assert.equal(steps,({3:35,4:48,6:169,9:142})[m]);assert(tex.includes('K='+steps));continue}
 assert(tex.includes([m,same,mirror,uniform,details?.first??'---'].join('&')+'\\\\'))
 if(m===10){
  assert.equal(Math.max(...expected[9].onset),132)
  assert(tex.replace(/\\\\\n&&&&/g,' ').includes(degree.join(', ')))
  assert.equal(forward[9].values.filter(x=>x!==null).length,forward[9].scalarChecks)
 }
 const part=tables.split('## 高度 '+m+'\n')[1].split('\n## ')[0]
 const {initial,first,rows}=details
 assert.equal(first,initial.length+1)
 assert.equal(rows.length,degree.length)
 assert.equal(first,Math.max(...rows.map(x=>x.b))-degree.length+1)
 for(const {r,b,c} of rows){
  assert.equal(r,b%rows.length)
  assert.equal(degree[r],c.length-1)
  assert(part.includes('|'+[r,b,c.length-1,c.join(', ')].join('|')+'|'))
  assert(tex.includes([m,r,b,c.length-1,'\\raggedright '+c.join(', ')].join('&')+'\\tabularnewline'))
  nr++
 }
 if(!initial.length)continue
 assert(part.includes('\n'+initial.join(', ')+'。'))
 const lines=tex.split('Initial counts for \\(m='+m+'\\)')[1].split('\\end{tabular}')[0]
 for(let i=0;i<initial.length;i+=8)
  assert(lines.includes('\\(n='+(i+1)+'\\)&'+initial.slice(i,i+8).join('&')+'\\\\'))
 ni+=initial.length
 const last=rows[(first-1)%rows.length]
 assert.equal(last.b,first-1+rows.length)
 const prediction=last.c.reduce((a,x,i)=>a+(i%2?-1n:1n)*BigInt(x),0n)
 assert.notEqual(BigInt(initial.at(-1)),prediction)
 assert(tex.includes([m,first-1,initial.at(-1),prediction].join('&')+'\\\\'))
 if(m===5)assert.equal(Number(last.c[0])+Number(last.c[1]),219356)
}
assert.equal(nr,65);assert.equal(ni,118+expected[9].details.first-1)
console.log(nr,'coefficient rows and',ni,'initial counts agree with both tables. Five onset failures checked.')
if(process.argv.includes('--stdin')){
 const out=fs.readFileSync(0,'utf8')
 assert.deepEqual(out.trim().split('\n').map(JSON.parse),expected)
 console.log('Computed results match all ten records.')
}

