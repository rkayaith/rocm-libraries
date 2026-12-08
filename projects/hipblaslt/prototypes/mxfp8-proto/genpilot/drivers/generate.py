from pathlib import Path
import sys,json,hashlib,subprocess as sp,time,copy,difflib,os,traceback
W=Path('/workspace');sys.path.insert(0,str(W/'generator/projects/hipblaslt/tensilelite'));sys.path.append('/opt/rocm/share/hipblaslt/tensilelite')
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig,IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0);assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++');LLVM='/opt/rocm/llvm/bin/'
def build(flags):
 c=json.loads((W/'specs/config.json').read_text());c.update(MaxOccupancy=40,StaggerU=0,InnerUnroll=1)
 c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps))
 c.update({f:True for f in flags});s=Solution(c,False,True,False,assembler,caps,srcName='genpilot');assert s.get('Valid'),s.get('RejectReason')
 k=s.getKernels()[0];err,asm=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(k);assert not err,err
 return asm,k
(W/'kernels').mkdir(exist_ok=True);(W/'results').mkdir(exist_ok=True)
t0=time.monotonic();raw,k=build([]);expected=(W/'reference/32_1280_4096-branch-tuned.s').read_text();diff=''.join(difflib.unified_diff(expected.splitlines(True),raw.splitlines(True),fromfile='branch',tofile='merged'));(W/'results/merged-tuned.diff').write_text(diff);(W/'kernels/tuned.s').write_text(raw)
audit=dict(byte_identical=raw==expected,sha256=hashlib.sha256(raw.encode()).hexdigest(),expected_sha256=hashlib.sha256(expected.encode()).hexdigest(),generation_seconds=time.monotonic()-t0);(W/'results/merged-tuned.json').write_text(json.dumps(audit,indent=2)+'\n');assert audit['byte_identical'],'merged generator changed tuned output'
if '--merge-only' in sys.argv:print('MERGED_TUNED_BYTE_IDENTICAL',audit,flush=True);sys.exit(0)
opts=json.loads((W/'specs/optimizations.json').read_text());out=[]
for i,r in enumerate(opts):
 t0=time.monotonic();asm,k=build([q['flag'] for q in opts[:i+1]]);p=W/'kernels'/f'{r["label"]}.s';p.write_text(asm);ref=(W/'reference'/f'32_1280_4096-{r["label"]}.s').read_text();d=W/'results'/f'{r["label"]}.diff';d.write_text(''.join(difflib.unified_diff(ref.splitlines(True),asm.splitlines(True),fromfile='assembly-chain',tofile='generated')));assert asm==ref,r['label']
 obj=p.with_suffix('.o');co=p.with_suffix('.co');run=sp.run([LLVM+'clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcode-object-version=4','-mcpu=gfx950','-c',str(p),'-o',str(obj)],capture_output=True,text=True);assert run.returncode==0,run.stderr;sp.run([LLVM+'ld.lld','-shared',str(obj),'-o',str(co)],check=True)
 r.update(generation_seconds=time.monotonic()-t0,byte_identical=True,source_sha256=hashlib.sha256(asm.encode()).hexdigest(),cumulative_flags=[q['flag'] for q in opts[:i+1]],kernel_path=str(p.relative_to(W)),comparison_diff=str(d.relative_to(W)),assembled=True);out.append(r);print('GENERATED_IDENTICAL',r['label'],flush=True)
(W/'results/generation.json').write_text(json.dumps(out,indent=2)+'\n')
# Assertions must fail if config, sequence order, or exact insertion point changes.
from tensilelite.GenPilot import emitGenPilot
checks=[]
for name,kk,source in [('wrong-config',dict(k,DepthU=128),raw),('missing-insertion',dict(k),raw.replace('label_Preload_Offset_Start:','missing_anchor:',1)),('non-prefix',dict(k,**{q['flag']:False for q in opts[:-1]}),raw)]:
 try:emitGenPilot(kk,source)
 except AssertionError as e:checks.append(dict(check=name,pass_=True,message=str(e)))
 else:raise AssertionError(name+' failed to reject')
checks.append(dict(check='all-flags-off',pass_=emitGenPilot({},raw)==raw));(W/'results/generator-assertions.json').write_text(json.dumps(checks,indent=2)+'\n');assert all(q['pass_'] for q in checks)
print('GENERATION_DONE',len(out),flush=True)
