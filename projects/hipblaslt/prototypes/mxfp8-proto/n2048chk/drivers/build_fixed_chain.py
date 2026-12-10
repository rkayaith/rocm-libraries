# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,re,copy,hashlib,difflib,os
import specialized_epilogue,epilogue_overlap
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/complete-manifest.json').read_text())[0];rr=copy.deepcopy(r);rr.update(id='fixed-chain',variants=[],path_rows=[],sustained_required=True)
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
def put(v,label,s,parent):
 p=w/parent;t=p.read_text();f=w/'kernels/fixed-chain'/f'{label}.s';f.parent.mkdir(exist_ok=True);f.write_text(s)
 if os.environ.get('SCAN_AS_BUILT'):
  import hazscan
  scan=hazscan.scan(f)
  if scan['sites']:
   hz=f.with_suffix('.hz.s');hazscan.fix(f,hz);f.write_bytes(hz.read_bytes());hz.unlink();s=f.read_text()
  assert hazscan.scan(f)['sites']==0,(label,scan)
 f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(t.splitlines(True),s.splitlines(True),fromfile=parent,tofile=str(f.relative_to(w)))))
 q=copy.deepcopy(v);q.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(parent,str(f.relative_to(w))),sha256=sha(s),audit_parent=parent,parent_sha256=sha(t));rr['variants'].append(q);return q
mapped={}
for v in r['variants']:
 n=v['label'];
 if n=='prod':rr['variants'].append(copy.deepcopy(v));mapped[n]=v;continue
 if n in ['previous_final','direct_terminal']:continue
 p=v['spec'].split(':')[1].removeprefix('/workspace/');s=(w/p).read_text()
 # Earlier rows compute all address scratch before issuing W(1); only wide-row and descendants alias it.
 k=s.find('// W(1) kh1 i1 h1');b=s.find('v_and_b32 v197, 63, v0',k)
 if k>=0 and b>=0 and re.search(r'^v_\w+[^\n]*\bv191\b',s[k:b],re.M):
  a=s.index('\n',k)+1;sec=s[a:b];t=s[:a]+re.sub(r'\bv191\b','v194',sec)+s[b:];q=put(v,n+'_fixed',t,p)
 else:q=copy.deepcopy(v);rr['variants'].append(q)
 mapped[n]=q
for row in r['path_rows']:
 if row['label']=='direct_terminal':continue
 q=copy.deepcopy(row);q['label']=mapped[row['label']]['label'];q['kernel_path']=mapped[row['label']]['spec'].split(':')[1].removeprefix('/workspace/') if row['label']!='prod' else row['kernel_path']
 if row['label']=='widerow-JN-fwd_w1':q['correctness_fix']='Activation setup scratch v194 is disjoint from pending W(1) v160:191; this repairs the earliest failing wide-row implementation.'
 rr['path_rows'].append(q)
v=mapped['epilogue_overlap'];p=v['spec'].split(':')[1].removeprefix('/workspace/');s=(w/p).read_text()
# Specialized entry/ABI restoration and unchanged fused store addresses.
base=mapped['final_load_spread'];bp=base['spec'].split(':')[1].removeprefix('/workspace/');t=epilogue_overlap.overlap(specialized_epilogue.specialize((w/bp).read_text()));q=put(v,'specialized_epilogue',t,p)
rr['path_rows'].append(dict(label=q['label'],description='specialized-epilogue: launch-specialize argument reads and generated store setup; keep generated fused terminal stores and generic fallback',produced_by='hand-patched assembly',kernel_path=q['spec'].split(':')[1].removeprefix('/workspace/')))
# Place independent output address setup into the terminal accumulator dependency interval.
v=q;p=v['spec'].split(':')[1].removeprefix('/workspace/');s=(w/p).read_text();a=s.index('s_mov_b32 m0, 0x30000',s.index('label_PLSKEEP_Fused_Loop:'));b=s.index('\nv_mfma',a);setup=s[a:b];c=s.index('v_accvgpr_read_b32 v52, acc0',b);pre=s[b:c];pre=re.sub(r'^s_nop \d+ // hazscan: mfma-raw\n','',pre,flags=re.M);t=s[:a]+pre+'\n'+setup+'\n'+s[c:];q=put(v,'terminal_address_overlap',t,p)
rr['path_rows'].append(dict(label=q['label'],description='terminal-address-overlap: move unchanged generated output address setup after first terminal MFMA group to cover accumulator-read latency (beyond FlyDSL)',produced_by='hand-patched assembly',kernel_path=q['spec'].split(':')[1].removeprefix('/workspace/')))
# Finite MXFP8 inputs need direct BF16 conversion, as in FlyDSL.
v=q;p=v['spec'].split(':')[1].removeprefix('/workspace/');s=(w/p).read_text();a=s.index('label_PLSKEEP_Fused_Loop:');b=s.index('label_SkipPreloopGR:',a);sec=s[a:b];sec,n=re.subn(r'^v_add_f32 (v\d+), 0, \1\n','',sec,flags=re.M);assert n==48,n;t=s[:a]+sec+s[b:];q=put(v,'terminal_pack_direct',t,p)
rr['path_rows'].append(dict(label=q['label'],description='terminal-pack-direct: convert finite terminal accumulators directly to BF16, matching FlyDSL; retain generated MFMA/read/pack/LDS/store interleave',produced_by='hand-patched assembly',kernel_path=q['spec'].split(':')[1].removeprefix('/workspace/')))
# Byte SA control retains SB aligned dwords and native PLR.
v=q;p=v['spec'].split(':')[1].removeprefix('/workspace/');s=(w/p).read_text();old='v_bfe_u32 v219, v0, 4, 2\nv_lshlrev_b32 v219, 3, v219\nv_mov_b32 v198, s99\nv_add_u32 v198, 98304, v198';assert s.count(old)==1;t=s.replace(old,'v_and_b32 v198, 63, v0\nv_lshrrev_b32 v198, 4, v198\nv_add_u32 v198, s99, v198\nv_add_u32 v198, 98304, v198');t,n=re.subn(r'ds_read_b32 (v(?:18|19|220|221)), v198',r'ds_read_u8 \1, v198',t);assert n==40;t,n=re.subn(r'^v_lshrrev_b32 v(18|19|220|221), v219, v\1\n','',t,flags=re.M);assert n==40;q=put(v,'terminal_pack_byte_sa',t,p)
rr['candidate_path_rows']=rr['path_rows']+[dict(label=q['label'],description='compact-SA-byte-reads: replace aligned compact SA reads and lane shifts with byte reads; retain SB alignment and PLR',produced_by='hand-patched assembly',kernel_path=q['spec'].split(':')[1].removeprefix('/workspace/'))]
rr['final_candidates']=['epilogue_overlap_fixed','specialized_epilogue','terminal_address_overlap','terminal_pack_direct','terminal_pack_byte_sa'];rr['final']='terminal_pack_direct';rr['tuned_label']='n2048b-original-chain_base';(w/'specs/fixed-chain.json').write_text(json.dumps([rr],indent=2)+'\n')
# First timing all corrected chain rows; paired set chooses the actual final afterward.
print('FIXED_CHAIN_BUILT',len(rr['variants']))
