# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build the measured final chain and FINAL-level removed-step controls."""
from pathlib import Path
import json,copy,re,hashlib,difflib
import final_audit as a
import compact_pipeline
import epilogue_prefetch
import epilogue_overlap
import specialized_epilogue
W=a.W;sha=a.sha

def rebuild():
 decisions=json.loads((W/'specs/decisions.json').read_text());audits={r['N']:r for r in json.loads((W/'specs/additive-manifest.json').read_text())};rs=[]
 for N in [512,2048]:
  r=copy.deepcopy(json.loads((W/f'specs/n{N}-manifest.json').read_text())[0]);audit=audits[N];choose=decisions[str(N)]['keep'];r.pop('bitwise_pairs',None)
  labels={q['label'] for q in r['path_rows']};r['variants']=[v for v in r['variants'] if v['label'] in labels];r['id']=f'finalchk2-complete{N}'
  if N==512:
   # Native cohort spreading erased the earlier copy-order step completely.
   r['variants']=[v for v in r['variants'] if v['label']!='cont512_a3'];r['path_rows']=[q for q in r['path_rows'] if q['label']!='cont512_a3']
  if N==2048 and decisions[str(N)].get('pipeline'):
   for q in r['path_rows']:
    if q['label'] not in ['widerow-JN-fwd_w1fc','nt2048-r1-2048_5120_1152_nt']:continue
    v=next(v for v in r['variants'] if v['label']==q['label']);p=W/q['kernel_path'];f=W/'kernels/rebuilt'/p.name;f.parent.mkdir(exist_ok=True);f.write_text(compact_pipeline.pipeline(p.read_text(),N))
    f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),f.read_text().splitlines(True))))
    v['audit_parent']=q['kernel_path'];v['spec']=v['spec'].replace('/workspace/'+q['kernel_path'],'/workspace/'+str(f.relative_to(W)));q['kernel_path']=str(f.relative_to(W))
    if q['label']=='widerow-JN-fwd_w1fc':q['description']='AIHPBLAS-5999-compact-scales: aligned compact scale dwords with both lane-byte selections at the current LDS frontier before next-tile reads; preserve native PLR and fused terminal store'
  scale=next((x for x in json.loads((W/'specs/scale-manifest.json').read_text()) if x['N']==N),None)
  for n in choose:
   collection=scale if n.startswith('pipeline_') else audit
   v=copy.deepcopy(next(v for v in collection['variants'] if v['label']==n))
   if N==2048 and decisions[str(N)].get('pipeline') and n=='final_load_spread':
    parent=next(v for v in r['variants'] if v['label']==r['final']);p=W/parent['spec'].split(':')[1].removeprefix('/workspace/');f=W/'kernels/rebuilt/final_load_spread.s';f.write_text(a.native.spread2048(p.read_text(),1))
    v=copy.deepcopy(parent);v.update(label=n,spec=n+'='+parent['spec'].split('=',1)[1].replace('/workspace/'+str(p.relative_to(W)),'/workspace/'+str(f.relative_to(W))),sha256=sha(f),audit_parent=str(p.relative_to(W)))
   v['audit_parent']=next(q['kernel_path'] for q in r['path_rows'] if q['label']==r['final'])
   r['variants'].append(v)
   key='final_old_schedule' if N==512 and n=='pipeline_final_compact_old_schedule' and 'pipeline_final_compact' in choose else 'final_old_schedule' if N==2048 and n.startswith('pipeline_final_old_schedule') else n.removeprefix('pipeline_')
   desc={'final_old_schedule': ('copy-issue-order: issue next weight tile before LDS reads; issue grouped activation copies after the first MFMA half; replaces native broad global-read placement' if N==512 else 'weight-refill-placement: front-load the next weight tile before LDS reads; restore the ordered activation-copy positions; replaces native broad global-read placement'), 'final_compact':'AIHPBLAS-5999-compact-scales: compact 160-byte group rows with aligned dword reads and lane-byte selection; retain the selected issue schedule','final_compact_old_schedule':'AIHPBLAS-5999-compact-scales: compact 160-byte group rows with aligned dword reads and lane-byte selection; retain the selected issue schedule','final_load_spread':'load-spread: move ordered global-read cohorts one MFMA later while preserving native PLR and fused terminal store','final_lean':'lean-epilogue: residual two 8-byte packets per lane in the final fused whole-line store'}[key]
   r['path_rows'].append(dict(label=n,description=desc,produced_by='hand-patched assembly',kernel_path=v['spec'].split(':')[1].removeprefix('/workspace/')));r['final']=n
  if N==2048:
   setup_base=next(v for v in r['variants'] if v['label']==r['final'])
   setup_source=(W/setup_base['spec'].split(':')[1].removeprefix('/workspace/')).read_text()
   def setup_steps(t,omit=None):
    if decisions['2048'].get('specialized_epilogue') and omit!='specialized_epilogue':t=specialized_epilogue.specialize(t)
    mode=decisions['2048'].get('epilogue_mode')
    if mode and omit!='epilogue_'+mode:t=(epilogue_overlap.overlap if mode=='overlap' else epilogue_prefetch.prefetch)(t)
    return t
   steps=[]
   if decisions['2048'].get('specialized_epilogue'):steps.append(('specialized_epilogue',specialized_epilogue.specialize,'specialized-epilogue: specialize the generated fused store setup to guarded dimensions and D stride; load only live launch state; move full ABI/StreamK restoration to generic fallback; retain its stores'))
   mode=decisions['2048'].get('epilogue_mode')
   if mode:steps.append(('epilogue_'+mode,epilogue_overlap.overlap if mode=='overlap' else epilogue_prefetch.prefetch,'epilogue-argument-'+mode+': issue live raw-ABI argument reads before K tile18 after the last operand refills'+('; distribute unchanged setup across tile18 MFMAs' if mode=='overlap' else '')+'; retain terminal generated MFMA/read/store interleave (beyond FlyDSL)'))
   for name,transform,description in steps:
    parent=next(v for v in r['variants'] if v['label']==r['final']);p=W/parent['spec'].split(':')[1].removeprefix('/workspace/');f=W/'kernels/rebuilt'/f'{name}.s';f.parent.mkdir(exist_ok=True);f.write_text(transform(p.read_text()))
    f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(p.read_text().splitlines(True),f.read_text().splitlines(True))))
    v=copy.deepcopy(parent);v.update(label=name,spec=name+'='+parent['spec'].split('=',1)[1].replace('/workspace/'+str(p.relative_to(W)),'/workspace/'+str(f.relative_to(W))),sha256=sha(f),audit_parent=str(p.relative_to(W)));r['variants'].append(v)
    r['path_rows'].append(dict(label=name,description=description,produced_by='hand-patched assembly',kernel_path=str(f.relative_to(W))));r['final']=name
  parent=next(v for v in r['variants'] if v['label']==r['final']);f=W/parent['spec'].split(':')[1].removeprefix('/workspace/');s=f.read_text()
  def add(n,t,mode=None):
   p=W/'kernels/final-controls'/f'{N}-{n}.s';p.parent.mkdir(exist_ok=True);p.write_text(t)
   p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=str(f.relative_to(W)),tofile=str(p.relative_to(W)))))
   v=copy.deepcopy(parent);v.update(label=n,spec=n+'='+parent['spec'].split('=',1)[1].replace('/workspace/'+str(f.relative_to(W)),'/workspace/'+str(p.relative_to(W))),sha256=sha(p),audit_parent=str(f.relative_to(W)))
   if mode:v['spec']=v['spec'].replace('=pc:','=p:').replace('=p:',f'={mode}:')
   r['variants'].append(v)
  add('removed_plr',s)
  if N==512:
   add('removed_aligned',s)
   if not any('compact' in n for n in choose):
    # Both possible issue schedules have independently built compact controls.
    n='final_compact_old_schedule' if 'final_old_schedule' in choose else 'final_compact';v=next(v for v in audit['variants'] if v['label']==n);add('removed_compact',(W/v['spec'].split(':')[1].removeprefix('/workspace/')).read_text(),'pc')
   if not any('old_schedule' in n for n in choose):add('removed_copy_order',s)
  else:
   add('removed_direct',s)
   add('alternate_old_schedule',setup_steps(a.old_schedule(setup_source,next((W/'kernels/previous').glob('2048_*.s')).read_text(),2048)))
   if not decisions['2048'].get('specialized_epilogue'):add('investigated_specialized',setup_steps(specialized_epilogue.specialize(setup_source)))
   if decisions['2048'].get('epilogue_mode')=='overlap':add('alternate_prefetch',epilogue_prefetch.prefetch(setup_source))
   for name,_,_ in steps:add('without_'+name,setup_steps(setup_source,name))
   if 'final_load_spread' in choose:
    unspread=next(v for v in r['variants'] if v['label']=='nt2048-r1-2048_5120_1152_nt')
    add('without_load_spread',setup_steps((W/unspread['spec'].split(':')[1].removeprefix('/workspace/')).read_text()))
   if len(steps)>1:add('without_setup_combination',setup_source)

   if 'final_lean' not in choose:add('removed_lean',a.narrow(s))
   if 'final_load_spread' not in choose:add('removed_load_spread',a.native.spread2048(s,1))
   if 'final_lean' not in choose and 'final_load_spread' not in choose:add('removed_lean_load_spread',a.narrow(a.native.spread2048(s,1)))
  for n in ['previous_final',audit['final']]+(['final_old_schedule'] if N==512 and any('compact' in n for n in choose) else []):
   v=copy.deepcopy(next(v for v in audit['variants'] if v['label']==n))
   if n==audit['final']:
    v['label']='preserved_final';v['spec']='preserved_final='+v['spec'].split('=',1)[1]
   if v['label'] not in {v['label'] for v in r['variants']}:r['variants'].append(v)
  for v in r['variants']:
   if v['label']!='prod':v['sha256']=sha(W/v['spec'].split(':')[1].removeprefix('/workspace/'))
  (W/f'specs/final{N}-manifest.json').write_text(json.dumps([r],indent=2)+'\n');rs.append(r)
 (W/'specs/complete-manifest.json').write_text(json.dumps(rs,indent=2)+'\n');print('REBUILT',[(r['N'],len(r['path_rows']),len(r['variants']),r['final']) for r in rs])
if __name__=='__main__':rebuild()
