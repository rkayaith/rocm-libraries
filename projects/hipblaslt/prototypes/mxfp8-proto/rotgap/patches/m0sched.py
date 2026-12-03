#!/usr/bin/env python3
"""m0sched.py IN.s OUT.s: remove M0 -> LDS-DMA hazards by scheduling instead of s_nop. For every SALU write of M0 whose
next instruction (in source order) is an LDS-DMA load, move the M0 write above the preceding instruction when that
instruction cannot interact with it: a VALU / MFMA (not writing SGPRs: no v_readfirstlane, v_readlane, v_cmp, carry
ops), a DS instruction (gfx9 DS does not read M0; not addtid/gws), a non-LDS VMEM load or store, s_waitcnt or s_nop.
SALU instructions, labels, branches, other M0 users and LDS-DMA loads are never crossed (SCC and SGPR order kept).
The previous LDS-DMA (which read the old M0 at issue) stays before the moved write. Sites that cannot be moved are
left for hazscan.py fix (s_nop). Prints counts."""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
def code(l):
    c = re.sub(r'//.*', '', l).strip()
    if not c or c.startswith(('.', '/*')) or re.match(r'^[\w.$]+:', c): return None
    return c
def is_label(l): return bool(re.match(r'^\s*[\w.$]+:\s*(//.*)?$', l))
def ldsdma(c): return c.startswith(('buffer_load', 'global_load')) and re.search(r'\blds\b', c)
def m0w(c): return c.startswith('s_') and re.match(r'^s_\w+\s+m0\s*,', c)
SGPR_W = ('v_readfirstlane', 'v_readlane', 'v_cmp', 'v_add_co', 'v_sub_co', 'v_subrev_co', 'v_addc_co', 'v_subb_co', 'v_mad_u64', 'v_mad_i64', 'v_div_scale', 'v_writelane')
def movable_over(c):
    if c.startswith('v_'): return not c.startswith(SGPR_W) and 'm0' not in c
    if c.startswith('ds_'): return not re.match(r'ds_(gws|\w*addtid)', c)
    if c.startswith(('buffer_', 'global_', 'flat_', 'scratch_')): return not ldsdma(c)
    return c.startswith(('s_waitcnt', 's_nop'))
moved = kept = 0
i = 0
while i < len(L):
    c = code(L[i])
    if c and m0w(c):
        # next real instruction
        j = i + 1
        while j < len(L) and code(L[j]) is None and not is_label(L[j]): j += 1
        if j < len(L) and not is_label(L[j]) and ldsdma(code(L[j])):
            k = i - 1
            while k >= 0 and code(L[k]) is None and not is_label(L[k]): k -= 1
            if k >= 0 and not is_label(L[k]) and movable_over(code(L[k])):
                L.insert(k, L.pop(i)); moved += 1
            else: kept += 1
    i += 1
open(dst, 'w').write('\n'.join(L))
print('M0SCHED', dst, 'moved', moved, 'not_movable', kept)
