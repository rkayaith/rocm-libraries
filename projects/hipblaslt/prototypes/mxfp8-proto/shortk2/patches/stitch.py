# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""stitch.py CONSUMER.s PRODUCER.s OUT.s [lds=N]: one kernel with both roles of the asymmetric split (fast.py xmode=c / p).

The producer's fast-path block (between its '===== s5120 fast path' and '===== end s5120 fast path' markers) is
inserted after the consumer's block; its labels are renamed label_X -> label_P_X except label_P_entry, the target of
the consumer's role dispatch. Descriptor: LDS = max of both (or lds=N, e.g. 98304 to keep one WG per CU), 4-wave WGs.
"""
import re, sys
c, p, out = sys.argv[1:4]
opt = dict(kv.split('=', 1) for kv in sys.argv[4:])
C = open(c).read().split('\n'); P = open(p).read().split('\n')
def block(L):
    i = next(k for k, l in enumerate(L) if l.startswith('/* ===== s5120 fast path'))
    j = next(k for k, l in enumerate(L) if l.startswith('/* ===== end s5120 fast path'))
    return i, j
pi, pj = block(P)
pb = [re.sub(r'\blabel_(?!P_entry\b)(\w+)', r'label_P_\1', l) for l in P[pi:pj + 1]]
pb[0] = pb[0].replace('s5120 fast path', 'producer fast path', 1); pb[-1] = pb[-1].replace('end s5120', 'end producer', 1)
ci, cj = block(C)
assert any(l.startswith('s_cbranch_scc1 label_P_entry') for l in C[ci:cj]) and sum(l.startswith('label_P_entry:') for l in pb) == 1
C[cj + 1:cj + 1] = pb
txt = '\n'.join(C)
def get(pat, t): return int(re.search(pat, t).group(1))
lds = int(opt.get('lds', 0)) or max(get(r'\.amdhsa_group_segment_fixed_size (\d+)', txt), get(r'\.amdhsa_group_segment_fixed_size (\d+)', '\n'.join(P)))
for pat in (r'(\.amdhsa_group_segment_fixed_size )\d+', r'(\.group_segment_fixed_size:\s+)\d+'):
    txt, k = re.subn(pat, rf'\g<1>{lds}', txt); assert k == 1
assert re.search(r'\.max_flat_workgroup_size:\s+256', txt)
open(out, 'w').write(txt)
print(out, 'lds', lds, 'producer lines', len(pb))
