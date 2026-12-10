# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import copy,json,os,sys,hashlib,subprocess as sp
from pathlib import Path
W=Path(__file__).resolve().parents[1];R=Path(os.environ.get('CONV_ROOT',W/'checkout'));sys.path.insert(0,str(R/'projects/hipblaslt/tensilelite'))
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig,IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0);assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++')
chain=json.loads((W/'specs/chain.json').read_text());config=json.loads((W/'specs/config.json').read_text());out=[]
outdir=W/os.environ.get('CONV_OUT','kernels');outdir.mkdir(parents=True,exist_ok=True);(W/'results').mkdir(exist_ok=True)
if os.environ.get('CONV_ROW_LIMIT'):chain=chain[:int(os.environ['CONV_ROW_LIMIT'])]
for mode in (1,0):
 c=copy.deepcopy(config);c.update(MaxOccupancy=40,StaggerU=0,InnerUnroll=1,PostLoopStoreInNll=mode,MxDescriptorM=(4096 if os.environ.get("CONV_BASE")=="1" else 5120),MxDescriptorN=32,MxOpts=[])
 for q in chain:
  c.update(copy.deepcopy(q['params']))
  if q['opt'] and os.environ.get('CONV_ALL_OFF')!='1':c['MxOpts'].append(q['opt'])
  if 'AIHPBLAS-5999-compact-scales' in c['MxOpts']:c['ProblemType']['MXBlockFreeA']=32
  cc=copy.deepcopy(c);cc.update(matrixInstructionToMIParameters(cc['MatrixInstruction'],isa,64,ProblemType(cc['ProblemType'],False),[16,16,1],caps))
  s=Solution(cc,False,True,False,assembler,caps,srcName='conv5120');assert s.get('Valid'),(q['label'],s.get('RejectReason'))
  k=s.getKernels()[0];err,asm=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(k);assert not err,err
  p=outdir/f"{q['label']}-plsin{mode}.s";p.write_text(asm)
  sp.run(['/opt/rocm/llvm/bin/clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcode-object-version=4','-mcpu=gfx950','-c',str(p),'-o',str(p.with_suffix('.o'))],check=True)
  sp.run(['/opt/rocm/llvm/bin/ld.lld','-shared',str(p.with_suffix('.o')),'-o',str(p.with_suffix('.co'))],check=True)
  r=dict(label=q['label'],mode=mode,opt=q['opt'],params=q['params'],mxopts=list(c['MxOpts']),kernel_path=str(p.relative_to(W)),kernel_sha256=hashlib.sha256(asm.encode()).hexdigest(),threads=k['NumThreads'],mt=k['MacroTile0'],du=k['DepthU'],lds=k['LdsNumBytes']);out.append(r);(W/'results'/os.environ.get('CONV_RECORD','generation.json')).write_text(json.dumps(out,indent=2)+'\n');print('GENERATED',q['label'],mode,r['kernel_sha256'],flush=True)
print('GENERATION_DONE',len(out),flush=True)
