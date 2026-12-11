# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import os,sys,copy,hashlib,json
from pathlib import Path
W=Path(__file__).resolve().parents[1];R=W.parent;root=Path(os.environ.get('CONV_ROOT',W/'checkout'));sys.path.insert(0,str(root/'projects/hipblaslt/tensilelite'))
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig,IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0);assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++');records=[]
base=os.environ.get('CONV_BASE')=='1'
for case,pilot,tag in [('m4096-n32-k1280',105,'n32'),('m8192-n32-k1280',6,'chain8'),('m4096-n128-k1280',107,'n128')]:
 spec=json.loads((W/'drivers/accepted-specs.json').read_text())[case];config=spec['config'];chain=spec['chain'];accepted=json.loads((W/'checkout/projects/hipblaslt/prototypes/mxopt'/case/'results.json').read_text());rows={q['label']:q for q in accepted['rows']}
 for mode in (1,0):
  updates={'ProblemType':copy.deepcopy(config['ProblemType'])}
  if pilot==105:updates['ProblemType']['ActivationType']='none'
  flags=[]
  for q in chain:
   if pilot==107 and q['label']=='tuned':updates['MatrixInstruction']=[16,16,128,1,1,2,2,1,2]
   if q.get('flag'):flags.append(q['flag'])
   flags.extend(q.get('extra_flags',[]));updates.update(copy.deepcopy(q['updates']))
   if q['label'] not in rows:continue
   row=rows[q['label']]
   if base and row['mxopts']:continue
   if os.environ.get('CONV_ALLOWED') is not None and not {o.split('.')[0] for o in row['mxopts']} <= set(os.environ['CONV_ALLOWED'].split(',')):continue
   c=copy.deepcopy(config);c.update(MaxOccupancy=40,StaggerU=0,InnerUnroll=1,PostLoopStoreInNll=mode);c.update(copy.deepcopy(updates))
   if 'Mxfp8GenCompactScales' in flags and not base:c['ProblemType']['MXBlockFreeA']=32
   if base:c['ProblemType']['MXBlockFreeA']=config['ProblemType'].get('MXBlockFreeA',1)
   c.update(MxOpts=[] if base else row['mxopts'],MxDescriptorM=accepted['M'],MxDescriptorN=accepted['N']);c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps))
   s=Solution(c,False,True,False,assembler,caps,srcName='conv5120');assert s.get('Valid'),(case,q['label'],s.get('RejectReason'));err,asm=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(s.getKernels()[0]);assert not err,err
   expected=W/'checkout/projects/hipblaslt/prototypes/mxopt'/case/'kernels'/f"{q['label']}-plsin{mode}.s";out=W/os.environ.get('CONV_ACCEPTED_OUT','accepted-kernels')/case;out.mkdir(parents=True,exist_ok=True);(out/expected.name).write_text(asm)
   rec=dict(case=case,label=q['label'],mode=mode,sha256=hashlib.sha256(asm.encode()).hexdigest(),expected_sha256=hashlib.sha256(expected.read_bytes()).hexdigest(),match=asm.encode()==expected.read_bytes());records.append(rec);print(json.dumps(rec),flush=True)
(W/'results'/os.environ.get('CONV_ACCEPTED_RECORD',('parameter-identity.json' if base else 'accepted-identity.json'))).write_text(json.dumps(records,indent=2)+'\n');assert all(r['match'] for r in records);print('PASS',len(records),flush=True)
