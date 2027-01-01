"""Offline reproduction. Python >=3.10, Lean 4.33.1, no external modules."""
from pathlib import Path
from subprocess import run, PIPE, STDOUT
import argparse, os, sys, re, json
root = Path(__file__).resolve().parent
ap=argparse.ArgumentParser()
ap.add_argument('--lean',default='lean')
ap.add_argument('--skip-lean',action='store_true')
ap.add_argument('--levels',type=int,default=3)
args=ap.parse_args()
env=dict(os.environ,LEAN_PATH=str(root),TMP=str(root),TEMP=str(root),TMPDIR=str(root))
def call(*cmd):
    print('+',' '.join(cmd),flush=True)
    result=run(cmd,cwd=root,env=env,stdout=PIPE,stderr=STDOUT,encoding='utf8',errors='replace')
    print(result.stdout,flush=True)
    result.check_returncode()
    if any(s in result.stdout for s in ('sorryAx','native_decide','Lean.trustCompiler')):
        raise ValueError('unexpected axiom')
for f in ['brute.py','verify.py','second.py','signed.py','parity7.py']:
    call(sys.executable,'-B',f)
call(sys.executable,'-B','near.py','--levels',str(args.levels))
src=(root/'Newton.lean').read_text(encoding='utf-8-sig')
data=json.loads((root/'results.json').read_text())
sample=list(map(int,re.findall('[0-9]+',src.split('def sample',1)[1].split('#[',1)[1].split(']',1)[0])))
if sample != [0]+data['count'][:117]: raise ValueError('Lean/Python scalar sample mismatch')
print('Lean scalar sample matches Python.')
if not args.skip_lean:
    call(sys.executable,'-B','rows.py','--check')
    call(sys.executable,'-B','check_incoming.py')
    call(sys.executable,'-B','build_cert.py')
    call(args.lean,'--version')
    for name in ['Propagation','Newton','Main','Signed','Sharp','Bounds','Grid','Encoding','Enumeration','Optimal','GridTheorem','Fast','Numeric','Packed','Cert','EdgeRule','SampleCert','Remaining','ZeroStep','WindowsCert','Tight','Reduced']:
        output=['-o',name+'.olean'] if name in ['Propagation','Newton','Main','Grid','Encoding','Enumeration','Optimal','GridTheorem','Fast','Numeric','Packed','Cert','EdgeRule','SampleCert','Remaining','ZeroStep','WindowsCert','Tight','Reduced'] else []
        call(args.lean,*output,name+'.lean')
    call(sys.executable,'-B','build6.py')
    call(sys.executable,'-B','batches6.py')
    for name in ['Lane','Backward','Pilot244','Words6','Digits6','Checks6','Meta6',
                 'Edges6','Sound6','Finish6','Threshold6','Period6','Steps6','Order6','Unconditional','Layer7','Modular7','Reflection7']:
        call(args.lean,'-j2','-o',name+'.olean',name+'.lean')
    call(args.lean,'--run','Replay.lean')
print('All selected checks passed.')
