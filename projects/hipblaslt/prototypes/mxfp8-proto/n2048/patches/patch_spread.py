#!/usr/bin/env python3
"""Spread the global loads of each main-loop partition evenly between its MFMAs (n2048 asm prototype).

usage: patch_spread.py SRC.s DST.s [START]
In each MAINLOOP copy and partition, the loads issued after the partition's last s_barrier (DTV weight loads, B
GR-to-LDS loads with their m0/SRD/LDS-base setup, scale loads with their SRD update) keep their relative order but
are re-placed one after each MFMA, starting after MFMA number START (default 1) of that region. Loads never move across
a barrier or a wait, so every vmcnt keeps its meaning.
Goal: FlyDSL issues one load between MFMAs; the generated code issues the B loads back to back, and ATT shows them
stalling 80-120 cycles each at issue.
"""
import re, sys
src, dst = sys.argv[1], sys.argv[2]
start = int(sys.argv[3]) if len(sys.argv) > 3 else 1
L = open(src).read().split('\n')
is_mfma = lambda s: s.startswith('v_mfma')
is_load = lambda s: s.startswith('buffer_load')
# lines that only prepare a following load (must travel with it)
prep = re.compile(r'^(s_add_u32 m0,|s_mov_b32 m0,|s_add_u32 s\[sgprSrd|s_addc_u32 s\[sgprSrd|s_sub_u32 s\[sgprSrd|'
                  r's_xor_b32 s\[sgprLocalWriteBaseAddr|s_add_u32 s88|s_addc_u32 s89|s_add_u32 s\[sgprLocalWriteBaseAddr|'
                  r's_sub_u32 s100|s_cselect_b32 s\[sgprLocalWriteBaseAddr|s_cselect_b32 s\[sgprSrd)')

def spread(region):
    """region: list of lines after the last barrier of a partition."""
    units, cur, others = [], [], []   # others: (index_in_stream, line) of non-load lines incl. MFMAs
    seq = []
    for l in region:
        s = l.split('//')[0].strip()
        if prep.match(s) or s.startswith('/* Emit code to swap') or s.startswith('/* Scale'):
            cur.append(l); continue
        if is_load(s):
            cur.append(l); units.append(cur); cur = []; continue
        if cur and not s:
            cur.append(l); continue
        seq.append(l)
    tail = cur  # trailing prep lines without a load (e.g. SRD advance after the last DTV load) stay at the end
    if tail and any(prep.match(x.split('//')[0].strip()) for x in tail):
        pass
    out, k, n = [], 0, 0
    for l in seq:
        out.append(l)
        if is_mfma(l.split('//')[0].strip()):
            n += 1
            if n >= start and k < len(units):
                out += units[k]; k += 1
    # remaining units before the final non-MFMA lines are appended at the end of the region
    out += [x for u in units[k:] for x in u] + tail
    return out, len(units), k

out, i, stats = [], 0, []
while i < len(L):
    l = L[i]
    m = re.match(r'^/\* (MAINLOOP_C[01]) start \*/', l)
    if not m:
        out.append(l); i += 1; continue
    end = L.index(f'/* {m.group(1)} end */', i)
    block = L[i:end]
    # split into partitions
    parts, cur = [], []
    for x in block:
        if x.startswith('/* partition=') and cur:
            parts.append(cur); cur = []
        cur.append(x)
    parts.append(cur)
    for p in parts:
        if not any(x.split('//')[0].strip() == 's_barrier' for x in p):
            out += p; continue
        b = max(j for j, x in enumerate(p) if x.split('//')[0].strip() == 's_barrier')
        reg, nu, placed = spread(p[b + 1:])
        out += p[:b + 1] + reg
        stats.append((m.group(1), nu, placed))
    i = end
open(dst, 'w').write('\n'.join(out))
print(dst, stats)
