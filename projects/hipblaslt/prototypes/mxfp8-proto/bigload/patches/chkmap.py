"""chkmap.py DUMP.bin MODE: DBGACC store-map check for design B (MODE 1: value = weight row in tile, 2: token in tile)."""
import sys, numpy as np
d = np.fromfile(sys.argv[1], dtype=np.uint16).astype(np.uint32) << 16
d = d.view(np.float32).reshape(512, 25600)
m = np.arange(25600); n = np.arange(512)
exp = (m % 208)[None, :].repeat(512, 0) if sys.argv[2] == '1' else (n % 256)[:, None].repeat(25600, 1)
bad = d != exp
print('bad', bad.mean(), 'first bad', np.argwhere(bad)[:5].tolist(), d[np.argwhere(bad)[:5].T.tolist()] if bad.any() else '')
