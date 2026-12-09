# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import os, sys, json, subprocess as sp, hashlib, difflib, time, copy, contextlib, io, re
os.environ['GENOVERHEAD_FASTPATH']='0'
W=Path('/workspace');sys.path.insert(0,str(W/'generator/projects/hipblaslt/tensilelite'));sys.path.append('/opt/rocm/share/hipblaslt/tensilelite')
from tensilelite.SolutionStructs import Solution, ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig, IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0); assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++')
def build(flags,plsin,updates=None):
 c=json.loads((W/'specs/config.json').read_text());c.update(MaxOccupancy=40,StaggerU=0,InnerUnroll=1,PostLoopStoreInNll=plsin)
 c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps))
 if 'Mxfp8GenCompactScales' in flags:c['ProblemType']['MXBlockFreeA']=32
 c.update({f:True for f in flags});c.update(updates or {});s=Solution(c,False,True,False,assembler,caps,srcName='genpilot3')
 if not s.get('Valid'):return None,dict(valid=False,reason=s.get('RejectReason'))
 k=s.getKernels()[0];err,asm=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(k);assert not err,err
 return asm,k
if __name__=='__main__':
 from tensilelite.Common.GlobalParameters import defaultSolution
 opts=json.loads((W/'specs/optimizations.json').read_text());out=[]
 (W/'kernels').mkdir(exist_ok=True); (W/'results').mkdir(exist_ok=True)
 assert all(defaultSolution[q["flag"]] is False for q in opts)
 names=set()
 for plsin in [1,0]:
  prev=None
  for i in range(len(opts)+1):
   flags=[q['flag'] for q in opts[:i]]; label=opts[i-1]['label'] if i else 'tuned';t=time.monotonic()
   asm,k=build(flags,plsin);assert asm is not None,k;p=W/'kernels'/f'{label}-plsin{plsin}.s';p.write_text(asm)
   name=re.search(r"  - \.name: (.*)",asm)[1];assert name not in names,name;names.add(name)
   if not flags:assert hashlib.sha256(asm.encode()).hexdigest()=={1:"5c0c2e1582d9f6995baafa10a59466abd8e57267a4805f86fb8cff594cb5fdba",0:"2344481d00d6de04d57e4e5cf652f6c07a47ab13412e944ecb509530fa6a055d"}[plsin]
   p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(prev.splitlines(True),asm.splitlines(True),fromfile='previous',tofile='generated')) if prev else '')
   run=sp.run(['/opt/rocm/llvm/bin/clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcode-object-version=4','-mcpu=gfx950','-c',str(p),'-o',str(p.with_suffix('.o'))],capture_output=True,text=True);assert run.returncode==0,run.stderr
   sp.run(['/opt/rocm/llvm/bin/ld.lld','-shared',str(p.with_suffix('.o')),'-o',str(p.with_suffix('.co'))],check=True)
   r=dict(label=label,plsin=plsin,flags=flags,source_sha256=hashlib.sha256(asm.encode()).hexdigest(),parent_sha256=hashlib.sha256(prev.encode()).hexdigest() if prev else None,kernel_path=str(p.relative_to(W)),seconds=time.monotonic()-t,assembled=True,changed=prev!=asm)
   out.append(r);prev=asm;print('GENERATED',r,flush=True)
 (W/'results/generation.json').write_text(json.dumps(out,indent=2)+'\n')
 rejections=[]
 for i,q in enumerate(opts):
  capture=io.StringIO()
  with contextlib.redirect_stdout(capture),contextlib.redirect_stderr(capture):
   asm,k=build([v['flag'] for v in opts[:i+1]],1,dict(DepthU=128))
  assert asm is None,(q,k)
  rejections.append(dict(label=q['label'],invalid_updates=dict(DepthU=128),reason=k.get('reason'),diagnostic=capture.getvalue()))
 (W/'results/rejections.json').write_text(json.dumps(rejections,indent=2)+'\n')
 print('GENERATION_DONE',flush=True)
