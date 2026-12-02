# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Hand-edited gfx950 subtile layout prototypes; preserve captured launch ABI/LDS."""
import re,sys,json
from pathlib import Path
src,dst,features=sys.argv[1:]
s=Path(src).read_text(); du=int(re.search(r'_MT\d+x\d+x(\d+)',s)[1]); mt=int(re.search(r'_MT(\d+)x',s)[1]); assert mt==32
if 'c' in features:
 # Keep LDS reservations/stage sizes identical, but address the compact row directly.
 s=re.sub(r'(s_lshl_b32 s30, s30, )8',r'\g<1>3',s)
 s=s.replace('s_mov_b32 s34, s30 // MXSB group span','s_lshl_b32 s34, s30, 5 // expanded MXSB group span')
 s=re.sub(r'(s_lshl_b32 s\[sgprStridesMXSA\], s\[sgprStridesMXSA\], )8',r'\g<1>3',s)
 s=re.sub(r'(s_add_u32 s\[sgprSrdMXSA\+2\], s\d+, )256',r'\g<1>16',s)
 s=re.sub(r'(/\* global read addresses: addresses mxsa \*/.*?)(?=/\* global read addresses: addresses b \*/)',lambda m:re.sub(r'(s_mul_i32 s\d+, s\[sgprStreamKLocalStart\], )'+str(du),r'\g<1>'+str(du//32),m[0]),s,flags=re.S)
 s=re.sub(r'(s_add_u32 s\[sgprSrdMXSA\], s\[sgprSrdMXSA\], )'+str(du),r'\g<1>'+str(du//32),s)
 grscale=re.search(r'buffer_load_dwordx4 (v\d+), s\[sgprSrdMXSA',s)[1]
 s=re.sub(r'// Computing GR Offset for MXSA\n.*?(?=// Computing GR Offset for MXSB)', 'v_mov_b32 '+grscale+', 0 // compact: one weight row group\n',s,flags=re.S)
 s=re.sub(r'v_lshlrev_b32 (v\d+), 0x2, (v\d+)([^\n]*scale: laneId \* 4)\n(v_add_u32 (v\d+), \2, \5[^\n]*scaleA[^\n]*\n)',lambda m:'v_lshrrev_b32 v20, 0x4, '+m[2]+' // compact k_lo\nv_add_u32 '+m[5]+', v20, '+m[5]+' // compact A LR\nv_lshlrev_b32 '+m[1]+', 0x2, '+m[2]+m[3]+'\n',s)
 # New scale VGPRs fit below the unchanged accumulator allocation. Original stage
 # scale registers become pairs; no data/LDS stage or reduction registers change.
 acc=int(re.search(r'\.amdhsa_accum_offset (\d+)',s)[1]); mapping={}
 for reg in re.findall(r'ds_read_b32 (v\d+), v\d+ offset:\d+\s*// (?:scaleMXSA|MXSA)',s):
  if reg not in mapping: mapping[reg]=acc-16+2*len(mapping)
 def lr(m):
  reg,addr,off=m.groups(); n=mapping[reg]; off=int(off)//32
  return f'ds_read_u8 v{n}, {addr} offset:{off} // compact K0\nds_read_u8 v{n+1}, {addr} offset:{off+4} // compact K1'
 s=re.sub(r'ds_read_b32 (v\d+), (v\d+) offset:(\d+)\s*// (?:scaleMXSA|MXSA)[^\n]*',lr,s)
 def mfma(m):
  prefix,ra,rb,a,b,hiA,hiB,tail=m.groups(); n=mapping[ra]+int(hiA)
  return f'{prefix}v{n}, {rb} op_sel:[0,{b}] op_sel_hi:[0,{hiB}]{tail}'
 s=re.sub(r'(v_mfma_scale[^\n]*?acc\[\d+:\d+\], )(v\d+), (v\d+) op_sel:\[(\d+),(\d+)\] op_sel_hi:\[(\d+),(\d+)\]([^\n]*)',mfma,s)
if 'p' in features:
 assert du==256 or (du==512 and 'v_add_u32 v200, s96, v3 // ring: LR base' in s), 'DU512 preshuffle is validated only for the adapted ring'
 lr0=re.search(r'v_add_u32 (v\d+), [^\n]*// A: offset\[0\]',s)[1]
 lr1=re.search(r'v_add_u32 (v\d+), [^\n]*// A: offset\[1\]',s)[1]
 grbase=re.search(r'buffer_load_dwordx4 (v\d+), s\[sgprSrdA',s)[1]
 grhi='v2' if grbase=='v1' else 'v1'
 # COL16_4R16 copies linear 16-byte lane chunks into each 16x128 LDS tile.
 # Identify destination panel from m0 + DTL immediate, then use corresponding
 # rowgroup/K-tile host address.  This works around DU512 offset12 limits.
 s=re.sub(r'(/\* global read addresses: addresses a \*/.*?)(?=/\* global read addresses: addresses mxsa \*/)',lambda m:re.sub(r'(s_mul_i32 s\d+, s\[sgprStreamKLocalStart\], )'+str(du),r'\g<1>'+str(du*16),m[0]),s,flags=re.S)
 s=re.sub(r'(s_add_u32 s\[sgprSrdA\], s\[sgprSrdA\], )'+str(du),r'\g<1>'+str(du*16),s)
 # Override A read addresses immediately before LDS swap setup (both fast and fallback).
 s=re.sub(r'(s_mov_b32 s\d+, \d+\s*// (?:Store Total Lds Size for one buffer|ldsStartOffsetB))',r'v_and_b32 v26, v[vgprSerial], 63\nv_lshlrev_b32 '+grbase+r', 4, v[vgprSerial] // preshuffle linear thread chunk\ns_mul_i32 s56, 16, s[sgprStrideA0I]\nv_add_u32 '+grhi+r', 4096, '+grbase+r'\n\1',s)
 # Replace A LR bases only; original bank-rotated B addresses remain.
 s=re.sub(r'(v_lshrrev_b32 v\d+, 0x6, v\[vgprSerial\]\s*// waveId)',r'v_and_b32 v26, v[vgprSerial], 63\nv_lshlrev_b32 '+lr0+r', 4, v26\nv_add_u32 '+lr1+r', 1024, '+lr0+r'\n\1',s)
 def gr(m):
  base,lds,old=m.groups(); lds=int(lds); imm=int(re.search(r'offset:(\d+)',old)[1]); dest=lds+imm
  row=(dest%4096)//2048; k=dest//4096; intra=dest%2048
  # K128 chunk contributes 2048 bytes. Keep the immediate under 4096.
  hi=k//2; low=(k%2)*2048+intra
  soff='s56' if row else '0'
  readbase=grhi if hi else grbase
  flags=' nt' if ' nt ' in old else ''
  if du==512:
   absolute=row*16*5120+k*2048+intra
   return f's_add_u32 m0, {base}, {dest}\nv_add_u32 v2, {absolute}, {grbase}\nbuffer_load_dwordx4 v2, s[sgprSrdA:sgprSrdA+3], 0 offen offset:0{flags} lds // preshuffle panel {dest}'
  return f's_add_u32 m0, {base}, {dest-low}\nbuffer_load_dwordx4 {readbase}, s[sgprSrdA:sgprSrdA+3], {soff} offen offset:{low}{flags} lds // preshuffle panel {dest}'
 s=re.sub(r's_add_u32 m0, ([^\n,]+), (\d+)\n(buffer_load_dwordx4 v\d+, s\[sgprSrdA:sgprSrdA\+3\][^\n]*)',gr,s)
 if du==256:
  s=re.sub(r'v_add_u32 '+grhi+r', 4096, '+grbase+r'\n','',s)
 # A LDS immediate remains its original 16x128 tile offset.
Path(dst).parent.mkdir(parents=True,exist_ok=True);Path(dst).write_text(s)
print(json.dumps({'source':src,'output':dst,'features':features,'du':du}))
