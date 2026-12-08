# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Select a measured grouping and construct a new complete paired delivery set."""
from pathlib import Path
import json,statistics as st,hashlib,difflib
w=Path(__file__).resolve().parents[1];phase=json.loads((w/'specs/final-manifest.json').read_text())[0];assert phase['id']=='s4trace-final';(w/'specs/phase-manifest.json').write_text(json.dumps([phase],indent=2)+'\n');r=dict(phase);r['id']='s4trace-delivery';groups=[json.loads((w/'specs'/name).read_text())[0] for name in ['grouping-manifest.json','grouping2-manifest.json','grouping3-manifest.json','transport-hints-manifest.json','output-permlane-manifest.json','priority-levels-manifest.json','output-vgpr-manifest.json','vector-advance-manifest.json','lds-output-manifest.json','token-reuse-order-manifest.json','native-orientation-manifest.json','lds-pipeline-manifest.json']];gvm={};scores={};times={}
for group in groups:
 ds=[json.loads(p.read_text()) for p in sorted((w/'results').glob(group['id']+'-long-r?.json'))];assert len(ds) in (3,6)
 for v in group['variants']:
  k=v['label'];gvm[k]=v;times[k]=st.median(d['timing'][k]['median_us'] for d in ds);scores[k]=st.median(d['timing'][k]['median_us']-d['timing']['static_a_ring_phase']['median_us'] for d in ds)
best=min((k for k in scores if k.startswith(('wg_','xcd8_'))),key=scores.get);reuse=min((k for k in scores if k.startswith('token_reuse_wait')),key=scores.get)
vm={v['label']:dict(v) for v in phase['variants']};hint=next(v for v in json.loads((w/'specs/hints-manifest.json').read_text())[0]['variants'] if v['label']=='output_sc1');vm['scalar_a_ring']=dict(vm['output_sc1'],label='scalar_a_ring',spec=vm['output_sc1']['spec'].replace('output_sc1=','scalar_a_ring='));vm['output_sc1']=hint
vm.update(gvm)
labels=[q['label'] for q in phase['path_rows'] if q['label'] not in ['scalar_a_ring','output_sc1','static_a_ring_phase']]+['output_sc1','scalar_a_ring','static_a_ring_phase']
extra=[]
if best.startswith('xcd8_'):extra=([] if best=='xcd8_default' else ['wg_'+best.removeprefix('xcd8_')])+[best]
elif best!='static_a_ring_phase':extra=[best]
if scores[best]>=0:extra=[]
# Positive WGM >=32 has the same single token-tile group as the inherited WGM8196 at N/MT_N=32.
if best.startswith('wg_positive') and int(best.removeprefix('wg_positive'))>=32:extra=[]
if scores[reuse]<0:labels.append(reuse)
output=min((k for k in scores if k in ['output_permlane','output_pipeline','output_permlane_pipeline']),key=scores.get)
ods=[json.loads(p.read_text()) for p in sorted((w/'results').glob('s4trace-output-permlane-long-r?.json'))]
effect=[d['timing']['output_permlane_pipeline']['median_us']-d['timing']['output_pipeline']['median_us'] for d in ods]
if scores['output_permlane_pipeline']<0 and st.median(effect)<=max(effect)-min(effect):output='output_permlane_pipeline'
if scores[output]<0:
 if output=='output_permlane_pipeline':labels+=['output_pipeline','output_permlane_pipeline']
 else:labels.append(output)
vd=[json.loads(p.read_text()) for p in sorted((w/'results').glob('s4trace-output-vgpr-long-r?.json'))]
vde=st.median(d['timing']['output_vgpr_direct']['median_us']-d['timing']['output_permlane_pipeline']['median_us'] for d in vd)
if vde<0 and scores['output_vgpr_direct']<scores[output]:
 labels=[k for k in labels if k not in ['output_pipeline','output_permlane_pipeline','output_permlane']]
 labels+=['output_permlane','output_vgpr_direct']
# Replace superseded output-transfer/permutation implementations with the natural LDS layout.
ld=[json.loads(p.read_text()) for p in sorted((w/'results').glob('s4trace-lds-pipeline-long-r?.json'))]
if st.median(d['timing']['lds_output']['median_us']-d['timing']['static_a_ring_phase']['median_us'] for d in ld)<0:
 labels=[k for k in labels if k not in ['output_pipeline','output_permlane','output_permlane_pipeline','output_vgpr_direct']];labels.append('lds_output')
 read_effect=[d['timing']['lds_output_pipeline']['median_us']-d['timing']['lds_output']['median_us'] for d in ld]
 if st.median(read_effect)<=max(read_effect)-min(read_effect):labels.append('lds_output_pipeline')
