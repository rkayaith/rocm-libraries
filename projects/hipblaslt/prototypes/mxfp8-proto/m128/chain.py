# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build the original four-wave T128 chain: BASE.s OUTDIR [ring-mode, default 3p2i]."""
from pathlib import Path
import subprocess
import sys
base, root = map(lambda p: Path(p).resolve(), sys.argv[1:3])
mode = sys.argv[3] if len(sys.argv) > 3 else '3p2i'
root.mkdir(parents=True, exist_ok=True)
repo = Path(__file__).resolve().parents[5]
scripts = repo / 'projects/hipblaslt/tensilelite/prototypes/mxfp8-t128'
def patch(src, name, script, *flags):
    dst = root / (name + '.s')
    subprocess.run([sys.executable, str(scripts / (script + '.py')), str(src), str(dst), *flags], check=True)
    return dst
ring = patch(base, 'ring', 'ring', mode)
fast = patch(ring, 'f', 'fastpro', 'xml')
parallel = patch(fast, 'fp', 'reduce', 'preduce')
lean = patch(parallel, 'lean', 'lean')
perwave = patch(lean, 'rw', 'reducew')
end = patch(perwave, 'ek', 'earlyk')
patch(perwave, 'ekneg', 'earlyk', 'neg_drop')
p = patch(end, 'ek-p', 'preshuffle')
patch(end, 'ek-c', 'compact')
patch(p, 'ek-pc', 'compact')
# close128 follow-up stages (rows 13-18 of round5/close128): FlyDSL-style fast prologue, XCD-local split
# placement (launch grid 160), FlyDSL partial-exchange cache policy, refill/MFMA interleave.
c128 = Path(__file__).resolve().parent / 'close128'
def c128patch(src, name, script, *flags):
    dst = root / (name + '.s')
    subprocess.run([sys.executable, str(c128 / (script + '.py')), str(src), str(dst), *flags], check=True)
    return dst
if mode in ('3p2i', '4p3i'):
    c128patch(p, 'c128-fpe', 'c128_fastpro')                     # row 13 (3p2i): early issue only
    c128patch(p, 'c128-fpe-neg', 'c128_fastpro', 'neg')
    c128patch(p, 'c128-fpe-strict', 'c128_fastpro', 'strict')
    c128patch(p, 'c128-fpf', 'c128_fastpro', 'full')             # row 14: full fast prologue
    c128patch(p, 'c128-fpf-strict', 'c128_fastpro', 'full+strict')
    c128patch(p, 'c128-fpf-neg', 'c128_fastpro', 'full+neg')
    x = c128patch(p, 'c128-x', 'c128_fastpro', 'full+xcd')       # row 15: grid 160
    xs = c128patch(p, 'c128-x-strict', 'c128_fastpro', 'full+xcd+strict')
    xn = c128patch(p, 'c128-x-neg', 'c128_fastpro', 'full+xcd+neg')
    xp = c128patch(x, 'c128-xp', 'c128_plain')                   # row 16 (final); 4p3i: row 17
    c128patch(xs, 'c128-xp-strict', 'c128_plain')
    c128patch(xn, 'c128-xp-neg', 'c128_plain')
    c128patch(x, 'c128-xpk', 'c128_plain', 'keepatomic')
    c128patch(xp, 'c128-xpi', 'c128_ilv')                        # row 18 (3p2i)
    c128patch(xp, 'c128-xpi-sl', 'c128_ilv', 'scaleslast')
    c128patch(c128patch(xn, 'c128-xpn', 'c128_plain'), 'c128-xpi-neg', 'c128_ilv')
