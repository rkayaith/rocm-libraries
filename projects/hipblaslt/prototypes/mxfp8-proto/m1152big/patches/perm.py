"""perm.py A.bin B.bin N: for a few (token, row) entries of A find matching entries in B (search token tile x row tile)."""
import sys, numpy as np
N, H = int(sys.argv[3]), 1152
a = np.fromfile(sys.argv[1], dtype=np.uint16).reshape(N, H).astype(np.uint32)
b = np.fromfile(sys.argv[2], dtype=np.uint16).reshape(N, H).astype(np.uint32)
f = lambda x: (x << 16).view(np.float32)
fa, fb = f(a), f(b)
for (t, m) in [(0, 0), (0, 1), (1, 0), (0, 16), (16, 0), (0, 4), (4, 0), (130, 150)]:
    v = fa[t, m]
    hits = np.argwhere(fb[0:512, 0:576] == v)
    print((t, m), v, 'matches in B[0:512,0:576]:', hits[:6].tolist())
# column correlation: token 0 of A vs tokens of B
ca = fa[0, 0:288]
for t2 in range(0, 512):
    cb = fb[t2, 0:288]
    c = np.corrcoef(ca, cb)[0, 1]
    if c > 0.5: print('token0 rows0-287 corr with B token', t2, c)
ra = fa[0:256, 0]
for m2 in range(0, 576):
    c = np.corrcoef(ra, fb[0:256, m2])[0, 1]
    if c > 0.5: print('row0 tokens0-255 corr with B row', m2, c)
