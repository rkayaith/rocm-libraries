# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""CPU-only config recovery, branch generation and assembly; never opens a GPU."""
from pathlib import Path
import sys,json,re,hashlib,subprocess as sp,traceback,contextlib,io,copy
W=Path('/workspace');G=W/'generator/projects/hipblaslt/tensilelite';sys.path.insert(0,str(G));sys.path.insert(0,'/opt/rocm/lib/hipblaslt')
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.SolutionStructs.Naming import getParameterNameAbbreviation as abbr,getParameterValueAbbreviation as valabbr
from tensilelite.Common.GlobalParameters import defaultSolution
from tensilelite.Common.ValidParameters import validParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig,IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0);assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++');LLVM='/opt/rocm/llvm/bin/'
def serial(x):
 if hasattr(x,'toChar'):return x.toChar()
 if hasattr(x,'_state'):return serial(x._state)
 if isinstance(x,dict):return {str(k):serial(v) for k,v in x.items()}
 if isinstance(x,(list,tuple)):return [serial(v) for v in x]
 if isinstance(x,(str,int,float,bool)) or x is None:return x
 return str(x)
def disassemble(co,name):
 t=sp.check_output([LLVM+'llvm-objdump','-t',str(co)],text=True)
 fns=sorted({int(m[1],16):m[2] for m in re.finditer(r'^([0-9a-f]{16})\s.*\sF\s+\.text\s+[0-9a-f]+\s+(?:\.\w+\s+)?(\S+)$',t,re.M)}.items());i=next(i for i,(_,n) in enumerate(fns) if n==name);a=fns[i][0];flags=[f'--start-address={a:#x}']+([f'--stop-address={fns[i+1][0]:#x}'] if i+1<len(fns) else [])
 return sp.check_output([LLVM+'llvm-objdump','-d','--mcpu=gfx950',*flags,str(co)],text=True)
def name_of(text):
 m=re.search(r'^\.amdhsa_kernel (\S+)',text,re.M) or re.search(r'// Kernel: (\S+)',text) or re.search(r'<(Cijk[^>]+)>:',text)
 assert m,'no kernel name';return m[1]

out=[]
for p in sorted((W/'specs').glob('*-config.json')):
 c=json.loads(p.read_text());c['PostLoopStoreInNll']=True
 c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps))
 log=io.StringIO()
 with contextlib.redirect_stdout(log):s=Solution(c,False,True,False,assembler,caps,srcName=p.stem)
 assert s.get('Valid'),log.getvalue()
 writer=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True));err,asm=writer.getSourceFileString(s.getKernels()[0]);assert not err
 name=p.stem.removesuffix('-config');q=W/'generated'/name;q.mkdir(parents=True,exist_ok=True)
 (q/'kernel.s').write_text(asm);(q/'state.json').write_text(json.dumps(serial(s._state),indent=2)+'\n')
 (q/'config.json').write_text(json.dumps(c,indent=2)+'\n')
 out.append(dict(id=name,generator_commit='0dc576dd7fcbe34f99044e09748805557abd2e05',settings={'PostLoopStoreInNll':True},source=str((q/'kernel.s').relative_to(W)),sha256=hashlib.sha256(asm.encode()).hexdigest(),config=str((q/'config.json').relative_to(W)),state=str((q/'state.json').relative_to(W))))
 print('GENERATED',name,len(asm),flush=True)
(W/'evidence/generation.json').write_text(json.dumps(out,indent=2)+'\n')
