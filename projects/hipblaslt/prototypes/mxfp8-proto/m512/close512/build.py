# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""close512 builder: build.py FINAL.s FINAL_P.s F44.s OUTDIR

FINAL.s / FINAL_P.s: m512/chain.py outputs final.s / final-p.s (t512 chain, plain / COL16_4R16
weights). F44.s: TensileLite (develop e20e1a01 + tensilelite-close512.diff) MT64x64x256
MIWaveTile [1,4] MIWaveGroup [4,1] DU256 PGR2 no-split kernel generated from f44.yaml.
Emits every timed close512 kernel; see README.md for the measured rows.
"""
from pathlib import Path
import re
import subprocess
import sys

final, final_p, f44, root = map(lambda p: Path(p).resolve(), sys.argv[1:5])
root.mkdir(parents=True, exist_ok=True)
P = Path(__file__).resolve().parent / 'patches'


def patch(src, name, script, *args):
    dst = root / name
    subprocess.run([sys.executable, str(P / (script + '.py')), str(src), str(dst), *args], check=True,
                   stdout=subprocess.DEVNULL)
    return dst


# Independent chain on the t512 kernel (preshuffled weights)
pw = patch(final_p, 'p-pw.s', 'patch_pw')                      # per-wave last arrival
pw4 = patch(final_p, 'p-pw4.s', 'patch_pw', 'x4')              # + permlane16_swap dwordx4 D store
sk = patch(pw4, 'p-pw4-sk.s', 'patch_pro2', 'sk')              # + F==3 StreamK split-init fast path
patch(sk, 'p-pw4-sk-dtv.s', 'patch_dtv')                      # DTV weights instead of the LDS ring (slower)
# Tried on the plain-layout kernel (no gain or slower)
p4 = patch(final, 'pw4.s', 'patch_pw', 'x4')
patch(final, 'pw.s', 'patch_pw')
for name, opts in (('pw4a', ['x4', 'agpr']), ('pw4l', ['x4', 'l2']), ('pw4al', ['x4', 'agpr', 'l2']),
                   ('pw4n', ['x4', 'nop7']), ('pw4i', ['x4', 'inter']), ('pw4ld1', ['x4', 'ld=sc1']),
                   ('pw4ld0', ['x4', 'ld=sc0']), ('pw4st1', ['x4', 'st=sc1'])):
    patch(final, name + '.s', 'patch_pw', *opts)
patch(final, 'fr4.s', 'patch_fr', 'x4')
patch(final, 'fr4a.s', 'patch_fr', 'x4', 'pollatomic')
patch(final, 'rs.s', 'patch_rs')
patch(final, 'rsa.s', 'patch_rs', 'pollatomic')
patch(p4, 'pw4-sk.s', 'patch_pro2', 'sk')
patch(p4, 'pw4-wgm.s', 'patch_pro2', 'wgm')
# FlyDSL route on f44
dtv = patch(f44, 'f44-dtv.s', 'patch_dtv44')                  # DTV preshuffled weights, 2 VGPR buffers
ls = patch(dtv, 'f44-dtv-ls.s', 'patch_lean44')                # + lean no-split store
patch(ls, 'f44-dtv-ls-pro.s', 'patch_pro44')                   # + power-of-two WGM fast path
for d, n in ((2, 3), (2, 4), (3, 4), (3, 5), (3, 6)):          # deeper DTV + B ring, no WAR barriers
    x = patch(f44, f'tmp-d{d}.s', 'patch_dtv44d', str(d), 'early')
    y = patch(x, f'tmp-d{d}n{n}.s', 'patch_ring44', str(n), 'nobar')
    patch(y, f'f44-d{d}n{n}-ls.s', 'patch_lean44')
for d in (2, 3):
    x = patch(f44, f'tmp-d{d}e.s', 'patch_dtv44d', str(d), 'end')
    patch(x, f'f44-d{d}e-ls.s', 'patch_lean44')
x = patch(f44, 'tmp-d3.s', 'patch_dtv44d', '3')
patch(x, 'f44-d3-ls.s', 'patch_lean44')
for t in root.glob('tmp-*.s'):
    t.unlink()
# Diagnostics (wrong output on purpose): weights / activations re-read from the same K slice
t = ls.read_text()
n = 0
def hot(m):
    global n
    n += 1
    return m.group(0) if n == 1 else '// DIAG hot DTV'
(root / 'diag-hotdtv.s').write_text(re.sub(r'^s_add_u32 s84, s84, 4096$', hot, t, flags=re.M))
n = 0
def hotb(m):
    global n
    n += 1
    return m.group(0) if n == 1 else '// DIAG hot B'
(root / 'diag-hotb.s').write_text(re.sub(r'^s_add_u32 s\[sgprSrdB\], s\[sgprSrdB\], 256(.*)$', hotb, t, flags=re.M))
