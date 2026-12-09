# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Split recorded bundles using frozen original bytes, recording every immediate-parent diff."""
from pathlib import Path
import json,hashlib,shutil,subprocess as sp,re,difflib
W=Path(__file__).resolve().parents[1];R=W.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
for n in ['kernels','inputs','specs','results','evidence']:(W/n).mkdir(exist_ok=True)
origins=[]
def load(name,manifest,shape):
 old=R/name;result=json.loads((old/'results.json').read_text());s=next(x for x in result['shapes'] if x['shape']==shape);m=next(x for x in json.loads((old/'specs'/manifest).read_text()) if x['shape']==shape)
 out={k:m[k] for k in ['M','N','K','shape','slots','final']};out.update(id='unbundle2-'+shape,variants=[],path_rows=[],sustained_required=False,tuned_label=next(x['label'] for x in s['rows'] if 'tuned-kernels' in x['description']))
 for q in s['rows']:
  v=dict(next(x for x in m['variants'] if x['label']==q['label']));p=old/q['kernel_path'];dst=W/'kernels'/f'{shape}-{q["label"]}{p.suffix}'
  dst.write_bytes(p.read_bytes());(W/'inputs'/dst.name).write_bytes(p.read_bytes())
  if v['label']!='prod':v['spec']=v['spec'].replace(v['spec'].split(':')[1],'/workspace/'+str(dst.relative_to(W)))
  else:v['spec']='prod=plain:prod:0:0'
  v['sha256']=sha(dst);out['variants'].append(v);out['path_rows'].append(dict(label=q['label'],description=q['description'],produced_by=q['produced_by'],kernel_path=str(dst.relative_to(W))))
  origins.append(dict(shape=shape,label=q['label'],origin_commit=result['kernel_commit'],origin_path=q['kernel_path'],origin_sha256=sha(p),frozen_path='inputs/'+dst.name))
 return out

def path(r,label):return W/next(q['kernel_path'] for q in r['path_rows'] if q['label']==label)
def insert(r,after,label,p,description,template=None):
 template=template or after;v=dict(next(v for v in r['variants'] if v['label']==template));v['label']=label;parts=v['spec'].split(':');parts[0]=label+'='+parts[0].split('=')[1];parts[1]='/workspace/'+str(p.relative_to(W));v['spec']=':'.join(parts);v.update(kind='hand-patched assembly',sha256=sha(p));v.pop('hazard_fix',None);v.pop('hazard_scan',None)
 i=next(i for i,v in enumerate(r['variants']) if v['label']==after)+1;r['variants'].insert(i,v);r['path_rows'].insert(i,dict(label=label,description=description,produced_by='hand-patched assembly',kernel_path=str(p.relative_to(W))))
def describe(r,l,d):next(q for q in r['path_rows'] if q['label']==l)['description']=d

r=load('rb1b','manifest.json','32_6144_25600')
raw=W/'inputs/25600-original-preshuffle.s';raw.write_bytes((R/'rb1b/intermediate-plsin0/kernels/25600-n25600_pre.s').read_bytes())
# Reuse exactly the current branch SRDs, entry/exit bridge and descriptor allocations; replace only DTV scheduling.
original=path(r,'n25600_dtv3').read_text();pat=r'/\* ===== s25600 DTV fast path:.*?/\* ===== end DTV fast path ===== \*/';assert len(re.findall(pat,original,re.S))==1
for label,opts in [('dtv_only',[]),('dtv_ring4',['nbl4'])]:
 dst=W/'kernels'/f'{r["shape"]}-{label}.s';tmp=W/'results'/f'{label}-raw.s';sp.run(['python3',str(W/'drivers/dtv.py'),str(raw),str(tmp),'2','24',*opts],check=True)
 block=re.search(pat,tmp.read_text(),re.S)[0];dst.write_text(re.sub(pat,lambda m:block,original,flags=re.S))
 insert(r,'n25600_pre' if label=='dtv_only' else 'dtv_only',label,dst,'preshuffle-to-registers: weights in three register buffers, retaining two-tile lookahead and three LDS stages' if label=='dtv_only' else 'lds-ring: four activation/scale stages, retaining two-tile weight lookahead',template='n25600_dtv3')
describe(r,'n25600_dtv3','prefetch-lookahead: weights three K tiles ahead in four register buffers; four LDS stages retained')
import sys
sys.path.insert(0,str(W/'drivers'))
from unroll256 import emit
dst=W/'kernels'/f'{r["shape"]}-lds_k_loop_unroll4.s';emit(path(r,'n25600_pre'),dst)
insert(r,'n25600_pre','lds_k_loop_unroll4',dst,'k-loop-unroll4: all twenty-four K tiles with exact waits and constant stage addresses; original preshuffled LDS weights, two-tile lookahead and three-stage ring retained')
chains=[r]

