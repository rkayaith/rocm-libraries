from pathlib import Path
import json,subprocess as sp,sys,hashlib
w=Path(__file__).resolve().parents[1]
tag=sys.argv[1] if len(sys.argv)>1 else 'chain15'
d=json.loads((w/f'results/{tag}-full-std-r1.json').read_text());v=d['variants']['prod'];n=v['kernel']
p=w/v['hsaco'];(w/'kernels/default').mkdir(parents=True,exist_ok=True)
(w/'evidence/default-provenance.json').write_text(json.dumps(v,indent=2)+'\n')
(w/'evidence/flydsl-provenance.json').write_text(json.dumps(dict(aiter_revision='78f416704fa989cc9db3765bcdccc10f89e8afb8',flydsl_version='0.4.0',source_audit='results/aiter-source-check.json',binding=d['flydsl_binding'],fixture=d['flydsl_fixture']),indent=2)+'\n')
syms=[]
for line in sp.check_output(['/opt/rocm/llvm/bin/llvm-nm','--numeric-sort','--defined-only','--format=posix',str(p)],text=True).splitlines():
 a=line.split()
 if len(a)>=3 and a[1].upper()=='T':syms.append((a[0],int(a[2],16)))
start=next(v for name,v in syms if name==n)
end=min(v for name,v in syms if v>start and name.startswith(('Cijk_','gemm_')))
out=w/'kernels/default/128_1280_4096.disasm'
with out.open('w') as f:sp.run(['/opt/rocm/llvm/bin/llvm-objdump','--disassemble','--mcpu=gfx950',f'--start-address={start}',f'--stop-address={end}',str(p)],stdout=f,check=True)
(w/'evidence/default-disassembly-range.json').write_text(json.dumps(dict(kernel=n,start=start,end=end,method='Exact kernel start to next kernel symbol; includes internal labels.'),indent=2)+'\n')
print(start,end,out.stat().st_size)
