#!/usr/bin/env python3
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""n2048 builder: build.py PROD.s F128.s OUTDIR

PROD.s: develop e20e1a01 TensileLite MT96x128x128 (cfg/prod.yaml; the M=1152 N=2048 K=5120 production record).
F128.s: develop e20e1a01 TensileLite MT128x96x256 MIWaveTile [2,6] WaveGroup [4,1] (cfg/f128.yaml, DU256 variant).
Emits every timed n2048 kernel (chain A on PROD, chain B on F128) plus the layout negative controls.
"""
from pathlib import Path
import shutil, subprocess, sys

prod, f128, root = (Path(a).resolve() for a in sys.argv[1:4])
root.mkdir(parents=True, exist_ok=True)
P = Path(__file__).resolve().parent


def patch(src, name, script, *args):
    dst = root / name
    subprocess.run([sys.executable, str(P / (script + '.py')), str(src), str(dst), *args], check=True,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    return dst


shutil.copy(prod, root / 'prod.s'); shutil.copy(f128, root / 'f128x256.s')
# chain A (production decomposition)
for n, d in ((2, 2), (3, 2), (3, 3), (4, 3), (4, 4)):
    patch(prod, f'r{n}{d}.s', 'patch_ring96', str(n), str(d))       # lds-ring (N stages, distance D); r22 = scale move only
patch(root / 'r33.s', 'r33l.s', 'patch_lean96')                      # lean-epilogue
patch(root / 'r33.s', 'r33lil.s', 'patch_lean96', 'il')              # negative: wrong wave/column mapping
# chain B (FlyDSL decomposition)
dtv = patch(f128, 'b-dtv.s', 'patch_dtv128')                         # preshuffle-to-registers
patch(f128, 'b-dtvil.s', 'patch_dtv128', 'il')                       # negative: wrong row-group mapping
sp = patch(dtv, 'b-dtv-sp.s', 'patch_spread', '1')                   # loads spread between MFMAs
patch(dtv, 'b-dtv-sp2.s', 'patch_spread', '2')
patch(sp, 'b-sp-l.s', 'patch_lean96', 't128')                        # lean-epilogue
patch(sp, 'b-sp-x4.s', 'patch_lean96', 't128', 'x4')                 # wide-output-store
print('built', sorted(p.name for p in root.glob('*.s')))
