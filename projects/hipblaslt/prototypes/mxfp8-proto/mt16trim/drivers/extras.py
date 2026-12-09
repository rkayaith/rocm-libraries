# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Late chain steps: epilogue argument overlap, XCD weight sharing, entry weight loads."""
def eptrim(s):
 start=s.index('// mt16chain preshuffle-to-registers:');pos=s.index('\n',start)+1
 s=s[:pos]+'s_load_dwordx4 s[80:83], s[0:1], 136 // epilogue-trim: overlap epilogue args with K loop\ns_load_dword s79, s[0:1], 168\n'+s[pos:]
 s=s.replace('s_load_dwordx4 s[48:51], s[0:1], 136 // SAV + bias','// epilogue-trim: SAV/bias already loaded before K loop').replace('s_load_dword s56, s[0:1], 168 // activation','// epilogue-trim: activation already loaded before K loop')
 # Only replace the late epilogue checks, preserving unrelated setup registers.
 start=s.index('// mt16chain: lean-epilogue');end=s.index('label_MT16_EpGeneric:',start)
 body=s[start:end].replace('s_cmp_eq_u64 s[48:49], 0','s_cmp_eq_u64 s[80:81], 0').replace('s_cmp_eq_u64 s[50:51], 0','s_cmp_eq_u64 s[82:83], 0').replace('s_cmp_eq_u32 s56, 0','s_cmp_eq_u32 s79, 0');return s[:start]+body+s[end:]
def xcd(s,M):
 old=f'''s_mov_b32 s3, 0
s_cmp_ge_u32 s13, {M//16}
s_cselect_b32 s3, 1, 0
s_mul_i32 s58, s3, {M//16}
s_sub_u32 s2, s13, s58'''
 new='''// weight-sharing-xcd-map: both N tiles of each weight tile on the same XCD
s_lshr_b32 s2, s13, 4
s_lshl_b32 s2, s2, 3
s_and_b32 s58, s13, 7
s_add_u32 s2, s2, s58
s_bfe_u32 s3, s13, 0x10003'''
 assert old in s;return s.replace(old,new,1)
def early(s,M):
 s=s.replace('/* Load num of Gemms */','v_mov_b32 v60, 0 // non-preloaded entry initializes preload state\n/* Load num of Gemms */',1)
 pos=s.index('/* pad 33 snops');nop=s.index('s_nop 0\n',pos);s=s[:nop]+s[nop+len('s_nop 0\n'):]
 s=s.replace('pad 33 snops','pad 32 snops',1)
 pro='v_mov_b32 v60, 0 // kernarg-preload-loads: entry state\n'
 for reg,val in [(2,1),(3,1),(4,0x40010001),(5,M//8),(6,M),(7,32),(8,1),(9,5120)]:
  pro+=f's_cmp_eq_u32 s{reg}, {val}\ns_cbranch_scc0 label_MT16_EntryGeneric\n'
 pro+='''s_lshr_b32 s77, s13, 4
s_lshl_b32 s77, s77, 3
s_and_b32 s78, s13, 7
s_add_u32 s77, s77, s78
s_mul_i32 s77, s77, 81920
s_add_u32 s60, s10, s77
s_addc_u32 s61, s11, 0
s_mov_b32 s62, 16384
s_mov_b32 s63, 0x20000
v_lshlrev_b32 v1, 4, v0
'''
 for i in range(16):
  pro+=f'buffer_load_dwordx4 v[{64+i*4}:{67+i*4}], v1, s[60:63], 0 offen offset:{(i%4)*1024} nt\n'
  if i%4==3:pro+='s_add_u32 s60, s60, 4096\ns_addc_u32 s61, s61, 0\n'
 pro+='v_mov_b32 v60, 1\nlabel_MT16_EntryGeneric:\n'
 s=s.replace('label_Preload_Offset_Start:\n','label_Preload_Offset_Start:\n'+pro,1)
 start=s.index('// W0 preshuffled ->');end=s.index('// B0 ->',start)
 old=s[start:end]
 replacement='v_readfirstlane_b32 s78, v60\ns_cmp_eq_u32 s78, 1\ns_cbranch_scc0 label_MT16_LoadW0\ns_add_u32 s60, s60, 16384\ns_addc_u32 s61, s61, 0\ns_branch label_MT16_W0Ready\nlabel_MT16_LoadW0:\n'+old+'label_MT16_W0Ready:\n'
 return s[:start]+replacement+s[end:]
def interleave(s,bbase=192,bring=2):
 import re
 start=s.index('// consume K tile 0');end=s.index('s_branch label_Summation_End_0',start)
 region=s[start:end];parts=re.split(r'(?=// consume K tile \d+)',region);out=[]
 for body in parts:
  if not body:continue
  tile=int(re.match(r'// consume K tile (\d+)',body)[1]);reads=re.findall(r'^ds_read_b128 v\[(?:19\d|2\d\d):\d+\].*\n',body,re.M);assert len(reads)==16,(tile,len(reads))
  for line in reads:body=body.replace(line,'',1)
  def read(i):
   base=bbase+(i%2)*8
   a=re.sub(r'v\[\d+:\d+\]',f'v[{base}:{base+3}]',reads[i*2],count=1)
   b=re.sub(r'v\[\d+:\d+\]',f'v[{base+4}:{base+7}]',reads[i*2+1],count=1)
   return a+b
  body=body.replace('s_waitcnt lgkmcnt(0)\n',read(0)+read(1)+'s_waitcnt lgkmcnt(0)\n',1)
  refill=''
  if tile+bring<5:
   pos=body.index(f'// B{tile+bring} ->');stop=body.index('v_mfma_scale_',pos);refill=body[pos:stop];body=body[:pos]+body[stop:]
  mfs=re.findall(r'^v_mfma_scale_.*\n',body,re.M);assert len(mfs)==8
  for i,line in enumerate(mfs):
   base=bbase+i%2*8;mf=re.sub(r', v\[\d+:\d+\], acc\[0:3\]',f', v[{base}:{base+7}], acc[0:3]',line,count=1)
   before=('s_waitcnt lgkmcnt(0) // all current-tile LDS reads done before stage refill\n'+refill) if i==6 else ('s_waitcnt lgkmcnt(2) // next B chunk can remain in flight\n' if i>0 else '')
   after=read(i+2) if i+2<8 else ''
   body=body.replace(line,before+mf+after,1)
  out.append(body)
 s=s[:start]+''.join(out)+s[end:]
 s=re.sub(r'(\.amdhsa_accum_offset )\d+',r'\g<1>208',s);s=re.sub(r'(\.amdhsa_next_free_vgpr )\d+',r'\g<1>212',s);s=re.sub(r'(\.vgpr_count:\s*)\d+',r'\g<1>212',s)
 return s


def early_plain(s,M):
 """First weight load matches the plain DP mapping used by specialized-prologue."""
 out=early(s,M)
 old="""s_lshr_b32 s77, s13, 4
s_lshl_b32 s77, s77, 3
s_and_b32 s78, s13, 7
s_add_u32 s77, s77, s78"""
 new=f"""s_cmp_ge_u32 s13, {M//16}
s_cselect_b32 s78, {M//16}, 0
s_sub_u32 s77, s13, s78"""
 assert old in out
 return out.replace(old,new,1)
