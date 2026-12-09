# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Preserve terminal MFMA/store fusion through all MT128x96 replacement loops."""
from pathlib import Path
import json,re,hashlib,difflib,copy
W=Path(__file__).resolve().parents[1]
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
BASE=(W/'inputs/original-kernels/2048_5120_1152-n2048b-original-chain_base.s').read_text()
# Retain the generated terminal accumulator order and interleave schedule.
def fused(s,q):
 a=s.index(f'/* NLL_C{q}_FUSED start */');b=s.index(f'label_NLL_C{q}_PlainNLL:',a)
 return s[a:b]
T=fused(BASE,0)
GM=list(re.finditer(r'^v_mfma[^\n]+',T,re.M))
assert len(GM)==24
POST=T[T.index('/* NLL_C0_FUSED end */'):]
# Every final tile's math has one unique (accumulator, K-half) key.
def key(l):
 m=re.search(r'(?:acc|a)\[(\d+):',l);h=re.search(r'op_sel_hi:\[(\d+),',l)
 assert m and h,l
 return int(m[1]),int(h[1])
GORDER=[key(m[0]) for m in GM]
assert len(set(GORDER))==24
ALIASES='\n'.join(l for l in BASE[:BASE.index('/* NLL_C0_FUSED start */')].splitlines() if l.startswith('.set '))+'\n'
# Prepare guarded raw-ABI epilogue state only after the last tile's loads.
# Generic prologues have already shifted s0 by 16; specialized entries have not.
def restore(raw):
 off=16 if raw else 0
 return f'''/* PLSKEEP restore raw launch state; operands already in registers */
s_load_dwordx16 s[16:31], s[0:1], {off}
s_load_dwordx16 s[32:47], s[0:1], {off+64}
s_load_dwordx8 s[48:55], s[0:1], {off+128}
s_load_dwordx8 s[80:87], s[0:1], {off+160}
s_load_dword s88, s[0:1], {off+208}
s_waitcnt lgkmcnt(0)
s_mov_b32 s4, 0
s_mov_b32 s5, 0
s_mov_b32 s68, 20
s_mov_b32 s69, 0
s_mov_b32 s70, 20
s_mov_b32 s71, 20
s_mov_b32 s11, 9
s_mov_b32 s12, 22
v_mov_b32 v6, 1
v_mov_b32 v1, 20
s_xor_b32 s98, s44, 0x3f800000
s_or_b32 s98, s98, s45
s_or_b32 s98, s98, s80
s_or_b32 s98, s98, s81
s_or_b32 s98, s98, s82
s_or_b32 s98, s98, s83
s_or_b32 s98, s98, s84
s_or_b32 s98, s98, s85
s_or_b32 s98, s98, s86
s_or_b32 s98, s98, s87
s_or_b32 s98, s98, s88
s_cmp_eq_u32 s16, 1152
s_cselect_b32 s98, s98, 1
s_cmp_eq_u32 s17, 2048
s_cselect_b32 s98, s98, 1
s_cmp_eq_u32 s18, 1
s_cselect_b32 s98, s98, 1
s_cmp_eq_u32 s19, 5120
s_cselect_b32 s98, s98, 1
s_cmp_lt_u32 s2, 9
s_cselect_b32 s98, s98, 1
s_cmp_lt_u32 s3, 21
s_cselect_b32 s98, s98, 1
s_cmp_eq_u32 s98, 0
s_cselect_b32 s10, 1, 0
'''+('s_add_u32 s0, s0, 16\ns_addc_u32 s1, s1, 0\n' if raw else '')

def direct_body(s):
 a=s.index('/* n2048b: direct lean store');b=s.index('s_endpgm',a)+len('s_endpgm')
 return s[a:b]+'\n'

