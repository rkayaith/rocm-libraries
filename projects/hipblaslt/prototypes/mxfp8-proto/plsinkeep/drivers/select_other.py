# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Rebuild a selected chain, with every removed row tested at its final."""
import sys,json,copy
import build_other as b
W=b.W;r=b.r;sh=r['shape'];old=copy.deepcopy(r)
opts=json.loads(sys.argv[2]) if len(sys.argv)>2 else {}
final=dict(nd=5,entryfill=True,cross=1,partial=1,align=True,special=True,a1=1,nt=False,lb=3,barriertrim=True,vectortrim=(sh=='32_1280_8192'),mapping=True,wide=False,readspread=False,handscales=False,minrestore=False)|opts
# Preserve exact experiment sources before regeneration.
archive=W/'kernels/experiment-archive'/('other-v1-'+sh);archive.mkdir(parents=True,exist_ok=True)
for v in old['variants']:
 if v['label']=='prod':continue
 p=W/v['spec'].split(':')[1].removeprefix('/workspace/');dest=archive/p.name;dest.write_bytes(p.read_bytes());v['spec']=v['spec'].replace('/workspace/'+str(p.relative_to(W)),'/workspace/'+str(dest.relative_to(W)))
(W/f'specs/other-v1-{sh}.json').write_text(json.dumps([old],indent=2)+'\n')
variants=[];path=[]
def add(v,description,kind='hand-patched assembly'):
 v.pop('audit_control',None);v.pop('final_level_control',None);variants.append(v);path.append(dict(label=v['label'],description=description,produced_by=kind,kernel_path=v['spec'].split(':')[1].removeprefix('/workspace/')))
core=['prod','tuned','miarchvgpr_generated','specialized_generated','unroll_generated','ring_step','specialized_preload_entry','kernarg_loads','compact','scales','preshuffle_lds','no_entry_register_weights']
if sh!='32_1280_8192':
 prefix='s5120' if sh=='32_2048_5120' else 'm4096n128'
 core=['prod','tuned','base','miarchvgpr_generated','specialized_generated','unroll_generated','ring_step',prefix+'_c2_kpl' if sh=='32_2048_5120' else prefix+'_c4_kpl',prefix+'_c3_cs' if sh=='32_2048_5120' else prefix+'_c5_cs',prefix+'_c4_sp' if sh=='32_2048_5120' else prefix+'_c6_sp','preshuffle_lds','register_weights']
baseflags=dict(nd=2,entryfill=False,cross=0,partial=0,align=False,special=False,a1=0,nt=True,lb=2,barriertrim=False,vectortrim=False,mapping=(sh!='128_1280_4096'),wide=False,readspread=False,handscales=final['handscales'],minrestore=final['minrestore'])
for label in core:
 v=next(v for v in r['variants'] if v['label']==label);q=next(q for q in r['path_rows'] if q['label']==label)
 if label not in ['prod','tuned','base','miarchvgpr_generated','specialized_generated','unroll_generated']:
  v=b.build('core_'+label,sourcev=v,**baseflags)
 add(copy.deepcopy(v),q['description'],q.get('produced_by','shipped library' if label=='prod' else 'generated (TensileLite)' if label in ['tuned','base','miarchvgpr_generated','specialized_generated','unroll_generated'] else 'hand-patched assembly'))
steps=[('store_hint','nt',False,'output-store-hint: choose plain NonTemporalD on the generated fused stores'),('activation_lookahead','lb',final['lb'] if final['lb']!=2 else 3,f'activation-lookahead: issue activation tiles {final["lb"]} ahead instead of native PGR2 distance two'),('mfma_interleave','partial',1,'mfma-lds-interleave: operand-specific partial completion waits beyond native PLR1 placement'),('cross_prefetch','cross',1,'cross-tile-lds-prefetch: prefetch next-tile half1 alongside the native next-tile half0 read'),('aligned_scale_hoist','align',True,'aligned-scale-reads: hoist compact aligned group address and byte selector, and combine adjacent aligned dwords in one b64 read'),('specialized_epilogue','special',True,'specialized-epilogue: remove unused generated optional/ArgType/batch store setup; retain generated NLL stores'),('entry_fill','entryfill',True,'entry-fill: two early weight tiles and interleaved initial activation/weight request order'),('weight_window','nd',final['nd'] if final['nd']!=2 else 5,f'prefetch-lookahead: {final["nd"]}-tile issue distance beyond native PGR2, consuming the preceding entry fill'),('epilogue_trim_final','a1',1,'epilogue-trim: immediate-zero first MFMA initialization and zero-bias-add elision; remove redundant final-tile barriers/global waits after native reads complete; generated MIArchVgpr and fused alpha elision are already retained')]
if not final['entryfill']:
 idx=next(i for i,q in enumerate(steps) if q[0]=='weight_window');q=steps[idx];steps[idx]=(*q[:3],f'prefetch-lookahead: {final["nd"]}-tile issue distance beyond native PGR2')
