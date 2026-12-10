# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json,copy,hashlib,difflib,os
import hazscan
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/fixed-chain.json').read_text())[0];rr=copy.deepcopy(r);rr.update(id='fused-tuning',variants=[],path_rows=[],sustained_required=True)
bv=next(v for v in r['variants'] if v['label']=='epilogue_overlap_fixed');rr['variants']=[next(v for v in r['variants'] if v['label']=='prod'),bv];rr['final_candidates']=[]
def path(v):return v['spec'].split(':')[1].removeprefix('/workspace/')
def put(v,n,t):
 p=path(v);s=(w/p).read_text();f=w/'kernels/fused-tuning'/f'{n}.s';f.parent.mkdir(exist_ok=True);f.write_text(t)
 if os.environ.get('SCAN_AS_BUILT'):
  q=hazscan.scan(f)
  if q['sites']:
   hz=f.with_suffix('.hz.s');hazscan.fix(f,hz);f.write_bytes(hz.read_bytes());hz.unlink();t=f.read_text()
  assert hazscan.scan(f)['sites']==0
 f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=p,tofile=str(f.relative_to(w)))))
 q=copy.deepcopy(v);q.update(label=n,spec=n+'='+v['spec'].split('=',1)[1].replace(p,str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=p,parent_sha256=hashlib.sha256(s.encode()).hexdigest());rr['variants'].append(q);rr['final_candidates'].append(n);return q
source=lambda v:(w/path(v)).read_text()
def byte(s):
 old='v_bfe_u32 v219, v0, 4, 2\nv_lshlrev_b32 v219, 3, v219\nv_mov_b32 v198, s99\nv_add_u32 v198, 98304, v198';assert s.count(old)==1;t=s.replace(old,'v_and_b32 v198, 63, v0\nv_lshrrev_b32 v198, 4, v198\nv_add_u32 v198, s99, v198\nv_add_u32 v198, 98304, v198');t,n=re.subn(r'ds_read_b32 (v(?:18|19|220|221)), v198',r'ds_read_u8 \1, v198',t);assert n==40;t,n=re.subn(r'^v_lshrrev_b32 v(18|19|220|221), v219, v\1\n','',t,flags=re.M);assert n==40;return t
def overlap(s):
 a=s.index('s_mov_b32 m0, 0x30000',s.index('label_PLSKEEP_Fused_Loop:'));b=s.index('\nv_mfma',a);setup=s[a:b];c=s.index('v_accvgpr_read_b32 v52, acc0',b);pre=re.sub(r'^s_nop \d+ // hazscan: mfma-raw\n','',s[b:c],flags=re.M);return s[:a]+pre+'\n'+setup+'\n'+s[c:]
def pack(s):
 a=s.index('label_PLSKEEP_Fused_Loop:');b=s.index('label_SkipPreloopGR:',a);t,n=re.subn(r'^v_add_f32 (v\d+), 0, \1\n','',s[a:b],flags=re.M);assert n==48;return s[:a]+t+s[b:]
def setup(s):
 # Stride check is distributed before the existing final eligibility comparison.
 p=s.index('s_cmp_eq_u32 s98, 0',s.index('/* K tile 18 */'));s=s[:p]+'s_cmp_eq_u32 s52, 1152\ns_cselect_b32 s98, s98, 1\n'+s[p:]
 a=s.index('s_mul_i32 s8, s[sgprWorkGroup1], 96',s.index('label_PLSKEEP_Fused_Loop:'));b=s.index('s_mov_b32 s15, Srd127_96',a)
 return s[:a]+'''/* Specialized generated output address setup; full tiles and stride1152 guarded. */
s_mul_i32 s8, s[sgprWorkGroup1], 221184
s_mov_b32 s14, 221184
s_add_u32 s12, s[sgprAddressD], s8
s_addc_u32 s13, s[sgprAddressD+1], 0
'''+s[b:]
vbyte=put(bv,'fused_byte_sa',byte(source(bv)))
vo=put(bv,'fused_address_overlap',overlap(source(bv)))
vp=put(vo,'fused_overlap_pack',pack(source(vo)))
vpb=put(vp,'fused_overlap_pack_byte',byte(source(vp)))
vs=put(bv,'fused_setup_only',setup(source(bv)))
vso=put(vs,'fused_setup_overlap',overlap(source(vs)))
vsop=put(vso,'fused_setup_overlap_pack',pack(source(vso)))
vsopb=put(vsop,'fused_setup_overlap_pack_byte',byte(source(vsop)))
# Control: pack directly without changing independent address timing.
vpp=put(bv,'fused_pack_only',pack(source(bv)))
(w/'specs/fused-tuning.json').write_text(json.dumps([rr],indent=2)+'\n');print('FUSED_TUNING_BUILT',len(rr['variants']))
