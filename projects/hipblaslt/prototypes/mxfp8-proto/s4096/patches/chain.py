# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build the s4096 chain kernels (M=4096 N=32 K=1280) from the two generated base kernels.

Usage: chain.py OUTDIR [BASE_1WAVE.s] [BASE_2WAVE.s]
  BASE_1WAVE: TensileLite MT32x32x256 MI16x16x128 MIWaveTile [2,2], 1 wave, PGR2, NTA4 (../kernels/d256p2n4.s)
  BASE_2WAVE: same with MIWaveTile [1,2], MIWaveGroup [2,1] (2 waves; waves lift)   (../kernels/w2n4.s)
Writes OUTDIR/w1/*.s (1-wave chain) and OUTDIR/w2/*.s (2-wave FlyDSL-route chain).
"""
from pathlib import Path
import subprocess
import sys

here = Path(__file__).resolve().parent
out = Path(sys.argv[1]).resolve()
b1 = Path(sys.argv[2]) if len(sys.argv) > 2 else here.parent / 'kernels' / 'd256p2n4.s'
b2 = Path(sys.argv[3]) if len(sys.argv) > 3 else here.parent / 'kernels' / 'w2n4.s'
# m32 develop-chain scripts (patch_pro, patch_pgr, patch_layouts): prototypes/mxfp8-develop-chain on rkayaith/mxfp8-proto
dev = here.parents[2] / 'mxfp8-develop-chain'


def run(script, src, dst, mode):
    dst.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([sys.executable, str(script), str(src), str(dst), mode], check=True, stdout=subprocess.DEVNULL)
    return dst


w1 = out / 'w1'
fast = run(dev / 'patch_pro.py', b1, w1 / 'fast-base.s', 'fplcwg')        # prologue-trim
ring = run(dev / 'patch_pgr.py', fast, w1 / 'ring-base.s', 'ring3')       # lds-ring (3 stages)
lean = run(here / 'patch_tail_dp.py', ring, w1 / 'rb-rtw.s', 'rtw')       # lean-epilogue (whole tile)
run(dev / 'patch_layouts.py', lean, w1 / 'rb-rtw-p.s', 'p')                # AIHPBLAS-5998-preshuffle
hoist = run(here / 'patch_tail_dp.py', ring, w1 / 'rb-rtwh.s', 'rtwh')    # hoisted lean setup
run(dev / 'patch_layouts.py', hoist, w1 / 'rb-rtwh-p.s', 'p')
for neg in ('rtW', 'rtwN', 'rtWh', 'rtwhN'):                              # poison / rotated-accumulator controls
    run(here / 'patch_tail_dp.py', ring, w1 / f'rb-{neg}.s', neg)

w2 = out / 'w2'
for n in (2, 3, 4, 5, 6):
    run(here / 'patch_ring_w2.py', b2, w2 / f'ring{n}.s', f'ring{n}')
for mode in ('d1', 'd2', 'd3', 'd4', 'd5', 'd3l', 'd3lf', 'd3lfe', 'd3lfeh', 'd3lfehr', 'd3lfehra', 'd3lfehrab',
             'd3lfehi', 'd3lfehrm', 'd3lfehram',
             # controls: wrong K half, rotated accumulators, poisoned lean store, strict (trap) build, forced fallback
             'd3neg1', 'd3lN', 'd3W', 'd3lfehrabN', 'd3lfehrabF', 'd3lfehramg', 'd3lfehramW'):
    run(here / 'patch_dtv_w2.py', b2, w2 / f'{mode}.s', mode)
print('built', out)
