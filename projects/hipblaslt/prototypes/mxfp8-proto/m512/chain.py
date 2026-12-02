# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""T512 develop DU128 chain builder: chain.py BASE.s OUTDIR.

BASE.s is the develop TensileLite MT128x64x128 kernel generated from dev128.yaml (bitwise-equal
output to the develop production T512 kernel). Emits every chain row and the two diagnostics;
see README.md for the measured numbers.
"""
from pathlib import Path
import re
import subprocess
import sys

base, root = map(lambda p: Path(p).resolve(), sys.argv[1:3])
root.mkdir(parents=True, exist_ok=True)
scripts = Path(__file__).resolve().parent / 'patches'


def patch(src, dst, script, *args):
    subprocess.run([sys.executable, str(scripts / (script + '.py')), str(src), str(dst), *args], check=True)
    return dst


b = root / 'base.s'
b.write_bytes(base.read_bytes())
ring = patch(b, root / 'ring.s', 'patch_ring_dev', '4', '3', 'nobar')                 # row: 4-stage ring
patch(ring, root / 'ring-last-arrival.s', 'patch_lastarrival', 'store-first')           # row: last arrival
patch(ring, root / 'ring-early.s', 'patch_lastarrival', 'early')                         # row: early partial exchange
patch(ring, root / 'ring-early-lean.s', 'patch_lastarrival', 'early-lean')               # row: lean epilogue
pro = patch(b, root / 'prologue.s', 'patch_prologue')
pro_ring = patch(pro, root / 'prologue-ring.s', 'patch_ring_dev', '4', '3', 'nobar')
final = patch(pro_ring, root / 'final.s', 'patch_lastarrival', 'early-lean')            # row: prologue trims
p = patch(final, root / 'final-p.s', 'patch_preshuffle_dev')                             # row: preshuffled weights
patch(final, root / 'final-c.s', 'patch_compact_dev')                                   # compact scales alone
patch(p, root / 'final-pc.s', 'patch_compact_dev')                                      # row: + compact scales
# Diagnostics (wrong output on purpose): owners skip the StreamK fixup.
pat = re.compile(r'^s_cbranch_scc1 label_SK_Store {22}// Branch if started and finished tile.*$', re.M)
for src, name in ((b, 'diag-nofix.s'), (ring, 'diag-ring-nofix.s')):
    text, n = pat.subn('s_branch label_SK_Store  // DIAG: skip fixup (wrong result)', src.read_text())
    assert n == 1, (src, n)
    (root / name).write_text(text)