r=load('chainfix','optional.json','128_5120_1152')
# Full-form unrolling of the current original loop: exact waits and constant stage offsets, with original scale distribution and epilogue.
s=path(r,'initm128_xcd').read_text();start=s.index('s_mov_b32 s61, 0\ns_cmp_eq_u32 s[sgprLoopCounterL], 1',s.index('/* ===== t128 ring hack:'));end=s.index('/* ===== earlyk: split-K exchange',start)
main=s[s.index('label_R_Main:',start)+len('label_R_Main:\n'):s.index('label_R_D2:',start)];main=main[:main.index('s_sub_u32 s59, s59, 1')]
d2=s[s.index('label_R_D2:',start)+len('label_R_D2:\n'):s.index('label_R_D1:',start)]
d1=s[s.index('label_R_D1:',start)+len('label_R_D1:\n'):end]
body=[]
for t,z in enumerate([main,main,main,d2,d1]):
 z=re.sub(r'^s_add_u32 s6[01], s6[01], 33792[^\n]*\ns_cmp_eq_u32 s6[01], 101376\ns_cselect_b32 s6[01], 0, s6[01]\n','',z,flags=re.M)
 z=re.sub(r'\bs61\b',str(t%3*33792),z);z=re.sub(r'\bs60\b',str((t+2)%3*33792),z)
 z=re.sub(r's_add_u32 (s\d+|m0), (\d+), (\d+)',lambda m:f's_mov_b32 {m[1]}, {int(m[2])+int(m[3])}',z)
 # An immediate cannot be the second source of s_add_u32 together with another literal; these stage bases use scalar aliases.
 body.append(f'/* unbundle2: fixed K tile {t}, exact original refill/scale/MFMA order */\n'+z)
