#!/usr/bin/env python3
"""dcmp.py A.bin B.bin T M : compare two dumped BF16 outputs [T, M]: bad elements per token, first bad rows"""
import numpy as np, sys
T, M = int(sys.argv[3]), int(sys.argv[4])
ld = lambda f: (np.frombuffer(open(f, 'rb').read(), dtype=np.uint16).astype(np.uint32) << 16).view(np.float32).reshape(T, M)
a, b = ld(sys.argv[1]), ld(sys.argv[2])
bad = ~np.isclose(a, b, rtol=2e-2, atol=2e-2)
print('bad per token', bad.sum(1))
for t in range(T):
    r = np.where(bad[t])[0]
    if len(r): print('t', t, 'rows', r[:24], 'mod8', np.bincount(r % 8, minlength=8))
