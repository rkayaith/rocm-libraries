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
manifest=json.loads((W/'specs/manifest.json').read_text());lineage=json.loads((W/'specs/lineage.json').read_text());audits=[]
# Assemble and scan every row before opening the GPU. Generated rows retain
# their default settings; padding is recorded separately when required.
for r in manifest:
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');audit=hazscan.scan(p);initial=audit['counts'];raw=p.with_name(p.stem+'-before-hazards.s')
  if audit['sites']:
   raw.write_bytes(p.read_bytes());fix=hazscan.fix(raw,p);assert fix['remaining']==0
  else:fix=None
  v['sha256']=sha(p);audits.append(dict(shape=r['shape'],label=v['label'],source_sha256=v['sha256'],initial_counts=initial,padding=fix,remaining=0));print('ASSEMBLED_CLEAN',r['shape'],v['label'],flush=True)
 for i,v in enumerate(r['variants']):
  if i==0:continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');rec=next(x for x in lineage if x['shape']==r['shape'] and x['label']==v['label']);rec['output_sha256']=sha(p)
  if i>1:
   parent=W/r['variants'][i-1]['spec'].split(':')[1].removeprefix('/workspace/');rec.update(parent=str(parent.relative_to(W)),parent_sha256=sha(parent));diff=p.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(parent.relative_to(W)),tofile=str(p.relative_to(W)))));rec['diff']=str(diff.relative_to(W))
(W/'specs/manifest.json').write_text(json.dumps(manifest,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');(W/'results/static.json').write_text(json.dumps(audits,indent=2)+'\n');print('BUILD_DONE',flush=True)
