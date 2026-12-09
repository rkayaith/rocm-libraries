# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib,shutil,sys
from project import through_lds,regschedule
W=Path(__file__).resolve().parents[1];B=W.parent
import hazscan
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
lineage=[];manifest=[]
for original in json.loads((W/'inputs/plsin2/specs/manifest.json').read_text()):
 r={k:v for k,v in original.items() if k not in ['variants','path_rows','final']};r.update(id='regw-'+r['shape'],variants=[],path_rows=[],final='final',register_step='register_weights',removal='removal',current_final='current_final')
 M,N,K=r['M'],r['N'],r['K'];shape=r['shape'];srcs={v['label']:(W/'inputs/plsin2'/q['kernel_path']).read_text() for v,q in zip(original['variants'][1:],original['path_rows'][1:])};ovs={v['label']:v for v in original['variants']};parent=None
 def put(name,text,template,desc,requires=False,why='Operates on launch, LDS, or output state; supports generated LDS weights.',chain=True):
  nonlocal_dummy=None
  global parent
  p=W/'kernels'/f'{shape}-{name}.s';p.write_text(text)
  if name not in ['tuned','base']:
   audit=hazscan.scan(p)
   if audit['sites']:
    q=p.with_suffix('.raw.s');shutil.copyfile(p,q);fix=hazscan.fix(q,p);assert fix['remaining']==0
   assert hazscan.scan(p)['sites']==0
   text=p.read_text()
  parts=template['spec'].split(':');layout=parts[0].split('=',1)[1]
  if name not in ['tuned','base']:
   layout=('c' if layout=='pc' else 'plain') if ('generated A DTL offsets' in text) else layout
  # rt.py layouts are validated separately: raw weights + compact SW = plainc.
  parts[0]=name+'='+layout;parts[1]='/workspace/kernels/'+p.name
  spec=':'.join(parts)
  rec=dict(shape=shape,label=name,path=str(p.relative_to(W)),sha256=sha(text),parent_sha256=sha(parent) if parent else None,generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',description=desc,requires_register_weights=requires,reason=why)
  if parent:
   diff=p.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(parent.splitlines(True),text.splitlines(True),fromfile='previous',tofile=p.name)));rec['diff']=str(diff.relative_to(W))
  lineage.append(rec);r['variants'].append(dict(label=name,spec=spec,sha256=sha(text)))
  if chain:r['path_rows'].append(dict(label=name,description=desc,produced_by='generated (TensileLite)' if name in ['tuned','base'] else 'hand-patched assembly',kernel_path=str(p.relative_to(W)),requires_register_weights=requires,reason=why));parent=text
 v=original['variants'][0];q=original['path_rows'][0];r['variants'].append(v);r['path_rows'].append(q);shutil.copyfile(W/'inputs/plsin2'/q['kernel_path'],W/q['kernel_path'])
 for name,v in zip(['tuned','base'],original['variants'][1:3]):put(name,srcs[v['label']],v,original['path_rows'][original['variants'].index(v)]['description']);
 r['tuned_label']='tuned'
 # Generated parent -> fixed rolled whole-K schedule, retaining parent
 # prologue and stock epilogue. No register-weight prerequisite remains.
 for name,old,desc in [('fixed_rolled','raw_rolled_generic','fixed-whole-K-schedule: rolled 256-K body, generated LDS weights; generated prologue and stock epilogue retained'),('specialized','raw_rolled_specialized','specialized-prologue: skip generated dispatch/tile setup; generated LDS weights and rolled stock-epilogue body retained'),('unroll','raw_unrolled_specialized','whole-K-loop-unroll: distinct operand stages and one straight-line body per 256-K tile, generated LDS weights')]:
  put(name,through_lds(srcs[old],M,N,K),ovs[old],desc)
 ring='preshuffle_ring_stock';lean='preshuffle_ring_lean'
 for name,old,desc in [('ring',ring,'lds-ring: fill all K tiles of BOTH operands and scales in distinct LDS stages before MFMAs'),('lean',lean,'lean-epilogue: direct non-temporal BF16 stores replace the generated epilogue')]:put(name,through_lds(regschedule(srcs[old],ring_weights=True),M,N,K),ovs[old],desc)
 # Apply all remaining launch, LDS and output features before register weights.
 start=next(i for i,v in enumerate(original['variants']) if v['label']==lean)+1
 earlypre=3
 for ix in range(start,len(original['variants'])):
  v=original['variants'][ix];old=v['label'];desc=original['path_rows'][ix]['description'];name=old
  if 'prefetch-lookahead' in desc and old=='short5120_base':continue
  put(name,through_lds(regschedule(srcs[old],ring_weights=True,pre=earlypre),M,N,K),v,desc)
 finalold=original['final'];fin=srcs[finalold];v=ovs[finalold]
 put('register_weights',regschedule(fin,ring_weights=True,pre=earlypre),v,'preshuffle-to-registers: one folded change from generated row-major LDS weights to coalesced COL16_4R16 register loads; same whole-K issue order',False,'Switches the weight delivery path; all preceding launch/LDS/output optimizations already work with LDS weights.')
 put('weight_lookahead',regschedule(fin,la=3,pre=earlypre),v,'weight-prefetch-lookahead: three 256-K tiles ahead instead of issuing all K tiles in the prologue',True,'This row specifically schedules VGPR weight buffers; an LDS-prefetch analogue is included in the removal check.')
 pre=3 if N==128 else 2;la=3 if N==128 else 4
 if N==32:put('weight_lookahead4',regschedule(fin,la=4,pre=earlypre),v,'weight-prefetch-lookahead re-tune: four 256-K tiles ahead',True,'Retunes the preceding VGPR prefetch window.')
 
 if N==32:put('final',regschedule(fin,la=la,pre=pre),v,'early-weight-fill re-tune: two weight tiles before the kernel-argument wait instead of three',True,'Retunes the existing early weight issue count, as in the current final.')
 else:
  r['final']='weight_lookahead'
  r['path_rows'][-1]['description']+='; reordered final'
 put('removal',through_lds(regschedule(fin,la=la,pre=pre),M,N,K),v,'Removal check: reordered final with generated row-major LDS weight delivery; every other instruction/issue placement retained',False,chain=False)
 put('current_final',fin,v,'Current plsin2 final, exact frozen source bytes',False,chain=False)
 manifest.append(r)
(W/'specs/manifest.json').write_text(json.dumps(manifest,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(lineage,indent=2)+'\n')
print('PREPARED',[(r['shape'],len(r['variants'])) for r in manifest])
