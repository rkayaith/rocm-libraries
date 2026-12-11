# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import copy, hashlib, json, os, sys
from pathlib import Path
W=Path(__file__).resolve().parents[1]; R=W.parent
root=Path(os.environ.get('MXBASE_ROOT', W/'checkout'))
expected_root=Path(os.environ.get('MXBASE_EXPECTED_ROOT', W/'checkout'))
sys.path.insert(0,str(root/'projects/hipblaslt/tensilelite'))
from tensilelite.SolutionStructs import Solution, ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig, IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0); assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++')
level=int(os.environ.get('MXBASE_LEVEL','17')); base=os.environ.get('MXBASE_BASE')=='1'
allowed=set(os.environ['CONV_ALLOWED'].split(',')) if 'CONV_ALLOWED' in os.environ else None
records=[]
parameter_off=os.environ.get('MXBASE_PARAMETER_OFF')=='1'
allow_miarch=os.environ.get('MXBASE_ALLOW_MIARCH')=='1'
for case,pilot,tag in [('m4096-n32-k1280',105,'n32'),('m8192-n32-k1280',6,'chain8'),('m4096-n128-k1280',107,'n128')]:
 p=R/(f'genpilot{pilot}' if pilot<100 else 'genfold')
 spec=json.loads((W/'specs/accepted-specs.json').read_text())[case]
 config=spec['config'];chain=spec['chain']
 accepted=json.loads((expected_root/'projects/hipblaslt/prototypes/mxopt'/case/'results.json').read_text())
 rows={q['label']:q for q in accepted['rows']}
 for mode in (1,0):
  updates={'ProblemType':copy.deepcopy(config['ProblemType'])}
  if pilot==105: updates['ProblemType']['ActivationType']='none'
  flags=[]
  for q in chain:
   if pilot==107 and q['label']=='tuned': updates['MatrixInstruction']=[16,16,128,1,1,2,2,1,2]
   if q.get('flag'): flags.append(q['flag'])
   flags.extend(q.get('extra_flags',[])); updates.update(copy.deepcopy(q['updates']))
   if q['label'] not in rows: continue
   row=rows[q['label']]
   if parameter_off and row['opt'] is not None:continue
   if allowed is not None and not {x.split('.')[0] for x in row['mxopts']} <= allowed: continue
   c=copy.deepcopy(config); c.update(MaxOccupancy=40,StaggerU=0,InnerUnroll=1,PostLoopStoreInNll=mode); c.update(copy.deepcopy(updates))
   if 'Mxfp8GenCompactScales' in flags and not parameter_off: c['ProblemType']['MXBlockFreeA']=32
   if parameter_off: c['ProblemType']['MXBlockFreeA']=config['ProblemType'].get('MXBlockFreeA', 1)
   if not base: c.update(MxOpts=[] if parameter_off else row['mxopts'],MxDescriptorM=accepted['M'],MxDescriptorN=accepted['N'])
   c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps))
   s=Solution(c,False,True,False,assembler,caps,srcName='mxbase'); assert s.get('Valid'),(case,q['label'],s.get('RejectReason'))
   err,asm=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(s.getKernels()[0]); assert not err,err
   expected=expected_root/'projects/hipblaslt/prototypes/mxopt'/case/'kernels'/f"{q['label']}-plsin{mode}.s"
   out=W/'verification'/os.environ.get('MXBASE_RUN','tip')/case;out.mkdir(parents=True,exist_ok=True);(out/expected.name).write_text(asm)
   record=dict(case=case,label=q['label'],mode=mode,miarchvgpr=s.get('MIArchVgpr',False),mxopts=row['mxopts'],sha256=hashlib.sha256(asm.encode()).hexdigest(),expected_sha256=hashlib.sha256(expected.read_bytes()).hexdigest(),match=asm.encode()==expected.read_bytes());records.append(record)
   print(json.dumps(record),flush=True)
