# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,sys,subprocess as sp,hashlib,difflib,re
W=Path('/workspace');sys.path.insert(0,str(W/'generator/projects/hipblaslt/tensilelite'));sys.path.insert(0,str(W/'patches'))
sys.path.append('/opt/rocm/share/hipblaslt/tensilelite')
from tensilelite.SolutionStructs import Solution,ProblemType
from tensilelite.SolutionStructs.Validators.MatrixInstruction import matrixInstructionToMIParameters
from tensilelite.KernelWriterAssembly import KernelWriterAssembly
from tensilelite.Toolchain.Component import Assembler
from tensilelite.Common.Types import DebugConfig,IsaVersion
from tensilelite.Common.Capabilities import makeIsaInfoMap
import hazscan
isa=IsaVersion(9,5,0);assembler=Assembler(Path('/opt/rocm/llvm/bin/clang'),'4');caps=makeIsaInfoMap([isa],'/opt/rocm/llvm/bin/clang++')
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
manifest=json.loads((W/'specs/manifest.json').read_text());lineage=[x for x in json.loads((W/'specs/lineage.json').read_text()) if x['label']=='regen4_dtl'];audits=[]
for r in manifest:
 if r['N']<8192:continue
 sh=r['shape'];cfg=json.loads((W/'specs'/f'{sh}-lean-config.json').read_text());cfg.update(matrixInstructionToMIParameters(cfg['MatrixInstruction'],isa,64,ProblemType(cfg['ProblemType'],False),[16,16,1],caps));sol=Solution(cfg,False,True,False,assembler,caps,srcName='plsin lean port');assert sol['Valid'];writer=KernelWriterAssembly(assembler,DebugConfig());err,text=writer.getSourceFileString(sol.getKernels()[0]);assert not err
 base=W/'kernels'/f'{sh}-regen4_dtl.s';lean=W/'kernels'/f'{sh}-regen4_dtl_lean.s';text=text.replace('.set sgprAlpha, 44','.set sgprBetapad, 45\n.set sgprAlpha, 44').replace('.set sgprSkPartialIdx, sgprBeta+0','.set sgprSkPartialIdx, sgprBetapad+0')
 # Lean ProblemType disables ScaleAB, but generator still emits its pointer-load preamble inside FUSED NLL. Its temporary s60 aliases SrdD[0]. Remove the unused preamble from that live-SRD path.
 start=text.index('.set sgprAddressScaleA, 40',text.index('/* PostLoopStoreInNll 4d-3a:'))
 end=text.index('label_LoadExternalEpilogueStructEnd:',start)+len('label_LoadExternalEpilogueStructEnd:')
 removed=text[start:end];assert 's_and_b32 s60' in removed and 's_load_dwordx4 s[40:43]' in removed
 (W/'results'/f'{sh}-removed-fused-scale-preamble.txt').write_text(removed+'\n')
 text=text[:start]+'/* plsin lean: unused ScaleAB pointer-load preamble removed; preserve live SrdD s60:63 */'+text[end:]
 lean.write_text(text)
 alpha=W/'kernels'/f'{sh}-regen4_dtl_lean_alpha.s';sp.run([sys.executable,'patches/generated_source_patch.py',str(lean),str(alpha),'--alpha-one'],check=True)
 for label,parent in [('regen4_dtl_lean',base),('regen4_dtl_lean_alpha',lean)]:
  out=W/'kernels'/f'{sh}-{label}.s';diff=out.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),out.read_text().splitlines(True),fromfile=str(parent.relative_to(W)),tofile=str(out.relative_to(W)))));lineage.append(dict(shape=sh,label=label,generator_commit='0dc576dd7fcbe34f99044e09748805557abd2e05',settings='branch defaults PostLoopStoreInNll=1; remove unused fused-store ScaleAB pointer-load preamble that aliases live SrdD s60',config=f'specs/{sh}-lean-config.json',parent=str(parent.relative_to(W)),parent_sha256=sha(parent),output=str(out.relative_to(W)),output_sha256=sha(out),diff=str(diff.relative_to(W)),port='Regenerate optional-field specialization on branch; remove unused fused NLL ScaleAB preamble; preserve branch-generated loop, fused stores and ABI' if label.endswith('lean') else 'Apply identity-alpha specialization to all branch-generated stores'))
# Final four-wave large-N scheduling patches operate on the branch lean parent.
# The original script is independent of generated SGPR/label allocation.
r=manifest[-1];sh=r['shape'];script=(W/'drivers/large-port-original.py').read_text();script=script.replace("src=w/'transfer/prototypes/round8/casefix/kernels/largen2/generated/regen4-dtl-lean-alpha.s'",f"src=w/'kernels/{sh}-regen4_dtl_lean_alpha.s'")
script=script.replace("p=out/(name+'.s')",f"p=out/('{sh}-'+name.replace('-','_')+'.s')");script=script.replace("d=out/(name+'.diff')",f"d=out/('{sh}-'+name.replace('-','_')+'.diff')")
(W/'drivers/large-port.py').write_text(script)
ret=sp.run([sys.executable,str(W/'drivers/large-port.py')]);assert ret.returncode==0
for v in json.loads((W/'specs/source-lineage-port.json').read_text()):v['label']=v['label'].replace('-','_');v.update(shape=sh,generator_commit='0dc576dd7fcbe34f99044e09748805557abd2e05',port='Dependency-derived schedule port on new branch parent');lineage.append(v)
# Assemble and scan every row before opening the GPU. Generated rows retain
# their default settings; padding is recorded separately when required.
for r in manifest:
 for v in r['variants']:
  if v['label']=='prod' or v['label'].startswith('plsin0_'):continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');audit=hazscan.scan(p);initial=audit['counts'];raw=p.with_name(p.stem+'-before-hazards.s')
  if audit['sites']:
   raw.write_bytes(p.read_bytes());fix=hazscan.fix(raw,p);assert fix['remaining']==0
  else:fix=None
  v['sha256']=sha(p);audits.append(dict(shape=r['shape'],label=v['label'],source_sha256=v['sha256'],initial_counts=initial,padding=fix,remaining=0));print('ASSEMBLED_CLEAN',r['shape'],v['label'],flush=True)
 for i,v in enumerate(r['variants']):
  if i==0 or v['label'].startswith('plsin0_'):continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');rec=next(x for x in lineage if x['shape']==r['shape'] and x['label']==v['label']);rec['output_sha256']=sha(p)
  if i>1:
   parent=W/r['variants'][i-1]['spec'].split(':')[1].removeprefix('/workspace/');rec.update(parent=str(parent.relative_to(W)),parent_sha256=sha(parent));diff=p.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(parent.relative_to(W)),tofile=str(p.relative_to(W)))));rec['diff']=str(diff.relative_to(W))
(W/'specs/manifest.json').write_text(json.dumps(manifest,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');(W/'results/static.json').write_text(json.dumps(audits,indent=2)+'\n');print('BUILD_DONE',flush=True)