# Native orientation requires its compatible output representation; compare against the LDS control.
nd=[json.loads(p.read_text()) for p in sorted((w/'results').glob('s4trace-native-orientation-long-r?.json'))]
if st.median(d['timing']['native_token_orientation']['median_us']-d['timing']['lds_output']['median_us'] for d in nd)<-1 and scores['native_token_orientation']<scores[labels[-1]]:
 labels=[k for k in labels if k not in ['lds_output_pipeline']];labels.append('native_token_orientation')
nr=json.loads((w/'specs/native-reuse-manifest.json').read_text())[0];nrd=[json.loads(p.read_text()) for p in sorted((w/'results').glob(nr['id']+'-long-r?.json'))]
nr_effect=st.median(d['timing']['native_token_reuse']['median_us']-d['timing']['lds_output']['median_us'] for d in nrd)
if nr_effect<-5:
 labels=[k for k in labels if k not in ['lds_output_pipeline','native_token_orientation']];labels+=['native_token_orientation','native_token_reuse'];vm['native_token_reuse']=next(v for v in nr['variants'] if v['label']=='native_token_reuse')
def composed(name,text,parent,description):
 import subprocess as sp
 raw=w/'kernels'/(name.replace('_','-')+'-delivery.s');dst=raw.with_name(raw.stem+'-fixed.s');src=w/parent['spec'].split(':')[1].removeprefix('/workspace/');raw.write_text(text)
 raw.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),text.splitlines(True),fromfile=str(src.relative_to(w)),tofile=str(raw.relative_to(w)))))
 (w/'specs'/(name+'-delivery-lineage.json')).write_text(json.dumps(dict(parent=str(src.relative_to(w)),parent_sha256=parent['sha256'],output=str(raw.relative_to(w)),output_sha256=hashlib.sha256(raw.read_bytes()).hexdigest(),description=description),indent=2)+'\n')
 sp.run(['python','patches/hazscan.py','fix',str(raw),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+name+'-delivery-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o','results/build/'+name+'-delivery.o'],check=True)
 dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(raw.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(raw.relative_to(w)),tofile=str(dst.relative_to(w)))))
 return dict(label=name,spec=f'{name}=plain:/workspace/kernels/{dst.name}:3200:8196:block=512,info0=0,nosk=1',sha256=hashlib.sha256(dst.read_bytes()).hexdigest())
# Reorder output cache policy after the changed output layout, where its measured effect is visible.
policy=min(['lds_output','lds_output_plain','lds_output_nt'],key=lambda k:st.median(d['timing'][k]['median_us']-d['timing']['lds_output']['median_us'] for d in ld))
if policy in ['lds_output_plain','lds_output_nt'] and 'native_token_orientation' not in labels and 'lds_output' in labels:
 import re
 labels=[k for k in labels if k!='output_sc1']
 begin=labels.index('scalar_a_ring')
 def plain_stores(text):return ''.join(re.sub(r'\s+sc1\b','',l) if l.startswith('buffer_store') else l for l in text.splitlines(True))
 for k in labels[begin:]:
  parent=vm[k];text=(w/parent['spec'].split(':')[1].removeprefix('/workspace/')).read_text();text=plain_stores(text);vm[k]=composed(k+'_plain_output',text,parent,'Remove superseded output-store sc1 before the natural output layout');vm[k]['label']=k;vm[k]['spec']=vm[k]['spec'].replace(k+'_plain_output=',k+'=')
 if policy=='lds_output_nt':
  parent=vm[labels[-1]];text=(w/parent['spec'].split(':')[1].removeprefix('/workspace/')).read_text();a=text.index('// s4trace shape-specialized LDS output');b=text.index('s_endpgm',a);q=text[a:b];assert q.count('buffer_store_dwordx4')==16
  q=''.join(l.rstrip()+' nt\n' if l.startswith('buffer_store_dwordx4') else l for l in q.splitlines(True));text=text[:a]+q+text[b:];vm['output_nt_natural']=composed('output_nt_natural',text,parent,'Select nontemporal output stores once, after the natural contiguous output layout');labels.append('output_nt_natural')
td=[json.loads(p.read_text()) for p in sorted((w/'results').glob('s4trace-token-reuse-order-long-r?.json'))]
if st.median(d['timing']['token_reuse_order']['median_us']-d['timing']['output_permlane_pipeline']['median_us'] for d in td)<0 and 'native_token_orientation' not in labels:
 parent=vm[labels[-1]];text=(w/parent['spec'].split(':')[1].removeprefix('/workspace/')).read_text();token=(w/'kernels/token-reuse-order-fixed.s').read_text();mark='label_Summation_End_6:';text=token.split(mark)[0]+mark+text.split(mark,1)[1];vm['token_reuse_order']=composed('token_reuse_order',text,parent,'Token-major MFMA reuse order on selected output transport');labels.append('token_reuse_order')
