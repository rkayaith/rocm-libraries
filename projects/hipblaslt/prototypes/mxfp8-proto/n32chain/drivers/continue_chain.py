# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Reorder existing straight-line blocks, then recompute their exact vmcnt waits."""
# Load definitions only; executing patch_chain generates the intermediate parents.
exec(open('/workspace/drivers/patch_chain.py').read())
parent=(D/'m4096-entry.s').read_text();prefix,s,suffix=region(parent);s=clean(s)
def prefetch(s):
 # Each existing tile wait/barrier/read block moves before the previous tile's
 # four MFMAs. Alternate buffers and register names are unchanged.
 for t in range(4):
  first=s.index(f's_waitcnt lgkmcnt(0) // LDS reads of K tile {t}')
  a=s.index(f's_waitcnt vmcnt(',first)
  b=s.index(f's_waitcnt lgkmcnt(0) // LDS reads of K tile {t+1}',a)
  block=s[a:b];s=s[:a]+s[b:];s=s[:first]+block+s[first:]
  s=s.replace(f's_waitcnt lgkmcnt(0) // LDS reads of K tile {t}',f's_waitcnt lgkmcnt(10) // LDS reads of K tile {t} (tile {t+1} prefetched)',1)
 return s
s=prefetch(s);s=counts(s);fixed=save('m4096-prefetch',parent,prefix+s+suffix,'cross-tile-lds-prefetch');parent=fixed;prefix,s,suffix=region(parent);s=clean(s)
def lookahead(s):
 for t in [3,4]:
  a=s.index(f'/* B + scales K tile {t} ->');b=s.index('s_addc_u32 s77, s77, 0',a)+len('s_addc_u32 s77, s77, 0\n');block=s[a:b];s=s[:a]+s[b:]
  m=re.search(f's_barrier // both waves.*K tile {t-3}[^\n]*\n',s);assert m
  s=s[:m.end()]+block+s[m.end():]
 return counts(s)
s=lookahead(s);fixed=save('m4096-lookahead',parent,prefix+s+suffix,'activation-lookahead');parent=fixed;prefix,s,suffix=region(parent);s=clean(s)
# Entry-fill retune moves A2 after the kernarg wait, between B1 and B2.
a=s.index('/* weights K tile 2 ->');b=s.index('s_addc_u32 s89, s89, 0',a)+len('s_addc_u32 s89, s89, 0\n');block=s[a:b];s=s[:a]+s[b:];pos=s.index('/* B + scales K tile 2 ->');s=s[:pos]+block+s[pos:];s=counts(s)
a=s.index('/* weights K tile 3 ->');b=s.index('s_addc_u32 s89, s89, 0',a)+len('s_addc_u32 s89, s89, 0\n');block=s[a:b];s=s[:a]+s[b:];pos=s.index('/* B + scales K tile 2 ->');s=s[:pos]+block+s[pos:];s=counts(s)
fixed=save('m4096-retune',parent,prefix+s+suffix,'entry-fill re-tune')
# M=8192 is a shape specialization of the same two-wave kernels. Only the
# size/stride guard, workgroup count and output token stride change.
for p in sorted(D.glob('m4096-*.s')):
 parent=p.read_text();pre,s,post=region(parent)
 s=s.replace('s_xor_b32 s94, s6, 4096','s_xor_b32 s94, s6, 8192').replace('s_xor_b32 s94, s52, 4096','s_xor_b32 s94, s52, 8192')
 for reg in ['s5','s42','s43']:s=s.replace(f's_xor_b32 s94, {reg}, 128',f's_xor_b32 s94, {reg}, 256')
 s=s.replace('v_lshlrev_b32 v209, 12, v209','v_lshlrev_b32 v209, 13, v209').replace('s_add_u32 s60, s60, 131072','s_add_u32 s60, s60, 262144')
 if p.stem=='m4096-retune':
  a=s.index('/* weights K tile 2 ->');b=s.index('s_addc_u32 s89, s89, 0',a)+len('s_addc_u32 s89, s89, 0\n');block=s[a:b];s=s[:a]+s[b:];pos=s.index('/* B + scales K tile 1 ->');s=s[:pos]+block+s[pos:];s=counts(s)
 save(p.stem.replace('m4096','m8192'),parent,pre+s+post,'M=8192 shape specialization')
print('CONTINUATION_DONE',flush=True)
