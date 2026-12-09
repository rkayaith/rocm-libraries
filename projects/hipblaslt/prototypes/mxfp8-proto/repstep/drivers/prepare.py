from pathlib import Path
import json,copy,hashlib,re,shutil,difflib
W=Path(__file__).resolve().parents[1]
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
for d in ['kernels','specs','results','diffs','patches']:(W/d).mkdir(exist_ok=True)
# Runtime is pinned to the incoming finalchk1 harness, used for all layouts.
for p in (W/'inputs/finalchk1/patches').glob('*'):
 if p.is_file():shutil.copy2(p,W/'patches'/p.name)

def preload(s):
 assert '.amdhsa_user_sgpr_kernarg_preload_length 0' in s
 s=s.replace('.amdhsa_user_sgpr_count 2','.amdhsa_user_sgpr_count 13').replace('.amdhsa_user_sgpr_kernarg_preload_length 0','.amdhsa_user_sgpr_kernarg_preload_length 11')
 a=s.index('/* s5120 preload=0:');b=s.index('.macro V_MAGIC_DIV',a);s=s[:a]+s[b:]
 mark='s_cbranch_scc0 label_FP_Fallback_Pre // preloaded args differ: generic code, nothing issued\n'
 assert s.count(mark)==1
 args='''s_add_u32 s86, s0, 0x10
s_addc_u32 s87, s1, 0
s_load_dword s23, s[86:87], 28
s_load_dwordx16 s[24:39], s[86:87], 32
s_load_dwordx16 s[40:55], s[86:87], 96
s_load_dwordx8 s[68:75], s[86:87], 160 // scaleA/B, SAV, bias pointers (guarded zero)
s_mov_b32 s67, 0 // combined-branch ABI has no activation argument
'''
 s=s.replace(mark,mark+args,1)
 # Keep the canonical emitter's annotation consistent with the retained descriptor.
 s=s.replace('preload=0','preload=1').replace(' la=1 ',' la=3 ').replace(' nb= lb=',' nb=5 lb=')
 return s

rows=[];audit=[]
for task,commit in [('plsinkeep','9a28bfd4')]:
 src=W/'inputs'/task; manifests=json.loads((W/(task+'-manifest.json')).read_text()); report=json.loads((src/'results.json').read_text())
 for orig in manifests:
  if orig['shape'] not in ['32_1280_4096','32_1280_8192']:continue
  r=copy.deepcopy(orig);r.update(id='repstep-'+r['shape'],source_task=task,source_commit=commit,orders=3,sustained_required=False)
  desc={q['label']:q for q in next(z for z in report['shapes'] if z['shape']==r['shape'])['rows']}
  skip='specialized_preload_entry' if r['M']==4096 else 'core_specialized_preload_entry'
  ring='ring_step' if r['M']==4096 else 'core_ring_step'
  r['path_rows']=[q for q in r['path_rows'] if q['label']!=skip];labels={q['label'] for q in r['path_rows']};r['variants']=[v for v in r['variants'] if v['label'] in labels]
  for v in r['variants']:
   q=next(q for q in r['path_rows'] if q['label']==v['label']);q['description']=desc[q['label']]['description'];q['produced_by']=desc[q['label']]['produced_by']
   if v['label']=='prod':v.pop('sha256',None);q['kernel_path']='kernels/'+r['shape']+'-prod.disasm';p=src/desc['prod']['kernel_url'].split('/'+task+'/',1)[1];shutil.copy2(p,W/q['kernel_path']);continue
   p=src/q['kernel_path'];s=p.read_text();t=preload(s) if v['label']==ring else s
   if v['label']==ring:
    expected=(src/next(z['kernel_path'] for z in orig['path_rows'] if z['label']==skip)).read_text();assert t==expected,(r['shape'],'folded ring differs from final preload form')
    q['description']='lds-ring: fixed whole-K body with native PGR2 spreading and PLR1; inherits the first specialized-prologue row’s hardware preload entry without reintroducing a generic argument loader'
   if v['label']=='specialized_generated':q['description']='specialized-prologue: guarded closed-form dispatch and tile/SRD setup at the hardware kernel-argument preload entry (11 preloaded dwords); generated PGR2 loop, lane maps and fused NLL retained; later replacement loops inherit this entry contract'
   dest=W/'kernels'/(r['shape']+'-'+v['label']+'.s');dest.write_text(t);old=v['spec'];parts=old.split(':');parts[1]='/workspace/'+str(dest.relative_to(W));v['spec']=':'.join(parts);v['sha256']=sha(t);q['kernel_path']=str(dest.relative_to(W));v.pop('not_remeasured',None)
   diff=''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=commit+'/'+str(p.relative_to(src)),tofile=q['kernel_path']));(W/'diffs'/(dest.stem+'.diff')).write_text(diff)
   audit.append(dict(shape=r['shape'],label=v['label'],parent_commit=commit,parent_path=str(p.relative_to(src)),parent_sha256=sha(s),sha256=sha(t),changed=s!=t,rebuilt_from_previous_row=True))
  v=copy.deepcopy(r['variants'][-1]);v['label']='old_final';v['spec']=v['spec'].replace(r['final']+'=','old_final=',1);r['variants'].append(v)
  r['fold_decision']='folded: the first generated specialization already uses hardware preload; replacement ring inherited it instead of disabling then restoring it';rows.append(r)
(W/'specs/manifest.json').write_text(json.dumps(rows,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(audit,indent=2)+'\n')
print('PREPARED',[(r['shape'],len(r['variants'])) for r in rows])