vd=[json.loads(p.read_text()) for p in sorted((w/'results').glob('s4trace-vector-advance-long-r?.json'))]
vkey=min(['vector_operands','vector_scales','vector_all'],key=lambda k:st.median(d['timing'][k]['median_us']-d['timing']['output_permlane_pipeline']['median_us'] for d in vd))
if st.median(d['timing'][vkey]['median_us']-d['timing']['output_permlane_pipeline']['median_us'] for d in vd)<0:
 from prepare_vector_advance import patch
 parent=vm[labels[-1]];text=(w/parent['spec'].split(':')[1].removeprefix('/workspace/')).read_text();roles={'vector_operands':['A','B'],'vector_scales':['SA','SB'],'vector_all':['A','B','SA','SB']}[vkey];text,counts=patch(text,roles);vm[vkey]=composed(vkey,text,parent,'Vector offset advancement on selected compute/output schedule');labels.append(vkey)
cache=min((k for k in scores if k in ['token_nt','token_sc1','scales_nt','weight_sc1']),key=scores.get)
if scores[cache]<0:
 if labels[-1]!='static_a_ring_phase':
  # Input hint commutes with the retained output schedule; emit and compile its actual timed successor.
  import subprocess as sp
  parent=vm[labels[-1]];src=w/parent['spec'].split(':')[1].removeprefix('/workspace/');kind,hint={'token_nt':('sgprSrdB:','nt'),'token_sc1':('sgprSrdB:','sc1'),'scales_nt':('sgprSrdMXS','nt'),'weight_sc1':('sgprSrdA:','sc1')}[cache];lines=[];count=0
  for l in src.read_text().splitlines(True):
   if l.startswith('buffer_load') and kind in l:
    a,sep,b=l.partition('//');a=a.replace(' lds',' '+hint+' lds') if ' lds' in a else a.rstrip()+' '+hint;l=a.rstrip()+(' '+sep+b if sep else '\n');count+=1
   lines.append(l)
  assert count
  raw=w/'kernels'/(cache.replace('_','-')+'-delivery.s');raw.write_text(''.join(lines));dst=raw.with_name(raw.stem+'-fixed.s')
  (w/'specs'/(cache+'-delivery-lineage.json')).write_text(json.dumps(dict(parent=str(src.relative_to(w)),parent_sha256=parent['sha256'],output=str(raw.relative_to(w)),output_sha256=hashlib.sha256(raw.read_bytes()).hexdigest(),description='Selected input cache policy composed after selected output schedule'),indent=2)+'\n')
  raw.with_suffix('.diff').write_text(''.join(difflib.unified_diff(src.read_text().splitlines(True),lines,fromfile=str(src.relative_to(w)),tofile=str(raw.relative_to(w)))))
  sp.run(['python','patches/hazscan.py','fix',str(raw),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+cache+'-delivery-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o','results/build/'+cache+'-delivery.o'],check=True)
  dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(raw.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(raw.relative_to(w)),tofile=str(dst.relative_to(w)))))
  vm[cache]=dict(vm[cache],sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),spec=vm[cache]['spec'].replace(vm[cache]['spec'].split(':')[1],'/workspace/'+str(dst.relative_to(w))))
 labels.append(cache)
parent_variant=vm[labels[-1]]
for k in extra:
 vm[k]=dict(vm[k],sha256=parent_variant['sha256'],spec=vm[k]['spec'].replace(vm[k]['spec'].split(':')[1],parent_variant['spec'].split(':')[1]));parent_variant=vm[k]
