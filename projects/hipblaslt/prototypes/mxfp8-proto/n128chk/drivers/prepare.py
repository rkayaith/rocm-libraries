# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json,hashlib,difflib,copy
from native128 import transform,aligned
W=Path(__file__).resolve().parents[1]
raw=(W/'inputs/128_5120_1152-previous_final.s').read_text()
current=(W/'inputs/128_5120_1152-m128c_pq.s').read_text()
sha=lambda s:hashlib.sha256(s.encode()).hexdigest()
def ins(s):
 s=re.sub(r'/\*.*?\*/','',s,flags=re.S);s=re.sub(r'//[^\n]*','',s)
 return [l.strip() for l in s.splitlines() if l.strip()]
full,a=transform(raw);assert ins(full)==ins(current)
# Faithfully restore the previous local-read positions and lgkmcnt(4/0)
# while retaining aligned scale loads and their required reconstruction.
a=raw.index('/* ===== m128c specialized fast path');b=raw.index('label_SP_Generic:',a)
region=raw[a:b]
pattern=r'(ds_read_b32 v17,[^\n]*// MXSA\n)(ds_read_b32 v19,[^\n]*// MXSB\n)'
def replace(m):
 load,fix=aligned([m[1],m[2]])
 return ''.join(load)
reg,n=re.subn(pattern,replace,region);assert n==4
reg,n=re.subn(r'(s_waitcnt lgkmcnt\(4\)\n)',lambda m:m[1]+''.join(['v_alignbyte_b32 v17, v193, v192, v202 // retain exact source scale byte window\n','v_alignbyte_b32 v19, v195, v194, v203 // retain exact source scale byte window\n','s_nop 1\n']),reg);assert n==4
no_plr=raw[:a]+reg+raw[b:]
no_gr,_=transform(raw,gr=False);assert ins(no_gr)==ins(current)
# Keep PLR prefetched scale values separate from the live MFMA scale operands.
# The previous unaligned b32 byte windows feed scratch until the next tile.
no_align=current
no_align=re.sub(r'^v_and_b32 v20[2345],[^\n]*\n','',no_align,flags=re.M)
no_align=re.sub(r'ds_read_b64 v\[192:193\], v204 offset:(\d+)[^\n]*',r'ds_read_b32 v192, v12 offset:\1 // previous unaligned MXSA window, separate PLR scratch',no_align)
no_align=re.sub(r'ds_read_b64 v\[194:195\], v205 offset:(\d+)[^\n]*',r'ds_read_b32 v194, v134 offset:\1 // previous unaligned MXSB window, separate PLR scratch',no_align)
no_align=re.sub(r'v_alignbyte_b32 v17,[^\n]*',r'v_mov_b32 v17, v192 // retain current PLR scale lifetime',no_align)
no_align=re.sub(r'v_alignbyte_b32 v19,[^\n]*',r'v_mov_b32 v19, v194 // retain current PLR scale lifetime',no_align)
# Four tiles are entirely filled at entry. No in-loop copy exists to reorder.
body=region[region.index('ds_read_b128'):region.rindex('v_mfma_scale')]; assert not re.search(r'^buffer_load_',body,re.M)
variants=dict(current_final=current,revert_PLR=no_plr,revert_global_read_spreading=no_gr,revert_aligned_scales=no_align,restore_copy_issue_order=current,all_reverted=raw,previous_final=raw)
base=dict(M=1152,N=128,K=5120,shape='128_5120_1152',slots=64,id='n128chk-128_5120_1152',orders=3,variants=[dict(label='prod',spec='prod=plain:prod:0:0',kind='shipped library')])
aud=[]
for label,s in variants.items():
 p=W/'kernels'/('128_5120_1152-'+label+'.s');p.write_text(s)
 p.with_suffix('.diff').write_text(''.join(difflib.unified_diff(current.splitlines(True),s.splitlines(True),fromfile='splitkkeep@4e29dba8/current_final.s',tofile=p.name)))
 base['variants'].append(dict(label=label,spec=label+'=p:/workspace/kernels/'+p.name+':240:1073872912:sk=1152/128/5120/64/64/256/0/144,block=256,info0=0,arg.numWG=144',sha256=sha(s),kind='hand-patched assembly'))
 aud.append(dict(label=label,parent_commit='4e29dba8bf2d2bf1af5f8f85ccf304c43aaddaa4',parent_sha256=sha(current),source_sha256=sha(s),identical_current_instructions=ins(s)==ins(current),identical_previous_instructions=ins(s)==ins(raw),diff=str(p.with_suffix('.diff').relative_to(W))))
(W/'specs/manifest.json').write_text(json.dumps([base],indent=2)+'\n')
(W/'specs/provenance.json').write_text(json.dumps(aud,indent=2)+'\n')
print('PREPARED',len(variants))
