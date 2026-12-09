# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import sys,json,traceback,contextlib,io
W=Path('/workspace');sys.path.insert(0,'/opt/rocm/share/hipblaslt/tensilelite');sys.path.insert(0,str(W/'generator/projects/hipblaslt/tensilelite'))
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig,IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0);assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++');out=[]
def serial(x):
 if hasattr(x,'toChar'):return x.toChar()
 if hasattr(x,'_state'):return serial(x._state)
 if isinstance(x,dict):return {str(k):serial(v) for k,v in x.items()}
 if isinstance(x,(list,tuple)):return [serial(v) for v in x]
 if isinstance(x,(str,int,float,bool)) or x is None:return x
 return str(x)
for width in [2,4,8]:
 c=json.loads((W/'specs/remap-base.json').read_text());c.update(StoreRemapVectorWidth=width,PostLoopStoreInNll=1)
 name='srvw'+str(width);(W/'specs'/f'{name}-config.json').write_text(json.dumps(c,indent=2)+'\n');r=dict(requested_width=width)
 try:
  c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps));log=io.StringIO()
  with contextlib.redirect_stdout(log):s=Solution(c,False,True,False,assembler,caps,srcName=name)
  r.update(valid=bool(s.get('Valid')),diagnostic=log.getvalue(),resolved={k:serial(s.get(k)) for k in ['StoreRemapVectorWidth','PostLoopStoreInNll','SourceSwap','VectorWidthA','VectorWidthB','LdsNumBytes','MacroTile0','MacroTile1']});(W/'specs'/f'{name}-state.json').write_text(json.dumps(serial(s._state),indent=2)+'\n')
  if r['valid']:
   err,asm=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(s.getKernels()[0]);r['writer_error']=err
   if not err:(W/'kernels'/f'{name}-generated.s').write_text(asm)
 except Exception as e:r.update(exception=str(e),traceback=traceback.format_exc())
 out.append(r);print(name,json.dumps(r),flush=True)
(W/'results/remap-generation.json').write_text(json.dumps(out,indent=2)+'\n')
