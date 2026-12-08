# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""CPU-only config recovery, branch generation and assembly; never opens a GPU."""
from pathlib import Path
import sys,json,re,hashlib,subprocess as sp,traceback,contextlib,io,copy
W=Path('/workspace');G=W/'generator/projects/hipblaslt/tensilelite';sys.path.insert(0,str(G))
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
base=json.loads((W/'specs/base-config.json').read_text())
lookup={}
for key in defaultSolution:
 lookup.setdefault(abbr(key),[]).append(key)
def decode(name):
 c=copy.deepcopy(base);mt=list(map(int,re.search(r'_MT(\d+)x(\d+)x(\d+)',name).groups()));wt=list(map(int,re.search(r'_MIWT(\d+)_(\d+)',name).groups()));wg=[mt[i]//16//wt[i] for i in [0,1]]
 c.update(MatrixInstruction=[16,16,128,1,1,*wt,*wg],DepthU=mt[2],MaxOccupancy=40,StaggerU=0,InnerUnroll=1)
 suffix=name.split('_SN_',1)[1];tokens=re.findall(r'(?:^|_)([A-Z][A-Z0-9]*?)(n?\d+(?:_\d+)*)?(?=_|$)',suffix)
 # Match every supported parameter against its longest abbreviation at token boundaries.
 decoded={}
 for key in defaultSolution:
  a=abbr(key);m=re.search(r'(?:^|_)'+re.escape(a)+r'([^A-Z]*|[A-Z]+)(?=_|$)',suffix)
  if not m:continue
  value=m[1];v=None
  candidates=validParameters.get(key,[])
  for x in candidates:
   try:
    if valabbr(key,x)==value:v=x;break
   except Exception:pass
  if v is None and re.fullmatch(r'n?\d+',value):v=-int(value[1:]) if value.startswith('n') else int(value)
  if v is None:continue
  if isinstance(defaultSolution[key],bool):v=bool(v)
  decoded[key]=v
  c[key]=v
 # Derived outputs must be regenerated, rather than overriding the actual MI input.
 for key in ['WorkGroup','MIWaveTile','MatrixInstruction','ThreadTile','MacroTile0','MacroTile1','ISA']:
  c.pop(key,None)
 c.update(MatrixInstruction=[16,16,128,1,1,*wt,*wg],ISA=[9,5,0],DepthU=mt[2],LocalSplitU=1,DirectToLds=1)
 c['GlobalSplitU']=0 if '_TPSSK_' in name else 1
 c['TileProcessingStrategy']='StreamK' if '_TPSSK_' in name else 'None'
 c['ProblemType'].update(Activation=('_HA_' in name),ActivationHPA=True,ActivationType='hipblaslt_all' if '_HA_' in name else 'none',UseBias=1 if '_Bias_' in name else 0,UseScaleAB='Scalar' if '_SAB_' in name else 'None',UseScaleAlphaVec=1 if '_SAV_' in name else 0)
 return c,decoded
followup='--develop-defaults' in sys.argv
previous=json.loads((W/'results/generation.json').read_text()) if followup else []
out=[]
for r in json.loads((W/('specs/followup-jobs.json' if followup else 'specs/jobs.json')).read_text()):
 try:
  r=copy.deepcopy(r);p=W/r['timed_source'];text=p.read_text()
  if r['capture_backed']:
   co=W/r['capture_co']
   if co.read_bytes()[:4]!=b'\x7fELF':
    targets=sp.check_output([LLVM+'clang-offload-bundler','--list','--type=o',f'--input={co}'],text=True).split();target=next(x for x in targets if 'gfx950' in x);elf=co.with_suffix('.elf');sp.run([LLVM+'clang-offload-bundler','--unbundle','--type=o',f'--input={co}',f'--output={elf}',f'--targets={target}'],check=True);co=elf
   name=r['capture_meta']['name'];text=disassemble(co,name);p.write_text('// Correct frozen capture: '+r['source_spec']+'\n// Kernel: '+name+'\n'+text);r['corrected_timed_sha256']=hashlib.sha256(p.read_bytes()).hexdigest();r['original_link_is_wrong']=True;r['capture_elf_sha256']=hashlib.sha256(co.read_bytes()).hexdigest()
  else:name=name_of(text)
  r['timed_kernel_name']=name
  if r.get('exact_config'):c=json.loads((W/r['exact_config']).read_text());r['config_recovery']='preserved exact config'
  else:c,decoded=decode(name);r['decoded_parameters']=decoded;r['config_recovery']='full encoded kernel parameters + preserved benchmark YAML/base ProblemType';r['exact_config']=f'specs/{r["id"]}-config.json';(W/r['exact_config']).write_text(json.dumps(c,indent=2)+'\n')
  if r.get('historical_state'):
   old=json.loads((W/r['historical_state']).read_text())
   for key in ['MaxOccupancy','StaggerU','InnerUnroll']:
    if key not in c and key in old:c[key]=old[key]
   (W/r['exact_config']).write_text(json.dumps(c,indent=2)+'\n')
  c.setdefault('MaxOccupancy',40);c.setdefault('StaggerU',0);c.setdefault('InnerUnroll',1)
  c.update(matrixInstructionToMIParameters(c['MatrixInstruction'],isa,64,ProblemType(c['ProblemType'],False),[16,16,1],caps))
  log=io.StringIO()
  with contextlib.redirect_stdout(log):s=Solution(c,False,True,False,assembler,caps,srcName=r['id'])
  r.update(valid=bool(s.get('Valid')),reject_reason=serial(s.get('RejectReason')),diagnostic=log.getvalue());r['resolved']={k:serial(s.get(k)) for k in ['MacroTile0','MacroTile1','DepthU','MIWaveTile','MIWaveGroup','NumThreads','LocalSplitU','DirectToLdsA','DirectToLdsB','PrefetchGlobalRead','ActivationFuncCall']}
  r['branch_state']=f'kernels/{r["id"]}/state.json';d=(W/r['branch_state']).parent;d.mkdir(parents=True,exist_ok=True);(W/r['branch_state']).write_text(json.dumps(serial(s._state),indent=2)+'\n')
  if r['valid']:
   writer=KernelWriterAssembly(assembler,DebugConfig(printSolutionRejectionReason=True));err,asm=writer.getSourceFileString(s.getKernels()[0]);r['writer_error']=err
   if not err:
    f=d/'kernel.s';f.write_text(asm);r['branch_source']=str(f.relative_to(W));r['branch_sha256']=hashlib.sha256(f.read_bytes()).hexdigest();r['branch_kernel_name']=name_of(asm)
    obj=d/'kernel.o';elf=d/'kernel.elf';cmd=[LLVM+'clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(f),'-o',str(obj)];run=sp.run(cmd,capture_output=True,text=True);r['assembly_rc']=run.returncode;r['assembly_diagnostic']=run.stderr
    if run.returncode==0:
     sp.run([LLVM+'ld.lld','-shared',str(obj),'-o',str(elf)],check=True);dis=disassemble(elf,r['branch_kernel_name']);q=d/'kernel.disasm';q.write_text(dis);r['branch_disasm']=str(q.relative_to(W))
   else:r['writer_diagnostic']=asm[:5000]
 except Exception as e:r.update(exception=str(e),traceback=traceback.format_exc())
 out.append(r);merged={x['id']:x for x in previous};merged.update({x['id']:x for x in out});records=[merged[x['id']] for x in previous] if followup else out;(W/'results/generation.json').write_text(json.dumps(records,indent=2)+'\n');print(r['id'],r.get('valid'),r.get('writer_error'),r.get('assembly_rc'),r.get('exception'),r.get('reject_reason'),flush=True)
print('GENERATION_DONE',len(out),flush=True)
