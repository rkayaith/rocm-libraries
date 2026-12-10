# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import os, sys, json, subprocess as sp, hashlib, difflib, time, copy, contextlib, io, re
os.environ['GENOVERHEAD_FASTPATH']='0'
W=Path('/workspace');sys.path.insert(0,str(Path(os.environ.get('GENPILOT_GENERATOR_ROOT','/workspace/generator'))/'projects/hipblaslt/tensilelite'));sys.path.append('/opt/rocm/share/hipblaslt/tensilelite')
from tensilelite.SolutionStructs import Solution, ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig, IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0); assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++')
def build(flags,plsin,updates=None,config=None):
 c=config or json.loads((W/'specs/config.json').read_text());c.update(Mxfp8GenDescriptorM=4096,Mxfp8GenDescriptorN=128,MaxOccupancy=40,StaggerU=0,InnerUnroll=1,PostLoopStoreInNll=plsin)
 c.update(updates or {})
 c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps))
 if 'Mxfp8GenCompactScales' in flags:c['ProblemType']['MXBlockFreeA']=32
 c.update({f:True for f in flags});s=Solution(c,False,True,False,assembler,caps,srcName='genpilot7')
 if not s.get('Valid'):return None,dict(valid=False,reason=s.get('RejectReason'))
 k=s.getKernels()[0];err,asm=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(k);assert not err,err
 return asm,k
if __name__=='__main__':
 from tensilelite.Common.GlobalParameters import defaultSolution
 chain=json.loads((W/'specs/chain.json').read_text());out=[];alloff=[]
 (W/'chain17-kernels').mkdir(exist_ok=True);(W/'results').mkdir(exist_ok=True)
 assert all(defaultSolution[q.get('flag')] is False for q in chain if q.get('flag'))
 for mode in [1,0]:
  asm,k=build([],mode)
  sha=hashlib.sha256(asm.encode()).hexdigest()
  # new shape baseline hash retained for later inherited-source comparison
  expected={1:'5c0c2e1582d9f6995baafa10a59466abd8e57267a4805f86fb8cff594cb5fdba',0:'2344481d00d6de04d57e4e5cf652f6c07a47ab13412e944ecb509530fa6a055d'}[mode]
  (W/'chain17-kernels'/f'all-off-plsin{mode}.s').write_text(asm);alloff.append(dict(plsin=mode,sha256=sha))
  flags=[];updates={'ProblemType':dict(json.loads((W/'specs/config.json').read_text())['ProblemType'])};prev=None
  for q in chain:
   if q['label']=='tuned':updates['MatrixInstruction']=[16,16,128,1,1,2,2,1,2]
   if q.get('flag'):flags.append(q.get('flag'))
   flags.extend(q.get('extra_flags',[]))
   updates.update(q['updates']);t=time.monotonic();asm,k=build(flags,mode,updates);assert asm is not None,k
   p=W/'chain17-kernels'/f"{q['label']}-plsin{mode}.s";p.write_text(asm)
   p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(prev.splitlines(True),asm.splitlines(True),fromfile='previous',tofile='generated')) if prev else '')
   sp.run(['/opt/rocm/llvm/bin/clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcode-object-version=4','-mcpu=gfx950','-c',str(p),'-o',str(p.with_suffix('.o'))],check=True)
   sp.run(['/opt/rocm/llvm/bin/ld.lld','-shared',str(p.with_suffix('.o')),'-o',str(p.with_suffix('.co'))],check=True)
   r=dict(label=q['label'],plsin=mode,flags=list(flags),updates=copy.deepcopy(updates),source_sha256=hashlib.sha256(asm.encode()).hexdigest(),parent_sha256=hashlib.sha256(prev.encode()).hexdigest() if prev else None,kernel_path=str(p.relative_to(W)),threads=k["NumThreads"],macro_tile0=k["MacroTile0"],seconds=time.monotonic()-t,assembled=True,changed=prev!=asm)
   out.append(r);prev=asm;print('GENERATED',q['label'],mode,r['source_sha256'],flush=True)
 (W/'results/chain17-generation.json').write_text(json.dumps(out,indent=2)+'\n');(W/'results/chain17-all-off.json').write_text(json.dumps(alloff,indent=2)+'\n')
 print('GENERATION_DONE',flush=True)
