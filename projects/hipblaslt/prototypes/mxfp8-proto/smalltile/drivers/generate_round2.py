# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Unmodified branch config sweep; no assembly edits or guard bypasses."""
from pathlib import Path
import sys,json,copy,itertools,contextlib,io,traceback,hashlib,subprocess as sp
W=Path('/workspace');sys.path.insert(0,str(W/'generator/projects/hipblaslt/tensilelite'));sys.path.append('/opt/rocm/share/hipblaslt/tensilelite')
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Common.ValidParameters import validParameters
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig,IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
sys.path.insert(0,str(W/'patches'));import hazscan
isa=IsaVersion(9,5,0); assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++')
def serial(x):
 if hasattr(x,'toChar'):return x.toChar()
 if hasattr(x,'_state'):return serial(x._state)
 if isinstance(x,dict):return {str(k):serial(v) for k,v in x.items()}
 if isinstance(x,(list,tuple)):return [serial(v) for v in x]
 if isinstance(x,(str,int,float,bool)) or x is None:return x
 return str(x)
rows=[]
for f in sorted((W/'specs').glob('*-base.json')):
 if f.stem.startswith(('1152_','1792_')):continue
 M,N,K=map(int,f.stem.removesuffix('-base').split('_'));base=json.loads(f.read_text());tiles=[(16,16),(16,32),(32,16),(32,32)] if N==32 else [(16,16),(16,32),(32,16),(32,64),(16,64),(32,32)]
 for mt0,mt1 in tiles:
  geometries=[(mt0//16,mt1//16,1,1)]
  if mt0%32==0:geometries.append((mt0//32,mt1//16,2,1))
  if mt1%32==0:geometries.append((mt0//16,mt1//32,1,2))
  for (wt0,wt1,wg0,wg1),du,lsu,dp in itertools.product(geometries,[128,256,512,1024],[1,2,4],[True]):
   ident=f'r2-{M}_{N}_{K}-mt{mt0}x{mt1}-wt{wt0}x{wt1}-wg{wg0}x{wg1}-du{du}-lsu{lsu}'+('-dp' if dp else '-tuned-split')
   c=copy.deepcopy(base);c.update(MatrixInstruction=[16,16,128,1,1,wt0,wt1,wg0,wg1],ISA=[9,5,0],DepthU=du,LocalSplitU=lsu,PrefetchGlobalRead=2)
   c.pop('PostLoopStoreInNll',None)
   if dp:c.update(TileProcessingStrategy='None',GlobalSplitU=1)
   p=W/'specs'/f'{ident}.json';p.write_text(json.dumps(c,indent=2)+'\n')
   y=dict(GlobalParameters=dict(PrintSolutionRejectionReason=True,KeepBuildTmp=True,MXScaleFormat=1),BenchmarkProblems=[[c['ProblemType'],dict(ForkParameters=[{k:[v]} for k,v in c.items() if k in validParameters and k!='ISA']+[{'WorkGroup':[[16,16,lsu]]}],BenchmarkFinalParameters=[dict(ProblemSizes=[dict(Exact=[M,N,1,K])]),{'BiasTypeArgs':['B']},{'ActivationArgs':[[{'Enum':'none'}]]}])]])
   import yaml;(p.with_suffix('.yaml')).write_text('# Copyright Advanced Micro Devices, Inc., or its affiliates.\n# SPDX-License-Identifier: MIT\n'+yaml.safe_dump(y,sort_keys=False))
   r=dict(id=ident,M=M,N=N,K=K,tile=[mt0,mt1],waves=wg0*wg1,DepthU=du,LSU=lsu,data_parallel=dp,config=str(p.relative_to(W)))
   buf=io.StringIO()
   try:
    with contextlib.redirect_stdout(buf),contextlib.redirect_stderr(buf):
     c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,lsu],caps));s=Solution(c,False,True,False,assembler,caps,srcName=ident)
     r.update(valid=bool(s.get('Valid')),reject_reason=serial(s.get('RejectReason')),resolved={k:serial(s.get(k)) for k in ['MacroTile0','MacroTile1','MIWaveTile','MIWaveGroup','NumThreads','PostLoopStoreInNll','LocalSplitU','TileProcessingStrategy','GlobalSplitU','WorkGroupMapping','NonTemporalA','NonTemporalB','NonTemporalD','DepthU']})
     if r['valid']:
      d=W/'kernels'/ident;d.mkdir(parents=True,exist_ok=True);(d/'state.json').write_text(json.dumps(serial(s._state),indent=2)+'\n')
      err,asm=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(s.getKernels()[0]);r['writer_error']=err
      if not err:
       source=d/'kernel.s';source.write_text(asm);r.update(source=str(source.relative_to(W)),source_sha256=hashlib.sha256(source.read_bytes()).hexdigest(),hazard_scan=hazscan.scan(source));obj=d/'kernel.o';elf=d/'kernel.elf';run=sp.run(['/opt/rocm/llvm/bin/clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(source),'-o',str(obj)],capture_output=True,text=True);r.update(assembly_rc=run.returncode,assembly_diagnostic=run.stderr)
       if not run.returncode:sp.run(['/opt/rocm/llvm/bin/ld.lld','-shared',str(obj),'-o',str(elf)],check=True)
      else:r['writer_diagnostic']=asm[:10000]
   except Exception as e:r.update(exception=str(e),traceback=traceback.format_exc())
   r['diagnostic']=buf.getvalue();(W/'results'/f'{ident}.log').write_text(r['diagnostic']);rows.append(r);(W/'results/round2-dp-generation.json').write_text(json.dumps(rows,indent=2)+'\n');print(ident,r.get('valid'),r.get('writer_error'),r.get('assembly_rc'),r.get('exception'),flush=True)
print('GENERATION_DONE',len(rows),flush=True)