fast='s_cmp_eq_u32 s[sgprLoopCounterL], 5\ns_cbranch_scc0 label_UNB_Rolled\n'+''.join(body)+'s_branch label_UNB_KDone\nlabel_UNB_Rolled:\n'
s=s[:start]+fast+s[start:end]+'label_UNB_KDone:\n'+s[end:]
dst=W/'kernels'/f'{r["shape"]}-k_loop_unroll4.s';dst.write_text(s);insert(r,'initm128_xcd','k_loop_unroll4',dst,'k-loop-unroll4: all five split K tiles in straight-line code with constant stage addresses and exact waits; original wave-0 scale copies and epilogue retained')
# Isolate the same full direct fast path with original wave-0 scale delivery. The next row restores the exact recorded scale-distributed source.
s=path(r,'m128b_sp').read_text();a=s.index('/* ===== m128b specialized fast path');b=s.index('/* ===== end m128b fast path ===== */',a);block=s[a:b]
# MXSB descriptor in retired no-scale-alpha/bias registers after guards have passed.
anchor='/* S0 (scales, 16 lanes per wave)'
setup='''// unbundle2: original wave-0 scale layout, separate MXSB descriptor
s_mul_i32 s21, s20, 10240
s_mul_i32 s22, s18, 1280
s_add_u32 s21, s21, s22
s_add_u32 s68, s26, s21
s_addc_u32 s69, s27, 0
s_mov_b32 s90, 5376 // unbundle2: both weight-scale rows covered
s_mov_b32 s70, 5376
s_mov_b32 s71, 0x20000
v_and_b32 v11, 15, v0
v_lshlrev_b32 v11, 4, v11
v_and_b32 v120, 16, v0
v_lshrrev_b32 v120, 4, v120
v_mul_u32_u24 v120, 5120, v120
v_add_u32 v11, v11, v120
'''
# Place before post-fill, after all descriptors/epilogue constants; v120 is dead until reduction.
idx=block.index('/* B0 (activations)');block=block[:idx]+setup+block[idx:]
scale_pat=r'/\* S(\d) \(scales, 16 lanes per wave\) -> stage (\d) \*/\ns_mov_b64 exec, 0xffff\ns_add_u32 m0, s96, (\d+)\n(?:s_nop[^\n]*\n)*buffer_load_dwordx4 v11, s\[88:91\], 0 offen offset:0 lds\ns_mov_b64 exec, -1\ns_add_u32 s88, s88, 256\ns_addc_u32 s89, s89, 0\n'
def scale(m):
 t,st,off=map(int,m.groups());return f'''/* UNB S{t}: original two operand rows, wave 0 lanes 0-31 */
s_cmp_eq_u32 s99, 0
s_cselect_b32 s21, 0xffffffff, 0
s_mov_b32 exec_lo, s21
s_mov_b32 exec_hi, 0
s_mov_b32 m0, {st*33792+32768}
buffer_load_dwordx4 v11, s[88:91], 0 offen offset:0 lds
s_mov_b32 m0, {st*33792+33280}
buffer_load_dwordx4 v11, s[68:71], 0 offen offset:0 lds
s_mov_b64 exec, -1
s_add_u32 s88, s88, 256
s_addc_u32 s89, s89, 0
s_add_u32 s68, s68, 256
s_addc_u32 s69, s69, 0
'''
block,n=re.subn(scale_pat,scale,block);assert n==5,n
# Each tile has ten pending loads on wave0 and eight on the other waves (distributed original has nine).
wait_pat=r's_waitcnt vmcnt\((\d+)\) // K tile (\d) landed \(own loads\)'
def wait(m):
 n,t=map(int,m.groups());assert n%9==0;younger=n//9
 return f'''s_cmp_eq_u32 s99, 0
s_cbranch_scc0 label_UNB_WaitOther{t}
s_waitcnt vmcnt({younger*10})
s_branch label_UNB_WaitDone{t}
label_UNB_WaitOther{t}:
s_waitcnt vmcnt({younger*8})
label_UNB_WaitDone{t}:'''
block,n=re.subn(wait_pat,wait,block);assert n==5,n
# Wave0 SRD s88 already holds row 0 weight scales. Remove wave-specific row from setup so all active scale loads use that base.
block=block.replace('s_add_u32 s21, s21, s22 // row w&1','// unbundle2: scales broadcast from row 0/1 by wave 0')
dst=W/'kernels'/f'{r["shape"]}-direct_epilogue_wave0.s';dst.write_text(s[:a]+block+s[b:]);insert(r,'k_loop_unroll4','direct_epilogue_wave0',dst,'direct-epilogue-entry: full guarded launch entry and direct partial/reduction epilogue; retains unrolled K tiles and original wave-0 scale copies',template='m128b_sp')
describe(r,'m128b_sp','scale-distribution: per-tile scales split across four waves, sixteen lanes per wave; exact original direct fast-path source')
# Entry-fill at unchanged three-stage/two-tile depths; ring then lookahead are distinct children.
kp=path(r,'m128b_kp').read_text();a=kp.index('/* ===== m128b specialized fast path');b=kp.index('/* ===== end m128b fast path ===== */',a)+len('/* ===== end m128b fast path ===== */');base=W/'inputs/128-base-no-fast.s';base.write_text(kp[:a]+kp[b:])
for label,ring in [('entry_fill_only',3),('entry_ring4',4)]:
 tmp=W/'results'/f'{label}-raw.s';sp.run(['python3',str(W/'drivers/spec128.py'),str(base),str(tmp),'--plain','--ring',str(ring),'--ahead','2','--seq','A0,A1|B0,S0,B1,S1,B2,S2,A2'],check=True)
 # Preserve the exact branch resource extent and fallback source. Generated fast path has the original ABI, as in the recorded m128b child.
 ns=tmp.read_text();ns=re.sub(r'(\.amdhsa_accum_offset )\d+',r'\g<1>240',ns);ns=re.sub(r'(\.amdhsa_next_free_vgpr )\d+',r'\g<1>256',ns)
 dst=W/'kernels'/f'{r["shape"]}-{label}.s';dst.write_text(ns)
 insert(r,'m128b_kp' if label=='entry_fill_only' else 'entry_fill_only',label,dst,'entry-fill: issue all three stages at entry, activations/scales before the third weight tile; two-tile lookahead retained' if label=='entry_fill_only' else 'lds-ring: four stages; three-stage entry fill and two-tile lookahead retained',template='m128b_kp')
describe(r,'m128b_la','prefetch-lookahead: three K tiles ahead, four stages filled at entry; exact original entry-fill child')
chains.append(r)
for r in chains:
 prev=None
 for v,q in zip(r['variants'],r['path_rows']):
  p=W/q['kernel_path'];v['sha256']=sha(p)
  if prev:p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(prev.read_text().splitlines(True),p.read_text().splitlines(True),fromfile=str(prev.relative_to(W)),tofile=str(p.relative_to(W)))))
  prev=p
for name,data in [('manifest.json',chains),('origins.json',origins),('final-hashes.json',[dict(shape=r['shape'],label=r['final'],sha256=sha(path(r,r['final']))) for r in chains])]: (W/'specs'/name).write_text(json.dumps(data,indent=2)+'\n')
print('PREPARED',[(r['shape'],len(r['variants'])) for r in chains])
