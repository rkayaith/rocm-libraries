# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Emit every configured chain row using native generator hooks."""
from pathlib import Path
import os,sys,json,hashlib,copy
os.environ['GENOVERHEAD_FASTPATH']='0'
W=Path(__file__).resolve().parents[1];sys.path.insert(0,str(Path(os.environ.get('MXBASE_ROOT',W/'checkout'))/'projects/hipblaslt/tensilelite'))
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.SolutionStructs.Validators import Subtile
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig,IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
from tensilelite.Components.Subtile.Kernel import TileInfo,selectABGeometry
isa=IsaVersion(9,5,0);assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++')
out=[]
evidence=Path(os.environ.get('GEN_EVIDENCE', 'evidence')); (W/evidence).mkdir(parents=True,exist_ok=True)
rows=json.loads((W/os.environ.get('GEN_SPEC','specs/generation.json')).read_text())
for row in rows:
 name=row['name']
 if os.environ.get('GEN_ROWS') and name not in os.environ['GEN_ROWS'].split(','):continue
 for mode in [1,0]:
  c=copy.deepcopy(row['config']);c['PostLoopStoreInNll']=mode
  if os.environ.get('GEN_PARAMETER_OFF') == '1':c['MxOpts']=[];c['ProblemType']['MXBlockFreeA']=1
  c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps))
  s=Solution(c,False,True,False,assembler,caps,srcName='conv512');r=dict(row=row,name=name,requested_plsin=mode,valid=s.get('Valid'),reason=s.get('RejectReason'),params=c,resolved={k:s.get(k) for k in ['_GlobalAccumulation','PostLoopStoreInNll','_PostLoopStoreInNll','GlobalSplitUAlgorithm','WaveSeparateGlobalReadB','NumThreads','MacroTile0','MacroTile1']})
  if s.get('Valid'):
   k=s.getKernels()[0];r['geometry']={tc:{key:getattr(TileInfo(selectABGeometry(k,tc),tc,None,k),key) for key in ['loadRatioGR','localSubtileGrid','globalSubtileGrid','subtileSize','numGRPerSubtile','numGRTotal']} for tc in ['A','B']}
   e,asm=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(k)
   r['error']=e
   assert e == 0, r
   if not e:
    p=W/evidence/f'{name}-plsin{mode}.s';p.write_text(asm);r.update(kernel=str(p.relative_to(W)),sha256=hashlib.sha256(asm.encode()).hexdigest())
  out.append(r);print(json.dumps(r,default=str),flush=True)
(W/evidence/'generated-chain.json').write_text(json.dumps(out,indent=2,default=str)+'\n')

