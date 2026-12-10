# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import os,sys,json,hashlib,time
os.environ['GENOVERHEAD_FASTPATH']='0'
W=Path(__file__).resolve().parents[1];sys.path.insert(0,str(Path(os.environ.get('CONV_SOURCE_ROOT',str(W/'checkout')))/'projects/hipblaslt/tensilelite'))
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig,IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0);assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++')

records=[]
for xcc,nt in [(2,4),(8,4),(8,0)]:
 for mode in (1,0):
  c=json.loads((W/'specs/config.json').read_text());c.update(WorkGroupMappingXCC=xcc,NonTemporalD=nt,PostLoopStoreInNll=mode,MxOpts=[],MxDescriptorM=25600,MxDescriptorN=32)
  c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps))
  sol=Solution(c,False,True,False,assembler,caps,srcName='conv25600');assert sol.get('Valid')
  err,asm=KernelWriterAssembly(assembler,DebugConfig()).getSourceFileString(sol.getKernels()[0]);assert not err
  records.append(dict(xcc=xcc,nt=nt,mode=mode,sha256=hashlib.sha256(asm.encode()).hexdigest()))
(W/'evidence'/('alloff-'+os.environ.get('CONV_OFF_TAG','candidate')+'.json')).write_text(json.dumps(records,indent=2)+'\n')
print(records)
