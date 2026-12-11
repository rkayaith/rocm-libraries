# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import os,sys,json,hashlib,time
os.environ['GENOVERHEAD_FASTPATH']='0'
W=Path(__file__).resolve().parents[1];sys.path.insert(0,str(Path(os.environ.get('CONV_SOURCE_ROOT',W/'checkout'))/'projects/hipblaslt/tensilelite'))
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig,IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0);assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++')
import copy, argparse, subprocess
parser=argparse.ArgumentParser();parser.add_argument('--last',type=int,default=17);parser.add_argument('--output',default='generated');parser.add_argument('--record',default='evidence/generated-records.json');parser.add_argument('--no-manifest',action='store_true');args=parser.parse_args()
rows=json.loads((W/'specs/chain-draft.json').read_text()); records=[]
config=json.loads((W/'specs/config.json').read_text())
(W/args.output).mkdir(parents=True,exist_ok=True)
manifest=dict(shape='32_6144_25600',M=25600,N=32,K=6144,slots=4,id='native-chain' if args.output=='generated' else 'native-'+args.output,sustained_required=True,variants=[dict(label='prod',spec='prod=plain:prod:0:0')])
for row in rows[:args.last+1]:
 config.update(row['params'])
 for mode in (1,0):
  c=copy.deepcopy(config);c.update(PostLoopStoreInNll=mode,MxOpts=row['mxopts'],MxDescriptorM=25600,MxDescriptorN=32)
  compact=any(x.startswith('AIHPBLAS-5999-compact-scales') for x in row['mxopts'])
  c['ProblemType']['MXBlockFreeA']=32 if compact else 1
  c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps))
  sol=Solution(c,False,True,False,assembler,caps,srcName='conv25600');assert sol.get('Valid'),sol.get('RejectReason')
  err,asm=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(sol.getKernels()[0]);assert not err,err
  name=f"{row['label']}-plsin{mode}.s";path=W/args.output/name;path.write_text(asm)
  subprocess.run(['/opt/rocm/llvm/bin/clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-c',str(path),'-o','/tmp/conv25600-check.o'],check=True,capture_output=True)
  sha=hashlib.sha256(asm.encode()).hexdigest();records.append(dict(label=row['label'],mode=mode,sha256=sha,params=c))
  label='g'+str(row['index'])+('_off' if mode==0 else '')
  layout='pc' if compact else ('p' if row['index']>=2 else 'plain')
  opts='asis=1'+(',asisgrid=1,block=256,p32=8/0x40080010' if config['WorkGroupMappingXCC']==8 else '')
  manifest['variants'].append(dict(label=label,spec=f'{label}={layout}:/workspace/{args.output}/{name}:200:0:{opts}',sha256=sha))
  print(row['label'],mode,sha,flush=True)
 manifest['variants'].append(dict(label='h'+str(row['index']),spec='h'+str(row['index'])+'='+row['hand_spec'].split('=',1)[1],sha256=row['hand_sha256']))
if not args.no_manifest: (W/'specs'/('generated-manifest.json' if args.output=='generated' else args.output+'-manifest.json')).write_text(json.dumps([manifest],indent=2)+'\n')
(W/args.record).write_text(json.dumps(records,indent=2,default=str)+'\n')