case='m5120-n32-k2048'
config=json.loads((W/'specs/accepted5120-config.json').read_text())
chain=json.loads((W/'specs/accepted5120-chain.json').read_text())
for mode in (1,0):
 c=copy.deepcopy(config);c.update(MaxOccupancy=40,StaggerU=0,InnerUnroll=1,PostLoopStoreInNll=mode,MxDescriptorM=5120,MxDescriptorN=32,MxOpts=[])
 for q in chain:
  c.update(copy.deepcopy(q['params']))
  if q['opt']:c['MxOpts'].append(q['opt'])
  if 'AIHPBLAS-5999-compact-scales' in c['MxOpts']:c['ProblemType']['MXBlockFreeA']=32
  if allowed is not None and not {x.split('.')[0] for x in c['MxOpts']} <= allowed:continue
  cc=copy.deepcopy(c);cc.update(matrixInstructionToMIParameters(cc['MatrixInstruction'],isa,64,ProblemType(cc['ProblemType'],False),[16,16,1],caps))
  sol=Solution(cc,False,True,False,assembler,caps,srcName='conv25600');assert sol.get('Valid'),sol.get('RejectReason')
  err,asm=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(sol.getKernels()[0]);assert not err,err
  expected=expected_root/'projects/hipblaslt/prototypes/mxopt'/case/'kernels'/f"{q['label']}-plsin{mode}.s"
  out=W/'verification'/os.environ.get('MXBASE_RUN','tip')/case;out.mkdir(parents=True,exist_ok=True);(out/expected.name).write_text(asm)
  record=dict(case=case,label=q['label'],mode=mode,mxopts=list(c['MxOpts']),sha256=hashlib.sha256(asm.encode()).hexdigest(),expected_sha256=hashlib.sha256(expected.read_bytes()).hexdigest(),match=asm.encode()==expected.read_bytes());records.append(record);print(json.dumps(record),flush=True)
case='m25600-n32-k6144'
config=json.loads((W/'specs/accepted25600-config.json').read_text())
chain=json.loads((W/'specs/accepted25600-chain.json').read_text())
for q in chain:
 config.update(copy.deepcopy(q['params']))
 if allowed is not None and not {x.split('.')[0] for x in q['mxopts']} <= allowed:continue
 if allowed is not None and 'lds-ring.mt128' in q['mxopts'] and 'preshuffle-to-registers' not in allowed:continue
 for mode in (1,0):
  c=copy.deepcopy(config);c.update(PostLoopStoreInNll=mode,MxOpts=q['mxopts'],MxDescriptorM=25600,MxDescriptorN=32)
  c['ProblemType']['MXBlockFreeA']=32 if any(x.startswith('AIHPBLAS-5999-compact-scales') for x in q['mxopts']) else 1
  c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps))
  sol=Solution(c,False,True,False,assembler,caps,srcName='conv25600');assert sol.get('Valid'),sol.get('RejectReason')
  err,asm=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(sol.getKernels()[0]);assert not err,err
  expected=expected_root/'projects/hipblaslt/prototypes/mxopt'/case/'kernels/generated'/f"{q['label']}-plsin{mode}.s"
  out=W/'verification'/os.environ.get('MXBASE_RUN','tip')/case;out.mkdir(parents=True,exist_ok=True);(out/expected.name).write_text(asm)
  record=dict(case=case,label=q['label'],mode=mode,mxopts=q['mxopts'],sha256=hashlib.sha256(asm.encode()).hexdigest(),expected_sha256=hashlib.sha256(expected.read_bytes()).hexdigest(),match=asm.encode()==expected.read_bytes());records.append(record);print(json.dumps(record),flush=True)
for descriptor_m in (1152,1792):
 case=f'm{descriptor_m}-n32-k5120-mt16x16'
 directory=expected_root/'projects/hipblaslt/prototypes/mxopt'/case
 config=json.loads((directory/'drivers/specs/config.json').read_text())
 chain=json.loads((directory/'drivers/specs/chain.json').read_text())
 for row in chain:
  config.update(copy.deepcopy(row['params']))
  if allowed is not None and not {x.split('.')[0] for x in row['mxopts']} <= allowed:continue
  for mode in (1,0):
   c=copy.deepcopy(config);c.update(PostLoopStoreInNll=mode,MxOpts=row['mxopts'],MxDescriptorM=descriptor_m,MxDescriptorN=32)
   c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps))
   sol=Solution(c,False,True,False,assembler,caps,srcName='convmt16');assert sol.get('Valid'),sol.get('RejectReason')
   err,asm=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(sol.getKernels()[0]);assert not err,err
   expected=directory/'kernels/generated'/f"{row['label']}-plsin{mode}.s"
   out=W/'verification'/os.environ.get('MXBASE_RUN','tip')/case;out.mkdir(parents=True,exist_ok=True);(out/expected.name).write_text(asm)
   record=dict(case=case,label=row['label'],mode=mode,mxopts=row['mxopts'],sha256=hashlib.sha256(asm.encode()).hexdigest(),expected_sha256=hashlib.sha256(expected.read_bytes()).hexdigest(),match=asm.encode()==expected.read_bytes());records.append(record);print(json.dumps(record),flush=True)
(W/'verification'/f"{os.environ.get('MXBASE_RUN','tip')}.json").write_text(json.dumps(records,indent=2)+'\n')
assert parameter_off or all(x['match'] or (allow_miarch and x['label']=='miarchvgpr_generated') for x in records),[x for x in records if not x['match']]
print(f'PASS {len(records)} byte-identical kernels',flush=True)
