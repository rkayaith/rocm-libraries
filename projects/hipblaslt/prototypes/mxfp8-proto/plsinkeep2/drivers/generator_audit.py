# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,sys
W=Path('/workspace');G=W/'generator';root=G/'projects/hipblaslt/tensilelite'
records=[dict(path=str(p.relative_to(G)),sha256=hashlib.sha256(p.read_bytes()).hexdigest()) for p in sorted(G.rglob('*')) if p.is_file() and p.suffix=='.py']
(W/'specs/generator-source-hashes.json').write_text(json.dumps(records,indent=2)+'\n')
p=root/'tensilelite/SolutionStructs/Solution.py';s=p.read_text();a=s.index('def assignPostLoopStoreInNll');b=s.find('\n  def ',a+10)
(W/'specs/generator-plsin-eligibility.txt').write_text(s[a:b])
# The native remap config differs only in requested SRVW from the recorded base.
sys.path.insert(0,'/opt/rocm/share/hipblaslt/tensilelite');sys.path.insert(0,str(root))
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0);asm=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++')
c=json.loads((W/'specs/remap-base.json').read_text());c['PostLoopStoreInNll']=1
c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps));sol=Solution(c,False,True,False,asm,caps,srcName='plsinkeep2-base');assert sol['Valid']
def serial(x):
 if hasattr(x,'toChar'):return x.toChar()
 if hasattr(x,'_state'):return serial(x._state)
 if isinstance(x,dict):return {str(k):serial(v) for k,v in x.items()}
 if isinstance(x,(list,tuple)):return [serial(v) for v in x]
 if isinstance(x,(str,int,float,bool)) or x is None:return x
 return str(x)
(W/'specs/25600-generator-state.json').write_text(json.dumps(serial(sol._state),indent=2)+'\n')
print('GENERATOR_AUDIT_DONE',len(records))
