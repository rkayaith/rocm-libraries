# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build an executable MT16 DP chain, keeping the exact padded generator base."""
from pathlib import Path
import json,hashlib,difflib,shutil,re
from trim import trim
from ring import ring
from dtv import dtv
from extras import eptrim,xcd,early,interleave
W=Path(__file__).resolve().parents[1];R=W.parent
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
for n in ['kernels','inputs','specs']:(W/n).mkdir(exist_ok=True)
chains=[];lineage=[]
for M in [1152,1792]:
 sh=f'32_5120_{M}';rows=[];variants=[];prev=None
 def add(label,s,desc,origin=None):
  global prev
  p=W/'kernels'/f'{sh}-{label}.s';p.write_text(s)
  diff=p.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(prev.read_text().splitlines(True),s.splitlines(True),fromfile=prev.name,tofile=p.name))) if prev else None
  lineage.append(dict(shape=sh,label=label,output=str(p.relative_to(W)),sha256=sha(p),parent=str(prev.relative_to(W)) if prev else origin,parent_sha256=sha(prev) if prev else sha(Path(origin)),diff=str(diff.relative_to(W)) if prev else None))
  rows.append(dict(label=label,description=desc,produced_by='generated (TensileLite)' if label=='base' else 'hand-patched assembly',kernel_path=str(p.relative_to(W))))
  variants.append(dict(label=label,spec=f'{label}=plain:/workspace/{p.relative_to(W)}:{M//8}:0x40010001:block=64,info0=1,nosk=1',sha256=sha(p)))
  prev=p
 raw=W/'inputs'/f'{sh}-base.s';s=raw.read_text();add('base',s,'Chain base: MT16x16 DU1024 PGR2 LSU1, one wave, DP without split K, exact smalltile hazard padding',str(raw))
 # Direct acc-to-BF16 store at the generated post-loop join. Keep generic fallback.
 ep='''// mt16chain: lean-epilogue, alpha=1 beta=0, full tiles, no bias/SAV/activation
s_cmp_eq_u32 s[sgprArgType], 0
s_cbranch_scc0 label_MT16_EpGeneric
s_cmp_eq_u32 s[sgprGSU], 1
s_cbranch_scc0 label_MT16_EpGeneric
s_cmp_eq_u32 s36, 0x3f800000
s_cbranch_scc0 label_MT16_EpGeneric
s_cmp_eq_u32 s37, 0
s_cbranch_scc0 label_MT16_EpGeneric
s_and_b32 s48, s16, 15
s_cmp_eq_u32 s48, 0
s_cbranch_scc0 label_MT16_EpGeneric
s_cmp_eq_u32 s17, 32
s_cbranch_scc0 label_MT16_EpGeneric
s_cmp_eq_u32 s18, 1
s_cbranch_scc0 label_MT16_EpGeneric
s_load_dwordx4 s[48:51], s[0:1], 136 // SAV + bias
s_load_dword s56, s[0:1], 168 // activation
v_and_b32 v4, 15, v0
s_lshl_b32 s57, s3, 4
v_add_u32 v4, s57, v4
v_mul_lo_u32 v4, s42, v4
v_lshrrev_b32 v5, 4, v0
v_lshlrev_b32 v5, 2, v5
s_lshl_b32 s57, s2, 4
v_add_u32 v5, s57, v5
v_add_lshl_u32 v4, v4, v5, 1
v_accvgpr_read_b32 v20, acc0
v_accvgpr_read_b32 v21, acc1
v_accvgpr_read_b32 v22, acc2
v_accvgpr_read_b32 v23, acc3
s_waitcnt lgkmcnt(0)
s_cmp_eq_u64 s[48:49], 0
s_cbranch_scc0 label_MT16_EpGeneric
s_cmp_eq_u64 s[50:51], 0
s_cbranch_scc0 label_MT16_EpGeneric
s_cmp_eq_u32 s56, 0
s_cbranch_scc0 label_MT16_EpGeneric
s_mov_b64 s[52:53], s[38:39]
s_mov_b32 s54, 0x7fffffff
s_mov_b32 s55, 0x20000
v_cvt_pk_bf16_f32 v12, v20, v21
v_cvt_pk_bf16_f32 v13, v22, v23
s_nop 0 // BF16 packing dependency
buffer_store_dwordx2 v[12:13], v4, s[52:55], 0 offen nt // MT16_STORE
s_endpgm
label_MT16_EpGeneric:
'''
 s=s.replace('label_Summation_End_0:\n','label_Summation_End_0:\n'+ep,1);add('lean_epilogue',s,'lean-epilogue: guarded direct accumulator conversion and one contiguous BF16 store per lane')
 # one N bit; two token tiles. No reciprocal division or multidimensional/batch remapping.
 pro=f'''// mt16chain: specialized-prologue, exact DP grid, two N tiles
s_cmp_eq_u32 s58, 0
s_cbranch_scc0 label_MT16_ProGeneric
s_cmp_eq_u32 s57, 1
s_cbranch_scc0 label_MT16_ProGeneric
s_cmp_eq_u32 s59, 1
s_cbranch_scc0 label_MT16_ProGeneric
s_cmp_eq_u32 s60, {M//8}
s_cbranch_scc0 label_MT16_ProGeneric
s_waitcnt lgkmcnt(0)
s_cmp_eq_u32 s16, {M}
s_cbranch_scc0 label_MT16_ProGeneric
s_cmp_eq_u32 s17, 32
s_cbranch_scc0 label_MT16_ProGeneric
s_cmp_eq_u32 s18, 1
s_cbranch_scc0 label_MT16_ProGeneric
s_cmp_eq_u32 s19, 5120
s_cbranch_scc0 label_MT16_ProGeneric
s_mov_b32 s3, 0
s_cmp_ge_u32 s13, {M//16}
s_cselect_b32 s3, 1, 0
s_mul_i32 s58, s3, {M//16}
s_sub_u32 s2, s13, s58
s_mov_b32 s4, 0
s_mov_b32 s14, {M//16}
s_mov_b32 s15, 2
s_branch label_MultiGemmEnd
label_MT16_ProGeneric:
'''
 s=s.replace('/* remap workgroup to XCCs */',pro+'/* remap workgroup to XCCs */',1);add('specialized_prologue',s,'specialized-prologue: guarded closed-form DP workgroup mapping for two token tiles, no batch or reciprocal division')
 # generic setup is single wave and no split, known K
 s=s.replace('label_AlphaNonZero:\n','label_AlphaNonZero:\ns_cmp_eq_u32 s19, 5120\ns_cbranch_scc0 label_MT16_TrimGeneric\ns_cmp_eq_u32 s46, 1\ns_cbranch_scc0 label_MT16_TrimGeneric\ns_cmp_eq_u32 s11, 0x40010001\ns_cbranch_scc0 label_MT16_TrimGeneric\ns_mov_b32 s30, 5120\ns_mov_b32 s34, 5120\ns_mov_b64 s[6:7], 0\ns_mov_b32 s8, 1\ns_mov_b32 s9, 1\ns_branch label_WGM\nlabel_MT16_TrimGeneric:\n',1)
 s=trim(s)
 add('prologue_trim',s,'prologue-trim: fixed K scale-group span and GSU1 setup; bypass generic scale arithmetic and workgroup mapping')
 s=ring(s)
 # A ring-only body is a prerequisite of DTV; build the complete child directly from prologue-trim.
 ring_source=s
 s=dtv(s)
 add('preshuffle_to_registers',s,'preshuffle-to-registers: AIHPBLAS-5998 weight layout and two register buffers; two-stage fixed-DU lookahead included, no prerequisite-only ring or layout row')
 variants[-1]['spec']=variants[-1]['spec'].replace('=plain:', '=p:')
 s=dtv(ring_source,True)
 add('scale_preload',s,'scale-preload: stage all five scale panels once in LDS before the K loop')
 variants[-1]['spec']=variants[-1]['spec'].replace('=plain:', '=p:')
 plain=s.replace('0 offen nt // MT16_STORE','0 offen // MT16_STORE');add('output_store_hint',plain,'output-store-hint: use ordinary cache policy for the final BF16 output store')
 variants[-1]['spec']=variants[-1]['spec'].replace('=plain:', '=p:')
 s=eptrim(plain)
 add('epilogue_trim',s,'epilogue-trim: load SAV/bias/activation arguments before the K loop to overlap their latency')
 variants[-1]['spec']=variants[-1]['spec'].replace('=plain:', '=p:')
 s=xcd(s,M)
 add('weight_sharing_xcd_map',s,'weight-sharing-xcd-map: map both token tiles of each weight tile to the same XCD')
 variants[-1]['spec']=variants[-1]['spec'].replace('=plain:', '=p:')
 s=interleave(s)
 add('mfma_lds_interleave',s,'mfma-lds-interleave: two activation register buffers, read the next 128-K chunk after each MFMA and refill LDS after the last reads complete')
 variants[-1]['spec']=variants[-1]['spec'].replace('=plain:', '=p:')
 s3=dtv(ring_source,True,wbuf=3).replace('0 offen nt // MT16_STORE','0 offen // MT16_STORE')
 s3=xcd(eptrim(s3),M)
 s3=interleave(s3,32)
 s3=re.sub(r'(\.amdhsa_accum_offset )\d+',r'\g<1>256',s3)
 s3=re.sub(r'(\.amdhsa_next_free_vgpr )\d+',r'\g<1>260',s3)
 s3=re.sub(r'(\.vgpr_count:\s*)\d+',r'\g<1>260',s3)
 s=s3
 add('entry_fill',s,'entry-fill: three weight register buffers, third weight tile issued in the initial fill while activations retain two LDS stages')
 variants[-1]['spec']=variants[-1]['spec'].replace('=plain:', '=p:')
 s3=dtv(ring_source,True,wbuf=3,bring=3,bpitch=16384,bbase=10240).replace('0 offen nt // MT16_STORE','0 offen // MT16_STORE')
 s3=xcd(eptrim(s3),M)
 s3=interleave(s3,32,bring=3)
 s3=re.sub(r'(\.amdhsa_accum_offset )\d+',r'\g<1>256',s3)
 s3=re.sub(r'(\.amdhsa_next_free_vgpr )\d+',r'\g<1>260',s3)
 s3=re.sub(r'(\.vgpr_count:\s*)\d+',r'\g<1>260',s3)
 s=s3
 add('lds_ring',s,'lds-ring: three compact 16KB activation stages beside the preloaded scales, third activation tile in the initial fill')
 variants[-1]['spec']=variants[-1]['spec'].replace('=plain:', '=p:')
 s=early(s,M)
 add('kernarg_preload_loads',s,'kernarg-preload-loads: issue first preshuffled weight tile from preloaded arguments before scalar argument loads')
 variants[-1]['spec']=variants[-1]['spec'].replace('=plain:', '=p:')
 comps=next(x for x in json.loads((W/'specs/frozen-inputs.json').read_text()) if x['M']==M)
 tuned=next(v for v in comps['variants'] if v['label']=='tuned');v=dict(tuned);src=W/v['spec'].split(':')[1].removeprefix('/workspace/');dst=W/'kernels'/f'{sh}-tuned.s';shutil.copyfile(src,dst);v.update(label='tuned',spec=v['spec'].replace(v['label']+'=','tuned=').replace(v['spec'].split(':')[1],'/workspace/'+str(dst.relative_to(W))),sha256=sha(dst))
 split=comps;fv=next(v for v in split['variants'] if v['label']==split['final']);src=W/fv['spec'].split(':')[1].removeprefix('/workspace/');dst=W/'kernels'/f'{sh}-split_final.s';shutil.copyfile(src,dst);sv=dict(label='split_final',spec=fv['spec'].replace(fv['label']+'=','split_final=').replace(fv['spec'].split(':')[1],'/workspace/'+str(dst.relative_to(W))),sha256=sha(dst))
 variants=[dict(label='prod',spec='prod=plain:prod:0:0'),v]+variants+[sv]
 chains.append(dict(shape=sh,id='mt16-'+sh,M=M,N=32,K=5120,slots=comps['slots'],variants=variants,path_rows=rows,final='kernarg_preload_loads',tuned_label='tuned'))
(W/'specs/manifest.json').write_text(json.dumps(chains,indent=2)+'\n');(W/'specs/lineage.json').write_text(json.dumps(lineage,indent=2)+'\n')
print('PREPARED',[(r['shape'],len(r['variants'])) for r in chains])
