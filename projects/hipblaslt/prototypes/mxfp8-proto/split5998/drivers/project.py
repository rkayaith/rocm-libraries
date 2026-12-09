# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Project register-weight schedules onto the generated row-major DTL/LR map.

The A global and LDS offsets are the generated MT32 x tokens x256 formulas,
not raw MFMA row gathers. Both operands retain their existing instruction order.
"""
import re

def fastsplit(s):
 a=s.index('/* ===== ',s.index('label_Preload_Offset_Start:'));b=s.index('/* ===== end ',a);b=s.index('\n',b)+1
 return s[:a],s[a:b],s[b:]

def regschedule(s,la=1,pre=0,ring_weights=False):
 before,f,after=fastsplit(s)
 pat=r'/\* weights K tile (\d+) -> v\[(\d+):(\d+)\] \*/\n.*?s_addc_u32 s89, s89, 0[^\n]*\n'
 groups={int(m[1]):m[0] for m in re.finditer(pat,f,re.S)}
 assert groups
 # This transformation changes only the weight issue placement. It preserves
 # every activation/scale issue and all LDS-read/MFMA placements.
 f=re.sub(pat,'',f,flags=re.S)
 waits=list(re.finditer(r'^s_waitcnt vmcnt\(\d+\) // weights \+ (?:activations/scales|B/scales) of K tile (\d+)',f,re.M))
 assert waits
 anchor=waits[0].start()
 initial=''.join(groups[t] for t in sorted(groups) if t<(len(groups) if ring_weights else la))
 f=f[:anchor]+initial+f[anchor:]
 if not ring_weights:
  for t in range(la,len(groups)):
   wait=re.search(r'^s_waitcnt vmcnt\(\d+\) // weights \+ (?:activations/scales|B/scales) of K tile '+str(t-la)+r'\b',f,re.M)
   assert wait,t
   f=f[:wait.start()]+groups[t]+f[wait.start():]
 # Optional preloaded loads go immediately after the weight offset setup.
 if pre:
  for t in range(pre):f=f.replace(groups[t],'',1)
  offset=re.search(r'^v_add_u32 v20, v20, v100 // \+ 256\*\(lane/16\) \+ 16\*\(lane%16\)[^\n]*\n',f,re.M)
  assert offset
  f=f[:offset.end()]+''.join(groups[t] for t in range(pre))+f[offset.end():]
 return recount(before+f+after)

def recount(s):
 before,f,after=fastsplit(s);seen=[];active=None;out=[]
 for line in f.splitlines(True):
  m=re.match(r'/\* weights K tile (\d+)',line)
  if m:active=('A',int(m[1]))
  m=re.match(r'/\* (?:activations|B \+ scales) K tile (\d+)',line)
  if m:active=('B',int(m[1]))
  if 'buffer_load_' in line:seen.append(active or ('P',0))
  m=re.match(r'(s_waitcnt vmcnt\()\d+(\) // weights \+ (?:activations/scales|B/scales) of K tile (\d+).*)',line)
  if m:
   t=int(m[3]);last=max([i for i,x in enumerate(seen) if x in [('A',t),('B',t),('P',0)]] or [-1]);line=m[1]+str(min(63,len(seen)-1-last))+m[2]+'\n'
  out.append(line)
 return before+''.join(out)+after

def through_lds(s,M,N,K):
 before,f,after=fastsplit(s)
 is128=N==128
 stage=16384 if is128 else (8192 if 'cs=1 sp=1' in f or ('cs=1' in f and 'sp=1' in f) else 20480)
 nt=K//256
 root=98304 if is128 else (8192+nt*8192 if stage==8192 else 0)
 stride=8192 if is128 or stage==8192 else stage
 size=max(int(re.search(r'\.amdhsa_group_segment_fixed_size (\d+)',before)[1]),root+(nt-1)*stride+8192)
 assert size<=163840,(M,N,K,size)
 # Extract the initial preshuffled (or raw-gather intermediate) A offset block.
 start=f.index('v_mov_b32 v20, s99') if is128 else (f.index('v_lshrrev_b32 v20, 6, v0') if 'v_lshrrev_b32 v20, 6, v0' in f else f.index('v_mov_b32 v20, 0'))
 end=re.search(r'// (?:\+ 256\*\(lane/16\) \+ 16\*\(lane%16\)|raw row gather, same MFMA operand order)[^\n]*\n',f[start:])
 assert end
 end=start+end.end()
 setup=f'''/* regw: generated A DTL offsets, two 8-row chunks per wave */
v_and_b32 v100, 63, v0
v_and_b32 v101, 7, v100
v_bfe_u32 v102, v100, 4, 1
v_lshlrev_b32 v102, 2, v102
v_xor_b32 v101, v101, v102
v_lshrrev_b32 v103, 3, v100
v_lshrrev_b32 v104, 6, v0
v_lshl_add_u32 v103, v104, 4, v103
v_mul_u32_u24 v103, {K}, v103
v_lshl_add_u32 v9, v101, 4, v103
v_and_b32 v102, 4, v101
v_and_b32 v101, 3, v101
v_add_u32 v101, 2, v101
v_and_b32 v101, 3, v101
v_add_u32 v101, v101, v102
v_add_u32 v103, {8*K}, v103
v_lshl_add_u32 v20, v101, 4, v103
/* regw: generated A LR map, partition stride 2048 */
v_and_b32 v101, 15, v0
v_bfe_u32 v102, v0, 4, 2
v_lshrrev_b32 v103, 3, v101
v_lshl_add_u32 v102, v103, 1, v102
v_and_b32 v102, 3, v102
v_bfe_u32 v103, v101, 1, 1
v_lshl_or_b32 v102, v103, 2, v102
v_xor_b32 v103, 4, v102
v_lshlrev_b32 v104, 7, v101
v_lshrrev_b32 v105, 6, v0
v_lshl_add_u32 v104, v105, 11, v104
v_lshl_add_u32 v17, v102, 4, v104
v_lshl_add_u32 v23, v103, 4, v104
'''
 f=f[:start]+setup+f[end:]
 # With CS but no SP the generated 20-KiB stages remain. The compact
 # panel's original 0x1000 address overlaps restored stage-0 A weights.
 # Put it in the unused expanded-MXSA region of stage 0 instead.
 if not is128 and stage==20480 and 'cs=1' in f:
  f=f.replace('v_add_u32 v13, 0x1000, v13 // compact MXSA LR offset','v_add_u32 v13, 0x4000, v13 // regw: compact MXSA panel in unused expanded-scale region')
  f=f.replace('s_add_u32 m0, s94, 0x1000','s_add_u32 m0, s94, 0x4000')
 pat=r'/\* weights K tile (\d+) -> v\[(\d+):(\d+)\] \*/\n.*?s_addc_u32 s89, s89, 0[^\n]*\n'
 regs={}
 def load(m):
  t,r=int(m[1]),int(m[2]);regs[t]=r
  # M0 implicitly adds global offset: half 1's instruction offset 128 is
  # compensated in its M0 base (3968/4992), exactly as the generator does.
  lines=[f'/* weights K tile {t} -> LDS, generated row-major DTL */','v_lshrrev_b32 v5, 6, v0','s_nop 1','v_readfirstlane_b32 s94, v5','s_lshl_b32 s94, s94, 11']
  for v,off,mo in [(9,0,0),(20,0,1024),(9,128,3968),(20,128,4992)]:
   lines += [f's_add_u32 m0, s94, {root+t*stride+mo}',f'buffer_load_dwordx4 v{v}, s[88:91], 0 offen offset:{off} nt lds']
  lines += ['s_add_u32 s88, s88, 256','s_addc_u32 s89, s89, 0']
  return '\n'.join(lines)+'\n'
 f=re.sub(pat,load,f,flags=re.S)
 assert regs
 # Place weight LR before the existing activation/scales LR. The existing
 # partial LDS waits then retire these older reads without extra serialization.
 def reads(m):
  t=int(m[1])//stage;assert t in regs,t;r=regs[t]
  lines=[f'v_add_u32 v5, {root+t*stride}, v17',f'v_add_u32 v6, {root+t*stride}, v23']
  for reg,v,off in [(r,5,0),(r+4,6,0),(r+8,5,4096),(r+12,6,4096)]:lines.append(f'ds_read_b128 v[{reg}:{reg+3}], v{v} offset:{off} // regw: generated A LR tile {t}')
  return '\n'.join(lines)+'\n'+m[0]
 f=re.sub(r'^v_add_u32 v1, (\d+), v8[^\n]*\n',reads,f,flags=re.M)
 for key in ['amdhsa_group_segment_fixed_size']:
  before=re.sub(r'(\.'+key+r'\s+)\d+',lambda m:m[1]+str(size),before)
 before=re.sub(r'(\.group_segment_fixed_size:\s+)\d+',lambda m:m[1]+str(size),before)
 return recount(before+f+after)


def early_count(s,pre):
 """Move early A loads only, preserving all original post-wait issue order."""
 before,f,after=fastsplit(s)
 pat=r'/\* weights K tile (\d+) -> v\[(\d+):(\d+)\] \*/\n.*?s_addc_u32 s89, s89, 0[^\n]*\n'
 groups={int(m[1]):m[0] for m in re.finditer(pat,f,re.S)}
 mark=f.index('s_waitcnt lgkmcnt(0) // kernargs')
 early=[t for t,g in groups.items() if f.index(g)<mark]
 assert early==list(range(len(early))) and pre>=len(early)
 for t in range(len(early),pre):
  g=groups[t];f=f.replace(g,'',1)
  last=groups[t-1];i=f.index(last)+len(last);f=f[:i]+g+f[i:]
 return recount(before+f+after)
