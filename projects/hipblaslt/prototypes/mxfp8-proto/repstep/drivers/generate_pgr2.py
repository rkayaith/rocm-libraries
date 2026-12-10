# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Generate requested exact tiles with pinned Python source and CI rocisa/compiler."""
from pathlib import Path
import sys,json,hashlib,traceback,contextlib,io,os
W=Path('/workspace');G=W/'generator/projects/hipblaslt/tensilelite';sys.path.insert(0,'/opt/rocm/share/hipblaslt/tensilelite');sys.path.insert(0,str(G))
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig,IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0);assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++')
def serial(x):
 if hasattr(x,'toChar'):return x.toChar()
 if hasattr(x,'_state'):return serial(x._state)
 if isinstance(x,dict):return {str(k):serial(v) for k,v in x.items()}
 if isinstance(x,(list,tuple)):return [serial(v) for v in x]
 if isinstance(x,(str,int,float,bool)) or x is None:return x
 return str(x)
rows=json.loads((W/'specs/generation-manifest.json').read_text());previous={r['name']:r for r in json.loads((W/'results/generation-pgr2.json').read_text())} if (W/'results/generation-pgr2.json').exists() else {};out=[]
for r in rows:
 if os.environ.get('GEN_NAMES') and r['name'] not in os.environ['GEN_NAMES'].split(','):
  out.append(previous.get(r['name'],r));continue
 c=json.loads((W/r['config']).read_text());name=r['name'];d=W/'kernels/generated'/name;d.mkdir(parents=True,exist_ok=True)
 try:
  c.update(MaxOccupancy=40,StaggerU=0,InnerUnroll=1)
  c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps))
  diagnostic=io.StringIO()
  with contextlib.redirect_stdout(diagnostic):s=Solution(c,False,True,False,assembler,caps,srcName=name)
  r['solution_diagnostic']=diagnostic.getvalue();print(r['solution_diagnostic'],end='',flush=True)
  r.update(valid=bool(s.get('Valid')),reject_reason=serial(s.get('RejectReason')),resolved={k:serial(s.get(k)) for k in ['MacroTile0','MacroTile1','DepthU','NumThreads','MIWaveTile','MIWaveGroup','LocalSplitU','DirectToLdsA','DirectToLdsB','PrefetchGlobalRead']})
  (d/'state.json').write_text(json.dumps(serial(s._state),indent=2)+'\n')
  if r['valid']:
   k=s.getKernels()[0];writer=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True));err,asm=writer.getSourceFileString(k);r['writer_error']=err
   if not err:
    f=d/'kernel.s';f.write_text(asm);r.update(source=str(f.relative_to(W)),sha256=hashlib.sha256(f.read_bytes()).hexdigest())
   else:r['writer_diagnostic']=asm[:5000]
 except Exception as e:r.update(valid=False,exception=str(e),traceback=traceback.format_exc());print(traceback.format_exc(),flush=True)
 print(name,json.dumps({k:v for k,v in r.items() if k in ['valid','reject_reason','resolved','exception','writer_error']}),flush=True);out.append(r)
 (W/'results/generation-pgr2.json').write_text(json.dumps(out,indent=2)+'\n')
(W/'results/generation-pgr2.json').write_text(json.dumps(out,indent=2)+'\n')
print('GENERATION_DONE',len(out),flush=True)
