# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Preserve this shape's own generated last-tile fused store in every replacement path."""
from pathlib import Path
import re,json,hashlib,difflib
W=Path(__file__).resolve().parents[1]; OLD=W.parent/'unbundle2'
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
r=json.loads((OLD/'specs/manifest.json').read_text())[0]
sh=r['shape'];r['id']='plsinkeep2-'+sh
r['variants']=[v for v in r['variants'] if v['label'] in {q['label'] for q in r['path_rows']}]
origins=[]; audits=[]
# The generated base is DP MT128x32, grid200, exactly24 whole K tiles.
gen=(OLD/'kernels'/f'{sh}-n25600_tuned.s').read_text()
a=gen.index('/* NLL_C1_FUSED start */');b=gen.index('label_NLL_C1_PlainNLL:',a)
fused=gen[a:b]
# Keep the generated scalar setup at the same positions relative to all eight MFMAs;
# replacement loops prepare all operands themselves, so remove only original LR and swaps.
fused=re.sub(r'^ds_read[^\n]*\n|^v_xor_b32[^\n]*\n','',fused,flags=re.M)
# NGLL never ran in replacement paths: always perform the generated coordinate refill.
x=fused.index('/* PLSIN numIter<PGR:');y=fused.index('/* computeStoreVgprs */',x)
fused=fused[:x]+fused[y:]
fused=fused.replace('label_PLSIN_coordsValid:\n','')
# Namespace locally defined labels. Activation routines are already defined by the kernel.
labels=re.findall(r'^(label_\w+):',fused,re.M)
for l in sorted(set(labels),key=len,reverse=True):fused=re.sub(r'\b'+l+r'\b',l+'_KEEP',fused)
fused=re.sub(r'// PostLoopStoreInNll: FUSED done.*', '// PLSKEEP: generated fused store completed',fused)
# Finish at the kernel's normal end without any generic epilogue.
fused=fused[:fused.index('// PLSKEEP: generated fused store completed')]+'s_endpgm\n'
# Global .set symbols are reset by generated code: restore the original definitions after insertion.
restore='''\n.set sgprSrdD, UNDEF
.set vgprValuC, UNDEF
.set sgprSrdBias, UNDEF
.set sgprActivationType, UNDEF
.set sgpractivationBeta, UNDEF
.set sgpractivationAlpha, UNDEF
.set sgprBiasStride, UNDEF
.set sgprBiasType, UNDEF
.set sgprAddressBias, UNDEF
.set sgprAddressScaleAlphaVec, UNDEF
.set sgprAddressScaleB, UNDEF
.set sgprAddressScaleA, UNDEF
'''
# Guard checks original kernargs, so it survives overwritten StreamK cache SGPRs.
def guard(tag):
 s='/* PLSKEEP: whole-tile, whole-K owner, regular args, fused-store eligibility */\n'
 for reg,val in [('sgprArgType',0),('sgprSizeI',25600),('sgprSizeJ',32),('sgprSizesFree+2',1),('sgprSizesSum',6144),('sgprAlpha','0x3f800000'),('sgprBeta',0)]:
  s+=f's_cmp_eq_u32 s[{reg}], {val}\ns_cbranch_scc0 label_KEEP_Generic_{tag}\n'
 # first scalar group: pointer guards and activation only (bias type/stride may be nonzero).
 s+='''s_load_dwordx8 s[88:95], s[sgprKernArgAddress:sgprKernArgAddress+1], 160
s_load_dword s96, s[sgprKernArgAddress:sgprKernArgAddress+1], 208
s_waitcnt lgkmcnt(0)
s_or_b32 s88, s88, s89
s_or_b32 s88, s88, s90
s_or_b32 s88, s88, s91
s_or_b32 s88, s88, s92
s_or_b32 s88, s88, s93
s_or_b32 s88, s88, s94
s_or_b32 s88, s88, s95
s_or_b32 s88, s88, s96
s_cmp_eq_u32 s88, 0
'''+f's_cbranch_scc0 label_KEEP_Generic_{tag}\n'
 s+='''s_load_dwordx8 s[88:95], s[sgprKernArgAddress:sgprKernArgAddress+1], 88
s_sub_u32 s98, s[sgprKernArgAddress], 16
s_subb_u32 s99, s[sgprKernArgAddress+1], 0
s_load_dword s96, s[98:99], 12
s_waitcnt lgkmcnt(0)
'''
 for reg,val in [(88,24),(91,24),(92,200),(93,200),(96,200)]:
  s+=f's_cmp_eq_u32 s{reg}, {val}\ns_cbranch_scc0 label_KEEP_Generic_{tag}\n'
 s+='s_mov_b32 s[sgprPostLoopFusedStore], 1\n'
 return s

