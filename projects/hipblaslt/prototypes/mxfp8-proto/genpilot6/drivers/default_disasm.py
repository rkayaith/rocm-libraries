from pathlib import Path
import json,subprocess as sp
w=Path(__file__).resolve().parents[1]
n=json.loads((w/'results/chain8-full-std-r1.json').read_text())['variants']['prod']['kernel']
p=w/'kernels/default/32_1280_8192.elf'
syms=[]
for line in sp.check_output(['/dev/shm/rkayaith-mi355prep-20261207/rocm/llvm/bin/llvm-nm','--numeric-sort','--defined-only','--format=posix',str(p)],text=True).splitlines():
 a=line.split()
 if len(a)>=3 and a[1].upper()=='T':syms.append((a[0],int(a[2],16)))
start=next(v for name,v in syms if name==n)
end=min(v for name,v in syms if v>start and name.startswith(('Cijk_','gemm_')))
out=w/'results/default-kernel.disasm'
with out.open('w') as f:sp.run(['/dev/shm/rkayaith-mi355prep-20261207/rocm/llvm/bin/llvm-objdump','--disassemble','--mcpu=gfx950',f'--start-address={start}',f'--stop-address={end}',str(p)],stdout=f,check=True)
(w/'evidence/default-disassembly-range.json').write_text(json.dumps(dict(kernel=n,start=start,end=end,method='Exact kernel start to next kernel symbol; includes internal labels.'),indent=2)+'\n')
print(start,end,out.stat().st_size)