def optimized_store(s,math,stage=False,x4=False,suffix='',readbase=160,packbase=208,addrbase=232):
 """Use the generated remaining-MFMA/read order, applying named store edits."""
 body=direct_body(s) if stage else ''
 if stage:
  a=body.index('s_mul_i32 s8, s[sgprWorkGroup1], 96');b=body.index('v_cvt_pk_bf16_f32 v168')
  setup=body[a:b]
  end=body[body.index('s_waitcnt lgkmcnt(0)\ns_barrier',b):]
 else:
  # This is the existing lean store address map; X4 has the generated swap.
  setup='''v_and_b32 v192, 63, v[vgprSerial]
v_lshrrev_b32 v193, 4, v192
v_lshlrev_b32 v193, 2, v193
'''
  if x4:setup+='''v_lshrrev_b32 v193, 4, v192
v_and_b32 v196, 1, v193
v_lshrrev_b32 v193, 1, v193
v_lshlrev_b32 v193, 3, v193
v_lshl_add_u32 v193, v196, 4, v193
'''
  setup+='''s_mul_i32 s8, s[sgprWorkGroup0], 128
v_add_u32 v193, s8, v193
v_and_b32 v194, 15, v192
v_lshrrev_b32 v195, 6, v[vgprSerial]
v_lshlrev_b32 v195, 5, v195
v_add_u32 v193, v193, v195
v_mul_lo_u32 v195, v194, s[sgprStridesD]
v_add_u32 v195, v195, v193
v_lshlrev_b32 v195, 1, v195
s_lshl_b32 s9, s[sgprStridesD], 5
s_mov_b64 s[72:73], s[48:49]
s_mul_i32 s74, s16, s17
s_lshl_b32 s74, s74, 1
s_mov_b32 s75, Srd127_96
s_mul_i32 s8, s3, 96
s_mul_i32 s8, s8, s52
s_lshl_b32 s8, s8, 1
s_add_u32 s72, s72, s8
s_addc_u32 s73, s73, 0
'''
  end='s_endpgm\n'
 def remapaddr(t):return re.sub(r'\bv(19[2-7])\b',lambda m:'v'+str(int(m[1])+addrbase-192),t)
 setup=remapaddr(setup);end=remapaddr(end)
 out=['/* PLSKEEP fused terminal tile; generated MFMA/read interleave */','s_mov_b32 m0, 0x30000',setup]
 # Last-K operands of the hand loops can overlap v120:167 only for reads of
 # acc40:47, which occur after their last weight-dependent MFMA. Stage address
 # temporaries v192:197 never overlap the last W buffer v160:191.
 for k in GORDER[:16]:out.append(math[k])
 seen=[]
 for line in POST.splitlines():
  if line.startswith('v_mfma'):out.append(math[key(line)])
  m=re.match(r'v_accvgpr_read_b32 .*?, acc(\d+)',line)
  if m:
   k=int(m[1]);out.append(f'v_accvgpr_read_b32 v{readbase+k}, acc{k}');seen.append(k)
  if line.startswith('buffer_store_dwordx4'):
   assert len(seen)%8==0
   j=seen[-1]//8
   for i in range(2):
    b=readbase+8*j+4*i;p=packbase+4*j+2*i
    out.extend(f'v_add_f32 v{b+r}, 0, v{b+r}' for r in range(4))
    out += [f'v_cvt_pk_bf16_f32 v{p}, v{b}, v{b+1}',f'v_cvt_pk_bf16_f32 v{p+1}, v{b+2}, v{b+3}']
    if stage:out.append(f'ds_write_b64 v{addrbase+2}, v[{p}:{p+1}] offset:{4352*j+32*i}')
   if not stage:
    if j:out.append(f's_mul_i32 s8, s9, {j}')
    if x4:
     p=packbase+4*j
     out += [f'v_permlane16_swap_b32 v{p}, v{p+2}',f'v_permlane16_swap_b32 v{p+1}, v{p+3}','s_nop 1',f'buffer_store_dwordx4 v[{p}:{p+3}], v{addrbase+3}, s[72:75], {"s8" if j else "0"} offen offset:0']
    else:
     for i in range(2):
      p=packbase+4*j+2*i;out.append(f'buffer_store_dwordx2 v[{p}:{p+1}], v{addrbase+3}, s[72:75], {"s8" if j else "0"} offen offset:{32*i}')
 assert seen==list(range(48))
 out.append(end)
 text='\n'.join(out)+'\n'
 return text

# Branch generator does not schedule any store until its first 16 terminal
# MFMAs have completed. Map every MFMA from the source row, preserving each
# accumulator's two K-half updates and the generator's remaining-eight order.
def from_generated(s,stage,x4):
 for q in [0,1]:
  a=s.index(f'/* NLL_C{q}_FUSED start */');e=s.index(f'/* NLL_C{q}_FUSED end */',a)
  z=s.index(f'label_NLL_C{q}_PlainNLL:',e)
  old=fused(s,q);mm={}
  for m in re.finditer(r'^v_mfma[^\n]+',old,re.M):mm.setdefault(key(m[0]),m[0])
  # Lean ancestors duplicate eight deferred MFMAs in their dead generator body.
  assert set(mm)==set(GORDER)
  prefix=s[a:e];live=list(re.finditer(r'^v_mfma[^\n]+',prefix,re.M));assert len(live)==16
  # Keep original LR/scale preamble and first 16 math instructions; optimized
  # store helper starts from all 24, so discard its first-16 instructions.
  new=optimized_store(s,mm,stage=stage,x4=x4,readbase=161,packbase=208,addrbase=8)
  for k in GORDER[:16]:new=new.replace(mm[k]+'\n','',1)
  # Full NLL predicate remains generated; add stricter no-activation/null SAB
  # for this optimized arm. On failure complete deferred math and use generic.
  gate=restore(False)+'s_cmp_eq_u32 s10, 1\ns_cbranch_scc1 label_PLSKEEP_Fused_'+str(q)+'\n'+ '\n'.join(mm[k] for k in GORDER[16:])+'\ns_branch label_Summation_End_26\nlabel_PLSKEEP_Fused_'+str(q)+':\n'
  s=s[:e]+f'/* NLL_C{q}_FUSED end */\n'+gate+new+s[z:]
 return s

