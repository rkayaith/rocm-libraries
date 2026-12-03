"""spro_check.py A.npy B.npy: compare dump8.py register dumps (generic vs specialized prologue) on the fast path's
live-in registers for all 800 waves (SGPRs listed below, VGPRs v7 v8 v10 v0 for all lanes)."""
import sys
import numpy as np
SG = [2, 3, 19, 20, 21, 22, 23, 24, 25, 26, 27, 32, 44, 48, 49, 52, 66, 76, 77, 78, 79, 84, 85, 86, 87, 94, 96, 97, 98, 99]
a, b = (np.load(f).view('<u4') for f in sys.argv[1:3])
Sa, Sb = a[:80000].reshape(800, 100), b[:80000].reshape(800, 100)
Va, Vb = (x[81920:81920 + 800 * 256].reshape(800, 4, 64) for x in (a, b))
bad = [r for r in SG if not (Sa[:, r] == Sb[:, r]).all()]
vbad = [k for k in range(4) if not (Va[:, k] == Vb[:, k]).all()]
print('waves', 800, 'SGPRs compared', len(SG), 'mismatch', bad, '| VGPR slots (v7 v8 v10 v0) mismatch', vbad)
assert len(set(Sa[:, 2].tolist())) == 200
