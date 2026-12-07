# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Remove activation lookahead or cross-tile prefetch from the exact final."""
exec(open('/workspace/drivers/patch_chain.py').read().split("parent=load('s4096b_c2')")[0])
p=Path('/prototypes/round7/shortk2/kernels/n32/m4096_p2d.s');parent=p.read_text();prefix,s,suffix=region(parent);s=clean(s)
# All-CU removed is the validated two-wave m4096-retune row in the same set.
# Restore B3/B4 to the prologue, after all final weight loads. No A block moves.
x=s
blocks=[]
for t in [3,4]:
 a=x.index(f'/* B + scales K tile {t} ->');b=x.index('s_addc_u32 s77, s77, 0',a)+len('s_addc_u32 s77, s77, 0\n');blocks.append(x[a:b]);x=x[:a]+x[b:]
pos=x.index('s_waitcnt vmcnt(');x=x[:pos]+''.join(blocks)+x[pos:];x=counts(x);save('m4096-final-no-activation',parent,prefix+x+suffix,'remove activation-lookahead at one-wave final')
x=s
for t in range(4):
 a=x.index('s_waitcnt vmcnt(',x.index(f'// weights + B/scales of K tile {t}')+1)
 # The next step ends at the wait for tile t's LDS reads.
 b=x.index(f's_waitcnt lgkmcnt(10) // LDS reads of K tile {t}',a)
 block=x[a:b];x=x[:a]+x[b:]
 start=x.index(f'// LDS reads of K tile {t}')
 ms=list(re.finditer(r'^v_mfma[^\n]*\n',x[start:],re.M));assert len(ms)>=4
 pos=start+ms[3].end();x=x[:pos]+block+x[pos:]
 x=x.replace(f'lgkmcnt(10) // LDS reads of K tile {t}',f'lgkmcnt(0) // LDS reads of K tile {t}',1)
x=counts(x);save('m4096-final-no-prefetch',parent,prefix+x+suffix,'remove cross-tile-lds-prefetch at one-wave final')
print('REMOVALS_DONE',flush=True)
