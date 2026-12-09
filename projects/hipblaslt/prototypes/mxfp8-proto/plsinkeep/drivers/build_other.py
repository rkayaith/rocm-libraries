# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Independent fixed-K final-level experiment builder for the remaining chains."""
import json,re,copy,hashlib,sys,os
from pathlib import Path
from preserve import ring
from native_features import native
from inherit_parameters import inherit
from reparent import raw_stock
from fused_specialize import aligned_hoist,specialize_store_setup,trim,orphan_trim,minimal_n128_setup
W=Path(__file__).resolve().parents[1]
sh=sys.argv[1];r=copy.deepcopy(next(r for r in json.loads((W/os.environ.get('OTHER_INPUT_MANIFEST','specs/manifest.json')).read_text()) if r['shape']==sh));f=next(r for r in json.loads((W/'specs/frozen-manifest.json').read_text()) if r['shape']==sh)
parent=inherit(native((W/next(v['frozen_path'] for v in f['variants'] if v['label']=='ring_step')).read_text()),r)
stock=(W/f'kernels/generated/m{r["M"]}n{r["N"]}k{r["K"]}-miav1/kernel.s').read_text()
base=next(v for v in f['variants'] if v['label']==('no_entry_register_weights' if sh=='32_1280_8192' else 'register_weights'))
entry=next(v for v in f['variants'] if v['label']==f['final'])
def build(label,nd=5,entryfill=True,cross=1,partial=1,align=True,special=True,a1=1,nt=False,lb=3,sourcev=None,barriertrim=False,wide=False,mapping=True,vectortrim=False,readspread=False,handscales=False,minrestore=False):
 v=copy.deepcopy(sourcev or (entry if entryfill else base));s=(W/v['frozen_path']).read_text()
 # The K re-emitter retains the input's first-MFMA accumulator semantics.
 seen=set();lines=[];inits=[]
 for l in s.splitlines(True):
  if l.startswith('v_mfma'):
   ps=l.rstrip().split(', ');dest=ps[0].split()[-1]
   if dest not in seen:
    seen.add(dest);ps[3]='0' if a1 else dest;l=', '.join(ps)+'\n'
    if not a1:
     m=re.fullmatch(r'(v|acc)\[(\d+):(\d+)\]',dest);assert m
     inits.extend(f'{"v_mov_b32 v" if m[1]=="v" else "v_accvgpr_write_b32 acc"}{i}, 0 // retained parent accumulator zero initialization\n' for i in range(int(m[2]),int(m[3])+1))
  lines.append(l)
 s=''.join(lines)
 if inits:s=s.replace('s_waitcnt lgkmcnt(0) // kernargs\n','s_waitcnt lgkmcnt(0) // kernargs\n'+''.join(inits),1)
 m=re.search(r'/\* ===== (?:s5120|m4096n128) fast path: (.*?) =====',s);opts=m[1]
 for k,val in dict(fil=6 if readspread else 0,nd=nd,lrp=cross,lgp=partial,a1=a1,nops=1,st='wide' if wide else 'nt' if nt else 'plain',wst='nt' if nt else 'plain',lb=lb).items():
  opts=re.sub(r'\b'+k+r'=[^ ]*',k+'='+str(val),opts) if re.search(r'\b'+k+'=',opts) else opts+' '+k+'='+str(val)
 if sh=='128_1280_4096':opts=re.sub(r'\bmap=[^ ]*','map='+('xcd' if mapping else 'lin'),opts)
 s=s[:m.start(1)]+opts+s[m.end(1):]
 s=raw_stock(ring(inherit(native(s,hand_scales=handscales),r),parent),stock)
 if align:
  assert not handscales
  s=aligned_hoist(s)
 if special:
  s=specialize_store_setup(s)
  if minrestore:s=minimal_n128_setup(s)
 if barriertrim:s=trim(s)
 if vectortrim:s=orphan_trim(s,n128_full=(vectortrim==2))
 p=W/'kernels'/f'{sh}-{label}.s';p.write_text(s);parts=v['spec'].split(':');parts[0]=label+'='+parts[0].split('=')[1];parts[1]='/workspace/'+str(p.relative_to(W));v.update(label=label,spec=':'.join(parts),sha256=hashlib.sha256(p.read_bytes()).hexdigest(),audit_control=True,final_level_control=True);return v
if __name__=='__main__':
 r['variants']=[v for v in r['variants'] if not v.get('final_level_control') and not v.get('historical_comparator')]
 cases=[('tail_native',dict(nd=2,entryfill=False,cross=0,partial=0,align=False,special=False,a1=0)),('tail_cross',dict(nd=2,entryfill=False,partial=0,align=False,special=False,a1=0)),('tail_partial',dict(nd=2,entryfill=False,align=False,special=False,a1=0)),('tail_aligned',dict(nd=2,entryfill=False,special=False,a1=0)),('tail_specialized',dict(nd=2,entryfill=False,a1=0)),('tail_entry',dict(nd=2,a1=0)),('tail_window',dict(a1=0)),('tail_final',dict()),('without_entry',dict(entryfill=False)),('without_lookahead',dict(nd=2)),('without_cross',dict(cross=0)),('without_interleave',dict(partial=0)),('without_aligned',dict(align=False)),('without_specialized',dict(special=False)),('without_trim',dict(a1=0)),('without_plain_store',dict(nt=True)),('without_activation_lookahead',dict(lb=2)),('add_lds_read_prefetch',dict(cross=2))]
 # Experiments include old rows to identify attribution and select the final chain.
 for label,opts in cases:r['variants'].append(build(label,**opts))
 v=copy.deepcopy(entry);v['label']='sepopt_final';parts=v['spec'].split(':');parts[0]='sepopt_final='+parts[0].split('=')[1];parts[1]='/workspace/'+v['frozen_path'];v.update(spec=':'.join(parts),sha256=v['parent_sha256'],historical_comparator=True,audit_control=True);r['variants'].append(v)
 r.update(id='other-v1-'+sh,final='tail_final');(W/'specs/manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('OTHER_BUILT',sh,len(r['variants']))