if sh=='32_1280_8192':
 steps[-1]=(steps[-1][0],steps[-1][1],steps[-1][2],'epilogue-trim: immediate-zero first MFMA, remove redundant final barriers/global waits and dead orphan-store coordinates/copies, reuse the generated orphan address; generated stores remain')
if sh=='128_1280_4096':
 idx=next(i for i,q in enumerate(steps) if q[0]=='cross_prefetch')
 steps.insert(idx,('lds_read_interleave','readspread',True,'lds-read-interleave: spread next-tile LDS dependency atoms across current MFMA intervals, beyond retained native PLR1 placement'))
 steps[0:0]=[('native_xcc_map','mapping',True,'weight-sharing-xcd-map: existing WorkGroupMappingXCC/chiplet_transform remap, with equivalent constant-divisor generator code; exact equality for all 256 workgroups')]
 steps.append(('wide_store','wide',True,'wide-output-store: register-exchange 2x dwordx4 delivery within the generated fused NLL store control, after residual generated-store setup trim; cache policy inherited'))
state=baseflags.copy();removed=[]
for label,key,val,desc in steps:
 if final[key]!=val and not (key=='a1' and (final['barriertrim'] or final['vectortrim'])):
  removed.append(dict(shape=sh,label=label,key=key,value=val,reason='Final-level paired omission/add-back shows no benefit beyond paired noise; generated native features remain preserved.'))
  continue
 state[key]=final[key]
 if key=='a1':state['barriertrim']=final['barriertrim'];state['vectortrim']=final['vectortrim']
 v=b.build(label,**state);add(v,desc,'hook' if label=='native_xcc_map' else 'hand-patched assembly')
# final path must emit exactly selected final flags, not an accidental intermediate.
assert state==final,(state,final)
final_label=path[-1]['label'];r['final']=final_label
for label,key,val,desc in steps:
 controlflags=final.copy();controlflags[key]=baseflags[key] if final[key]==val else val
 if key=='a1':controlflags.update(a1=0,barriertrim=False,vectortrim=False) if final['barriertrim'] or final['vectortrim'] else controlflags.update(a1=1,barriertrim=True)
 if key=='align' and controlflags['handscales']:controlflags['handscales']=False
 v=b.build('final_control_'+label,**controlflags);v['removed_label']=label if final[key]!=val else None;variants.append(v)
 for q in removed:
  if q['label']==label:q['before_label']=final_label
# Rows that only duplicated native features have explicit final-level identity controls.
for label,cf,reason in [('lds_read_prefetch',{},'The legacy extra LDS read stage duplicates retained native PLR1 and the retained cross-tile scheduling; final add-back control.'),('lean',{},'The former direct-store replacement now transplants the same generated fused store; no separate direct-store row is needed.'),('lookahead_only',{},'The legacy intermediate folded weight-window step is superseded by the retained explicit five-tile issue distance; the final is built without a separate intermediate row.')]:
 v=b.build('final_control_'+label,**(final|cf));v['removed_label']=label;variants.append(v);removed.append(dict(shape=sh,label=label,before_label=final_label,reason=reason))
if sh=='128_1280_4096':
 v=b.build('original_native_xcc_control',**(final|dict(mapping=True)));p=W/v['spec'].split(':')[1].removeprefix('/workspace/');source=p.read_text();new=(W/'kernels/native-xcc.s.inc').read_text();old=(W/'kernels/native-xcc-original.s.inc').read_text();assert new in source;source=source.replace(new,old,1);p.write_text(source)
 import hashlib
 v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();variants.append(v)
if sh=='128_1280_4096':
 cf=final.copy();cf['handscales']=not final['handscales'];cf['align']=False
 v=b.build('final_scale_group_choice_control',**cf);variants.append(v)
variants.append(copy.deepcopy(next(v for v in r['variants'] if v['label']=='sepopt_final')))
r.update(variants=variants,path_rows=path,id='completed-final-'+sh)
(W/'specs/manifest.json').write_text(json.dumps([r],indent=2)+'\n')
rr=json.loads((W/'specs/removed-rows.json').read_text());rr=[q for q in rr if q['shape']!=sh]+removed;(W/'specs/removed-rows.json').write_text(json.dumps(rr,indent=2)+'\n')
(W/f'specs/selected-{sh}.json').write_text(json.dumps(final,indent=2)+'\n');print('SELECTED',sh,len(variants),final)