labels+=extra;desc={q['label']:q for q in phase['path_rows']};desc.update({v:dict(label=v,description=('XCD grouping: 8 XCDs / 256 CUs' if v.startswith('xcd8_') else 'weight workgroup grouping: WGM='+str(-int(v.rsplit('negative',1)[1]) if 'negative' in v else int(v.rsplit('positive',1)[1]))),produced_by='hook') for v in extra})
desc.update({k:dict(label=k,description='token-specific LDS reuse completion',produced_by='hand-patched assembly') for k in labels if k.startswith('token_reuse_wait')})
desc.update({k:dict(label=k,description={'token_nt':'nontemporal token loads','token_sc1':'token-load cache scope','scales_nt':'nontemporal packed-scale loads','weight_sc1':'weight-load cache scope'}[k],produced_by='hand-patched assembly') for k in labels if k in ['token_nt','token_sc1','scales_nt','weight_sc1']})
desc['eight_base']=dict(desc['eight_base'],description='Chain base (tuned): generated eight-wave 2×4 MT256×256×128')
desc.update({k:dict(label=k,description={'output_pipeline':'output conversion/store overlap','output_permlane':'register-only output permutation','output_permlane_pipeline':'register-only output permutation'}[k],produced_by='hand-patched assembly') for k in labels if k.startswith('output_p')})
level_key=min((k for k in scores if k.startswith('priority_level')),key=scores.get)
if scores[level_key]<-1:
 import subprocess as sp
 level=int(level_key[-1]);begin=labels.index('mfma_priority')
 for k in labels[begin:]:
  v=vm[k];parent=w/v['spec'].split(':')[1].removeprefix('/workspace/');raw=w/'kernels'/(k.replace('_','-')+'-priority'+str(level)+'-delivery.s');dst=raw.with_name(raw.stem+'-fixed.s');t=parent.read_text();assert 's_setprio 1' in t
  s=t.replace('s_setprio 1','s_setprio '+str(level));raw.write_text(s);raw.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),s.splitlines(True),fromfile=str(parent.relative_to(w)),tofile=str(raw.relative_to(w)))))
  (w/'specs'/(k+'-priority-delivery-lineage.json')).write_text(json.dumps(dict(parent=str(parent.relative_to(w)),parent_sha256=v['sha256'],output=str(raw.relative_to(w)),output_sha256=hashlib.sha256(raw.read_bytes()).hexdigest(),description='Retain selected priority level once at the MFMA-priority row and throughout its downstream schedule',level=level),indent=2)+'\n')
  sp.run(['python','patches/hazscan.py','fix',str(raw),str(dst)],check=True);sp.run(['python','patches/hazscan.py','scan',str(dst),'--json','specs/'+k+'-priority-delivery-hazards.json'],check=True);sp.run(['clang','-x','assembler','-target','amdgcn-amd-amdhsa','-mcpu=gfx950','-mcode-object-version=4','-c',str(dst),'-o','results/build/'+k+'-priority-delivery.o'],check=True);dst.with_suffix('.diff').write_text(''.join(difflib.unified_diff(raw.read_text().splitlines(True),dst.read_text().splitlines(True),fromfile=str(raw.relative_to(w)),tofile=str(dst.relative_to(w)))))
  vm[k]=dict(v,sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),spec=v['spec'].replace(v['spec'].split(':')[1],'/workspace/'+str(dst.relative_to(w))))
 desc['mfma_priority']=dict(desc['mfma_priority'],description='MFMA priority level '+str(level))
desc.update({k:dict(label=k,description={'lds_output':'natural contiguous output via bank-swizzled LDS','lds_output_pipeline':'overlap contiguous output LDS reads','native_token_orientation':'native token-as-A MFMA orientation','token_reuse_order':'token-major MFMA reuse order','vector_operands':'vector operand offset advancement','vector_scales':'vector scale offset advancement','vector_all':'vector operand/scale offset advancement','output_nt_natural':'nontemporal contiguous output stores','native_token_reuse':'token-major MFMA reuse with native orientation'}[k],produced_by='hand-patched assembly') for k in labels if k in ['lds_output','lds_output_pipeline','native_token_orientation','token_reuse_order','vector_operands','vector_scales','vector_all','output_nt_natural','native_token_reuse']})
desc['output_vgpr_direct']=dict(label='output_vgpr_direct',description='direct VGPR accumulator conversion',produced_by='hand-patched assembly')
r['path_rows']=[desc[k] for k in labels];r['variants']=[vm[k] for k in labels]+[vm['four_final']];r['final']=labels[-1];(w/'specs/final-manifest.json').write_text(json.dumps([r],indent=2)+'\n')
# Every selected row keeps the exact source bytes; launch changes have their own diff.
previous=None;lineage=[]
for k in labels:
 v=vm[k]
 if k=='prod':continue
 p=w/v['spec'].split(':')[1].removeprefix('/workspace/');assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256']
 if previous:
  q=vm[previous];pp=w/q['spec'].split(':')[1].removeprefix('/workspace/');diff=w/'specs/path-diffs'/(k+'.diff');diff.parent.mkdir(exist_ok=True);diff.write_text(''.join(difflib.unified_diff(pp.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(pp.relative_to(w)),tofile=str(p.relative_to(w)))));ld=w/'specs/path-diffs'/(k+'-launch.diff');ld.write_text(''.join(difflib.unified_diff([q['spec']+'\n'],[v['spec']+'\n'],fromfile=previous,tofile=k)))
  lineage.append(dict(label=k,parent=str(pp.relative_to(w)),parent_sha256=q['sha256'],source=str(p.relative_to(w)),sha256=v['sha256'],diff=str(diff.relative_to(w)),parent_launch=q['spec'],launch=v['spec'],launch_diff=str(ld.relative_to(w))))
 previous=k
(w/'specs/final-path-lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');print('DELIVERY_SELECTED',r['final'],'group score',scores[best],'reuse score',scores[reuse])