def from_loop(s):
 a=s.index('/* PRELOOP start */');b=s.index('label_SkipToEnd:',a)
 ms=list(re.finditer(r'^v_mfma[^\n]+',s[a:b],re.M));last=ms[-24:];assert len(last)==24
 math={};counts={}
 for m in last:
  acc=key(m[0])[0];h=counts.get(acc,0);math[acc,h]=m[0];counts[acc]=h+1
 assert set(math)==set(GORDER),(list(math),GORDER)
 p=a+last[0].start();end=a+last[-1].end()
 # End-of-loop body is a standalone terminal tile; no younger reads or loads
 # remain. Restore and check before any source epilogue scratch can clobber W.
 raw='specialized prologue' in s[:a]
 terminal=s[p:end]
 scale_fix=''.join(m[0] for m in re.finditer(r's_waitcnt lgkmcnt\(0\)\nv_lshrrev_b32 v(?:220|221), v219, v(?:220|221)\nv_and_b32 v(?:220|221), 255, v(?:220|221)\ns_nop 2\n',terminal))
 if scale_fix:terminal=terminal.replace(scale_fix,'')
 new=scale_fix+restore(raw)+'''s_cmp_eq_u32 s10, 1
s_cbranch_scc1 label_PLSKEEP_Fused_Loop
'''+terminal+'''\ns_branch label_Summation_End_26
label_PLSKEEP_Fused_Loop:
'''+optimized_store(s,math,stage=True,readbase=52,packbase=28,addrbase=192)
 # Keep assembler alias state for the original generic fallback text.
 old_aliases='\n'.join(l for l in s[p:b].splitlines() if l.startswith('.set '))+'\n'
 return s[:p]+new+old_aliases+'label_SkipPreloopGR:\ns_branch label_Summation_End_26\n'+s[b:]

if __name__=='__main__':
 r=copy.deepcopy(json.loads((W/'specs/parent-manifest.json').read_text())[1]);r['variants']=[v for v in r['variants'] if v['label'] in {q['label'] for q in r['path_rows']}];lineage=[]
 for v in r['variants']:
  if v['label']=='prod':continue
  q=next(q for q in r['path_rows'] if q['label']==v['label']);p=W/q['kernel_path'];src=(W/'inputs/original-kernels'/p.name).read_text();dst=src
  n=v['label']
  if n in ['lean_epilogue','n2048b-original-chain_Px4','n2048b-final1_d','n2048b-final1_ds']:
   dst=from_generated(src,n=='n2048b-final1_ds',n!='lean_epilogue')
  elif 'NLL_C0_FUSED start' not in src:dst=ALIASES+src if False else from_loop(src)
  if n in ['n2048b-final1_d','n2048b-final1_ds']:
   # A partial tile cannot take the unguarded direct store. Generated epilogue
   # computes clipped element masks and retains alpha/beta/bias/SAV semantics.
   dst=dst.replace('label_SkipToEnd:\n','label_SkipToEnd:\ns_mov_b32 s10, 0\ns_branch label_Summation_End_26\n',1)
  if dst!=src:
   dst=re.sub(r'\.amdhsa_next_free_sgpr \d+', '.amdhsa_next_free_sgpr 102',dst)
   dst=re.sub(r'\.sgpr_count: +\d+', '.sgpr_count:                 102',dst)
  p.write_text(dst);v['sha256']=sha(dst)
  diff=p.with_suffix('.diff');diff.write_text(''.join(difflib.unified_diff(src.splitlines(True),dst.splitlines(True),fromfile='frozen/'+p.name,tofile=p.name)))
  lineage.append(dict(shape=r['shape'],label=n,parent_sha256=sha(src),output_sha256=sha(dst),path=q['kernel_path'],diff=str(diff.relative_to(W)),changed=dst!=src))
 (W/'specs/n2048-manifest.json').write_text(json.dumps([r],indent=2)+'\n');(W/'specs/new-lineage.json').write_text(json.dumps(lineage,indent=2)+'\n')
 print('PRESERVED',len(lineage))
