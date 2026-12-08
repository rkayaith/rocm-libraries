# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import hashlib,json,math,difflib,re
W=Path(__file__).resolve().parents[1];rows=[];provenance=[]
def sha(p):return hashlib.sha256(p.read_bytes()).hexdigest()
for m,k in [(4096,1280),(8192,1280),(5120,2048)]:
 du=512 if m==5120 else 256;grid=m//32
 steps=json.loads((W/f'specs/steps-{du}.json').read_text())
 if m==8192:steps=[s for s in steps if s['label']!='allcu']
 baseline=W/f'kernels/generated/m{m}n32k{k}/kernel.s';origin=next(r for r in json.loads((W/'specs/generation-origin.json').read_text()) if r['M']==m)
 assert sha(baseline)==origin['sha256']
 v=[dict(label='prod',spec='prod=plain:prod:0:0',kind='shipped library'),dict(label='tuned',spec=f'tuned=plain:/workspace/kernels/generated/m{m}n32k{k}/kernel.s:{grid}:0x40010001:block=128,info0=0,sk={m}/32/{k}/32/32/{du}/0',kind='generated (TensileLite)',sha256=sha(baseline))]
 pathrows=[dict(label='prod',description='hipBLASLt default (`hipb_mm`)',produced_by='shipped library'),dict(label='tuned',description=f'tuned-kernels: generated FlyDSL vLLM tile MT32x32x{du}, w1x2',produced_by='generated (TensileLite)')]
 parent=baseline
 for step in steps:
  label=step['label'];p=W/f'kernels/m{m}/{label}.s';layout='pc' if any(x['label']=='compact' for x in steps[:steps.index(step)+1]) else 'p';wave=64 if label=='allcu' else 128;mt=16 if label=='allcu' else 32;g=m//mt
  spec=f'{label}={layout}:/workspace/kernels/m{m}/{label}.s:{g}:0x40010001:block={wave},info0=0,sk={m}/32/{k}/{mt}/32/{du}/0'
  v.append(dict(label=label,spec=spec,kind='hand-patched assembly',sha256=sha(p)))
  pathrows.append(dict(label=label,description=step['goal'],produced_by='hand-patched assembly'))
  diff=p.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(parent.relative_to(W)),tofile=str(p.relative_to(W)))))
  provenance.append(dict(M=m,N=32,K=k,label=label,goal=step['goal'],parent=str(parent.relative_to(W)),parent_sha256=sha(parent),source=str(p.relative_to(W)),source_sha256=sha(p),diff=str(diff.relative_to(W)),generator_commit='0dc576dd7fc',base_sha256=sha(baseline),changes=step.get('change')))
  parent=p
 ref=json.loads((W/f'specs/m{m}-reference.json').read_text());p=W/f'kernels/reference/m{m}-old-final.s';assert sha(p)==ref['sha256'];spec=ref['spec'].replace(ref['label']+'=','old_reference=',1);a=spec.split(':');a[1]=f'/workspace/kernels/reference/m{m}-old-final.s';spec=':'.join(a)
 v.append(dict(label='old_reference',spec=spec,kind='reference only (old chain final)',sha256=sha(p)))
 # >=400 MiB in every logical layout; round count upward to a multiple of four.
 nb=m*k+(m//32)*(k//32)+32*k+32*(k//32)
 slots=math.ceil((400*2**20)/nb);slots=math.ceil(slots/4)*4
 rows.append(dict(id=f's4w1x2-{m}',shape=f'32_{k}_{m}',M=m,N=32,K=k,slots=slots,variants=v,path_rows=pathrows,final=steps[-1]['label'],sustained_required=False,reference_only=['old_reference']))
(W/'specs/chain-manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'specs/port-provenance.json').write_text(json.dumps(provenance,indent=2)+'\n')
print('MANIFEST_DONE',[(r['M'],r['slots'],len(r['variants'])) for r in rows])
