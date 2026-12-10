# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Regenerate frozen case-study config identities; flip only ActivationFuncCall."""
from pathlib import Path
import os,sys,json,re,copy,hashlib,difflib,subprocess as sp,traceback
os.environ['GENOVERHEAD_FASTPATH']='0'
W=Path('/workspace');sys.path.insert(0,str(W/'generator/projects/hipblaslt/tensilelite'));sys.path.append('/opt/rocm/share/hipblaslt/tensilelite')
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Naming import getParameterNameAbbreviation as ab,getParameterValueAbbreviation as va
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.Common.ValidParameters import validParameters
from tensilelite.Common.GlobalParameters import defaultSolution
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig,IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
isa=IsaVersion(9,5,0);assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++')
def serial(x):
 if hasattr(x,'toChar'):return x.toChar()
 if hasattr(x,'_state'):return serial(x._state)
 if isinstance(x,dict):return {str(k):serial(v) for k,v in x.items()}
 if isinstance(x,(list,tuple)):return [serial(v) for v in x]
 if isinstance(x,(str,int,float,bool)) or x is None:return x
 return str(x)
def norm(s):
 name=re.search(r'^\.protected (\S+)',s,re.M)[1]
 s=s.replace(name,'KERNEL')
 s=re.sub(r'^// (?:Copyright Advanced Micro Devices.*|SPDX-License-Identifier: MIT)\n','',s,flags=re.M)
 return re.sub(r'^.*s_nop \d+.*(?:hazscan|hazfix|hazsweep|hazard).*\n','',s,flags=re.M)
rows=json.loads((W/'specs/case-rows.json').read_text());out=[]
(W/'kernels').mkdir(exist_ok=True);(W/'diffs').mkdir(exist_ok=True)
for r in rows:
 try:
  original=(W/r['original_path']).read_text();symbol=re.search(r'^\.protected (\S+)',original,re.M)[1];r['original_afc']=int(re.search(r'_AFC([01])_',symbol)[1]);c=json.loads((W/'specs/template.json').read_text());c.update(MaxOccupancy=40,StaggerU=0,InnerUnroll=1,ActivationFused=True)
  for key,vals in validParameters.items():
   if not isinstance(vals,(list,tuple,range)):vals=[vals]
   if key in ['MatrixInstruction','ISA','ProblemType','CustomKernelName'] or len(vals)>10000:continue
   matches=[]
   for value in vals:
    try:token='_'+ab(key)+va(key,value)
    except (TypeError,ValueError):continue
    if re.search(re.escape(token)+r'(?=_|$)',symbol):matches.append(value)
   if matches:c[key]=matches[0]
  mt0,mt1,du=map(int,re.search(r'_MT(\d+)x(\d+)x(\d+)',symbol).groups());wt0,wt1=map(int,re.search(r'_MIWT(\d+)_(\d+)',symbol).groups());wg0=mt0//16//wt0;wg1=mt1//16//wt1
  c['MIArchVgpr']=('_MIAV1_' in symbol)
  c.update(MatrixInstruction=[16,16,128,1,1,wt0,wt1,wg0,wg1],DepthU=du,ISA=[9,5,0]);c['ActivationFuncCall']=bool(r['original_afc'])
  if c.get('TileProcessingStrategy')=='None' and not re.search(r'_GSU(?:\d+|n\d+)_',symbol):c['GlobalSplitU']=1
  # ProblemType identity is fixed by the original symbol; both activation-all and activation-none parents are preserved.
  if '_HA_' in symbol:c['ProblemType'].update(Activation=True,ActivationType='hipblaslt_all',ActivationHPA=True)
  if '_A_' in symbol:c['ProblemType'].update(Activation=True,ActivationType='all',ActivationHPA=True)
  (W/'specs'/f"{r['id']}-config.json").write_text(json.dumps(c,indent=2)+'\n')
  sources={};states={};resolved={}
  for afc in [1,0,2]:
   q=copy.deepcopy(c);q['ActivationFuncCall']=afc==1
   if afc in [1,0]:q['ProblemType'].update(Activation=True,ActivationType='hipblaslt_all',ActivationHPA=True)
   else:q['ProblemType'].pop('Activation',None);q['ProblemType']['ActivationType']='none'
   q.update(matrixInstructionToMIParameters(q['MatrixInstruction'],isa,64,ProblemType(q['ProblemType'],False),[16,16,q.get('LocalSplitU',1)],caps));sol=Solution(q,False,True,False,assembler,caps,srcName='afccheck')
   assert sol['Valid'],sol.get('RejectReason');assert sol['ActivationFuncCall']==(afc==1),(afc,sol['ActivationFuncCall'])
   kernel=sol.getKernels()[0];err,source=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True)).getSourceFileString(kernel);assert not err,err
   p=W/'kernels'/f"{r['id']}-afc{afc}.s";p.write_text(source);sources[afc]=source;states[afc]=serial(sol._state);resolved[afc]={k:serial(sol[k]) for k in ['ActivationFuncCall','ActivationFused','PostLoopStoreInNll','MacroTile0','MacroTile1','DepthU','NumThreads','MIWaveTile','MIWaveGroup','GlobalSplitU','TileProcessingStrategy','PrefetchGlobalRead','MIArchVgpr']}
   (W/'specs'/f"{r['id']}-afc{afc}-state.json").write_text(json.dumps(states[afc],indent=2)+'\n')
   sp.run(['/opt/rocm/llvm/bin/clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcode-object-version=4','-mcpu=gfx950','-c',str(p),'-o',str(p.with_suffix('.o'))],check=True)
   sp.run(['/opt/rocm/llvm/bin/ld.lld','-shared',str(p.with_suffix('.o')),'-o',str(p.with_suffix('.co'))],check=True)
  oldnorm=norm(original);parent_mode=r['original_afc'] if '_HA_' in symbol else 2;newnorm=norm(sources[parent_mode]);delta=''.join(difflib.unified_diff(oldnorm.splitlines(True),newnorm.splitlines(True),fromfile='frozen-case-study',tofile='regenerated'))
  (W/'diffs'/f"{r['id']}-parent.diff").write_text(delta)
  (W/'diffs'/f"{r['id']}-afc.diff").write_text(''.join(difflib.unified_diff(norm(sources[1]).splitlines(True),norm(sources[0]).splitlines(True),fromfile='AFC1',tofile='AFC0')))
  r.update(generated=True,parent_mode=parent_mode,parent_identity=not delta,resolved=resolved,parameter_changes={'afc1_to_inline_all0':{'ActivationFuncCall':[True,False]},'afc1_to_none0':{'ActivationFuncCall':[True,False],'ProblemType.Activation':['present','absent'],'ProblemType.ActivationType':['hipblaslt_all','none']}},source_sha256={str(k):hashlib.sha256(v.encode()).hexdigest() for k,v in sources.items()},state_changes={k:[states[1].get(k),states[0].get(k)] for k in states[1] if states[1].get(k)!=states[0].get(k)})
  print('GENERATED',r['id'],'IDENTICAL_PARENT',not delta,'DIFF_LINES',len(delta.splitlines()),flush=True)
 except Exception as e:r.update(generated=False,error=str(e),traceback=traceback.format_exc());print('FAILED',r['id'],traceback.format_exc(),flush=True)
 out.append(r);(W/'results/generation.json').write_text(json.dumps(out,indent=2)+'\n')
print('GENERATION_DONE',flush=True)