def tile_replace(block,tag,lean=False):
 """Replace terminal eight-MFMA block, keeping an exact duplicate for generic eligibility."""
 matches=list(re.finditer(r'^v_mfma_scale[^\n]*',block,re.M));assert len(matches)>=8
 last=matches[-8:];a=last[0].start();end=last[-1].end()+1
 mf=[m[0] for m in last]
 # In each last-tile body all DS operands are issued before the first MFMA.
 body=fused.replace("_KEEP", "_KEEP_"+tag);it=iter(mf)
 body=re.sub(r'^v_mfma_scale[^\n]*',lambda m:next(it),body,flags=re.M)
 if lean:
  # Keep only generated interleaved scalar setup through the last MFMA; original
  # lean store is now a true additional epilogue change on a preserved fused store.
  stop=body.index('/* NLL_C1_FUSED end */')
  body=body[:stop]
  la=block.index('/* D SRD:',end)
  lb=block.index('s_endpgm',la)+len('s_endpgm\n')
  ep=block[la:lb]
  # alpha==1 has been proved by full guard; no recovery credit for an alpha multiply.
  ep=re.sub(r'^v_pk_mul_f32[^\n]*\n','',ep,flags=re.M)
  body+=ep
 else:
  # The replacement launch guard proves bias=null and activation=none. Retain
  # the generated BF16 conversion, permlane16 swaps, 2xdwordx4 stores, row
  # stride/address arithmetic and synchronization. No alpha multiplication.
  # Nullable bias LDS staging/activation-call temporaries are not part of the
  # replacement ABI; lower their known-zero/identity behavior directly.
  x=body.index('label_Load_Biasf32_0_KEEP_'+tag+':');y=body.index('/* hoisted 16bit dwordx4 store lane math',x)
  body=body[:x]+body[y:]
  x=body.index('s_cmpk_eq_u32 s[sgprActivationType], 3',x);y=body.index('label_GW_B0_GSU1_KEEP_'+tag+':',x)
  body=body[:x]+body[y:]
  x=body.index('label_GW_B0_GSU1_KEEP_'+tag+':')
  z=body[x:];z=re.sub(r'^ds_read_b128 v\[(132:135|140:143)\][^\n]*\n|^v_pk_add_f32[^\n]*\n|^s_swappc_b64[^\n]*\n|^v_mov_b64[^\n]*\n','',z,flags=re.M)
  body=body[:x]+z
 generic=block[a:end]
 # All potentially overwritten last-tile scalar scratch is dead on generic path.
 generic='s_waitcnt lgkmcnt(0)\n'+generic+'s_mov_b32 s[sgprPostLoopFusedStore], 0\ns_branch label_SkipToEnd\n'
 prefix=block[:a]+'s_waitcnt lgkmcnt(0)\n'+guard(tag)
 suffix=block[end:]
 # Skip old terminal lean/generic-store branch, while retaining fallback label.
 if 'label_DTV_Fallback:' in suffix:suffix=suffix[suffix.index('label_DTV_Fallback:'):]
 else:
  suffix=re.sub(r'^s_branch label_SkipToEnd[^\n]*\n','',suffix,flags=re.M)
 return prefix+body+restore+f'label_KEEP_Generic_{tag}:\n'+generic+suffix

for v,q in zip(r['variants'],r['path_rows']):
 name=Path(q['kernel_path']).name;src=(OLD/q['kernel_path']).read_text();(W/'inputs'/name).write_text(src)
 origins.append(dict(label=v['label'],source='unbundle2/'+q['kernel_path'],sha256=sha(src)))
 if v['label'] not in ['prod','n25600_tuned']:
  # Specialized prologues remain fixed launches, but the terminal guard now handles
  # arbitrary epilogue arguments. Generic post-loop is reached with original accumulators.
  rings=list(re.finditer(r'label_R_D1:\n',src));assert len(rings)==1
  a=rings[0].start();b=src.index('/* ===== end s25600 ring ===== */',a)
  src=src[:a]+tile_replace(src[a:b],'Ring')+src[b:]
  if '/* unbundle2: constant preshuffled LDS K tile 23 */' in src:
   a=src.index('/* unbundle2: constant preshuffled LDS K tile 23 */');b=src.index('label_UNB256_Rolled:',a)
   src=src[:a]+tile_replace(src[a:b],'Unroll')+src[b:]
  if '/* DTV iteration 23 */' in src:
   a=src.index('/* DTV iteration 23 */');b=src.index('/* ===== end DTV fast path ===== */',a)
   src=src[:a]+tile_replace(src[a:b],'DTV',lean='/* lean epilogue' in src[a:b])+src[b:]
  src=re.sub(r'(\.amdhsa_next_free_sgpr )\d+',r'\g<1>100',src)
  src=re.sub(r'(\.sgpr_count:\s*)\d+',r'\g<1>100',src)
 out=W/q['kernel_path'];out.write_text(src);v['sha256']=sha(src)
 v.pop('hazard_fix',None);v.pop('hazard_scan',None)
 q['description']=q['description'].replace('original guarded lean epilogue retained','guarded lean epilogue retained over preserved fused store')
 audits.append(dict(label=v['label'],input_sha256=sha((W/'inputs'/name).read_text()),output_sha256=sha(src),generated_fused_last_tile='NLL_C1',replacement_entries=re.findall(r'label_KEEP_Generic_(\w+):',src)))
 out.with_suffix('.diff').write_text(''.join(difflib.unified_diff((W/'inputs'/name).read_text().splitlines(True),src.splitlines(True),fromfile='inputs/'+name,tofile='kernels/'+name)))
(W/'specs/manifest.json').write_text(json.dumps([r],indent=2)+'\n')
(W/'specs/origins.json').write_text(json.dumps(origins,indent=2)+'\n')
(W/'results/preservation-static.json').write_text(json.dumps(audits,indent=2)+'\n')
print('PRESERVED',len(audits))
