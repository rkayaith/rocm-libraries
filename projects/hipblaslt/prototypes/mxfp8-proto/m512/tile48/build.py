# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""tile48 builder: build.py T48GEN.s OUTDIR

T48GEN.s: TensileLite (develop e20e1a01 + m512/close512 tensilelite-close512.diff, env C512_ODD=1
C512_KBUG=1) MT64x48x256 MIWaveTile [1,3] MIWaveGroup [4,1] DU256 PGR2 no-split kernel generated
from t48.yaml. Emits every timed tile48 kernel; see README.md for the measured rows.
"""
from pathlib import Path
import subprocess
import sys

gen, root = Path(sys.argv[1]).resolve(), Path(sys.argv[2]).resolve()
root.mkdir(parents=True, exist_ok=True)
P = Path(__file__).resolve().parent / 'patches'


def patch(src, name, script, *args):
    dst = root / name
    subprocess.run([sys.executable, str(P / (script + '.py')), str(src), str(dst), *args], check=True,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    return dst


fix = patch(gen, 't48-fix.s', 'patch_t48fix')            # B k1 loads + ghost layout, MXSB group start + v_perm realign
patch(gen, 't48-fix-neg.s', 'patch_t48fix', '--neg')      # negative control: identity selector on odd tiles
ng = patch(fix, 't48-ng.s', 'patch_ghost')                 # ghost rows 48-63 out of range
dtv = patch(ng, 't48-dtv.s', 'patch_dtv48')                # DTV preshuffled weights, 2 VGPR buffers
patch(dtv, 't48-dl.s', 'patch_lean48')                     # + lean no-split store
for d in (2, 3):                                           # 4-buffer DTV, distance d (+ N-stage B/scale ring)
    dd = patch(ng, f't48-d{d}.s', 'patch_dtv48d', str(d))
    patch(dd, f't48-d{d}l.s', 'patch_lean48')
    for n in ((3, 4) if d == 2 else (4,)):
        r = patch(dd, f't48-d{d}r{n}.s', 'patch_ring48', str(n))
        patch(r, f't48-d{d}r{n}l.s', 'patch_lean48')
print('built', sorted(p.name for p in root.glob('*.s')))
