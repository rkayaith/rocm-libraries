# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""route512 builder: build.py T48GEN.s OUTDIR [TILE48_DIR]

T48GEN.s: the tile48 base kernel (TensileLite MT64x48x256 MIWaveTile [1,3], m512/tile48 gen.sh). TILE48_DIR
(default ../tile48 next to this file) provides tile48's build.py, which emits chain B's R6 kernel
t48-d2r3l.s (and t48-d2r4l.s). This script then applies the route512 patches in chain order and the rejected
and diagnostic variants. All outputs are launch-specific (M=1152 N=512 K=5120, 198 WGs, kernarg WGM word 0x80006).
"""
from pathlib import Path
import subprocess
import sys

gen, root = Path(sys.argv[1]).resolve(), Path(sys.argv[2]).resolve()
here = Path(__file__).resolve().parent
t48 = Path(sys.argv[3]).resolve() if len(sys.argv) > 3 else here.parent / 'tile48'
root.mkdir(parents=True, exist_ok=True)
subprocess.run([sys.executable, str(t48 / 'build.py'), str(gen), str(root)], check=True, stdout=subprocess.DEVNULL)
P = here / 'patches'


def patch(src, name, script, *args):
    dst = root / name
    subprocess.run([sys.executable, str(P / (script + '.py')), str(root / src), str(dst), *args], check=True,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    return name


# chain (each row = previous + one change)
e = patch('t48-d2r3l.s', 'r6-early.s', 'patch_early')     # H5 weight DTV(0), DTV(1) at kernel entry
ew = patch(e, 'r6-ew.s', 'patch_wide48')                  # LDS-staged full-line D stores
ewb = patch(ew, 'r6-ewb.s', 'patch_bar')                  # 2 of 4 barriers per K tile removed
ewbs = patch(ewb, 'r6-ewbs.s', 'patch_salu')              # loop SALU trim
sp = patch(ewbs, 'r6-sp.s', 'patch_spro')                 # specialized prologue
spp = patch(sp, 'r6-spp.s', 'patch_post')                 # straight to the lean store, guards dropped
sps = patch(spp, 'r6-sps.s', 'patch_spre')                # scales preloaded once, per-tile scale loads removed
# rejected variants
patch(ewbs, 'r6-ewbsb.s', 'patch_earlyb')                 # K tile 0 B/scale loads at entry
x = patch('t48-d2r4l.s', 'x-d2r4l-e.s', 'patch_early')    # 4-stage activation ring
x = patch(x, 'x-d2r4l-ew.s', 'patch_wide48')
x = patch(x, 'x-d2r4l-ewb.s', 'patch_bar')
x = patch(x, 'x-r4-sp.s', 'patch_spro')                   # 4-stage ring with the final changes
x = patch(x, 'x-r4-spp.s', 'patch_post')
patch(x, 'x-r4-sps.s', 'patch_spre')
# diagnostics (wrong output by design)
for n, regs in (('a', '1 2 3 5'), ('b', '7 8 10 12'), ('c', '13 15 16 90'), ('d', '184 0 4 6')):  # generic vs specialized
    patch(ewbs, f'dump-{n}.s', 'patch_dump', *regs.split())
    patch(sp, f'dumps-{n}.s', 'patch_dump', *regs.split())
patch(sps, 'diag-nostore.s', 'diag_nostore')
print('built', sorted(p.name for p in root.glob('*.s')))
