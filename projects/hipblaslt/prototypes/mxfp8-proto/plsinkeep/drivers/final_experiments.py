# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Final-level add-back controls; all new paths retain native store/read contracts."""
import json,re,copy,hashlib
from pathlib import Path
from preserve import ring
import rebuild
from native_features import native
from inherit_parameters import inherit
from reparent import one_wave,raw_stock
W=Path(__file__).resolve().parents[1]
r=copy.deepcopy(json.loads((W/'specs/completed-32_1280_4096.json').read_text())[0]);frozen=json.loads((W/'specs/frozen-manifest.json').read_text())[0]
base=next(v for v in frozen['variants'] if v['label']=='no_entry_register_weights');entry=next(v for v in frozen['variants'] if v['label']=='entry_window')
parent_ring=inherit(native((W/next(v['frozen_path'] for v in frozen['variants'] if v['label']=='ring_step')).read_text()),r)
ow=(W/'kernels/generated/m4096n32k1280-onewave/kernel.s').read_text()
def build(label,flags,entryfill=False):
 v=copy.deepcopy(entry if entryfill else base);s=rebuild.source((W/v['frozen_path']).read_text(),r['shape'],'no_entry_register_weights')
 if flags.get('a1')==1:
  s=re.sub(r'^v_mov_b32 v\d+, 0 // retained parent accumulator zero initialization\n','',s,flags=re.M)
  seen=set();lines=[]
  for l in s.splitlines(True):
   if l.startswith('v_mfma'):
    ps=l.rstrip().split(', ');dest=ps[0].split()[-1]
    if dest not in seen:ps[3]='0';seen.add(dest);l=', '.join(ps)+'\n'
   lines.append(l)
  s=''.join(lines)
 # Native re-emitter exposes explicit window distance in addition to PGR2.
 m=re.search(r'/\* ===== s5120 fast path: (.*?) =====',s)
 opts=m[1]
 for k,val in flags.items():
  if re.search(r'\b'+k+'=',opts):opts=re.sub(r'\b'+k+r'=[^ ]*',k+'='+str(val),opts)
  else:opts+=' '+k+'='+str(val)
 s=s[:m.start(1)]+opts+s[m.end(1):]
 s=inherit(native(s),r);s=one_wave(s,ow);s=raw_stock(ring(s,parent_ring,ow),ow)
 p=W/'kernels'/('32_1280_4096-'+label+'.s');p.write_text(s)
 parts=v['spec'].split(':');parts[0]=label+'='+parts[0].split('=')[1];parts[1]='/workspace/'+str(p.relative_to(W));v.update(label=label,spec=':'.join(parts),sha256=hashlib.sha256(p.read_bytes()).hexdigest(),audit_control=True)
 return v
# Match published final first: all disabled incremental flags.
common=dict(lrp=0,lgp=0,a1=0,nops=1,st='plain',nd=2)
variants=[copy.deepcopy(next(v for v in r['variants'] if v['label']=='prod')),copy.deepcopy(next(v for v in r['variants'] if v['label']=='no_entry_register_weights'))]
variants[-1]['label']='ready1';variants[-1]['spec']=variants[-1]['spec'].replace('no_entry_register_weights=','ready1=',1);variants[-1]['audit_control']=True
cases=[('final_entry',{},True),('final_lookahead',dict(nd=3),False),('final_interleave',dict(lgp=1),False),('final_cross',dict(lrp=1),False),('final_trim',dict(a1=1,nops=0),False),('final_nt',dict(st='nt'),False),('final_tail',dict(nd=3,lrp=1,lgp=0,a1=1,nops=0),True),('final_tail_interleave',dict(nd=3,lrp=1,lgp=1,a1=1,nops=0),True),('final_tail_no_cross',dict(nd=3,a1=1,nops=0),True),('final_tail_no_trim',dict(nd=3,lrp=1),True),('final_tail_no_lookahead',dict(lrp=1,a1=1,nops=0),True)]
for label,flags,ef in cases:variants.append(build(label,common|flags,ef))
sv=copy.deepcopy(entry);sv['label']='sepopt_final';parts=sv['spec'].split(':');parts[0]='sepopt_final='+parts[0].split('=')[1];parts[1]='/workspace/'+sv['frozen_path'];sv['spec']=':'.join(parts);sv['sha256']=sv['parent_sha256'];sv['audit_control']=True;variants.append(sv)
r.update(id='final-level-32_1280_4096-v1',variants=variants,path_rows=[],final='ready1');(W/'specs/manifest.json').write_text(json.dumps([r],indent=2)+'\n')
print('EXPERIMENTS',len(variants))
