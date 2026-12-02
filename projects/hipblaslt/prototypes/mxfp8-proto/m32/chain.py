# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build the original T32 DU256 or DU512 assembly ladder: BASE.s OUTDIR [du256|du512]."""
from pathlib import Path
import subprocess
import sys

base, root = map(lambda p: Path(p).resolve(), sys.argv[1:3])
kind = sys.argv[3] if len(sys.argv) > 3 else 'du256'
assert kind in ('du256', 'du512'), kind
root.mkdir(parents=True, exist_ok=True)
scripts = Path(__file__).resolve().parents[2] / 'mxfp8-develop-chain'
tail = 'patch_tail2' if kind == 'du512' else 'patch_tail'

def patch(src, dst, script, *mode):
    subprocess.run([sys.executable, str(scripts / (script + '.py')), str(src), str(dst), *mode], check=True)
    return dst

(root / 'base.s').write_bytes(base.read_bytes())
patch(base, root / 'reduce.s', 'patch_reduce', 'reduce')
patch(base, root / 'early.s', tail, 'rtep')
x = patch(base, root / 'xcd-base.s', 'patch_xcd')
patch(x, root / 'xcd.s', tail, 'rtep')
p = patch(base, root / 'fast-base.s', 'patch_pro', 'fplcwg')
patch(p, root / 'fast.s', tail, 'rtep')
ring = patch(p, root / 'ring-base.s', 'patch_pgr512' if kind == 'du512' else 'patch_pgr', 'ring3')
patch(ring, root / 'ring.s', tail, 'rtep')
lean = patch(ring, root / ('ring-lean.s' if kind == 'du512' else 'lean.s'), tail, 'rtepk')
for mode in ('p', 'c', 'pc'):
    patch(lean, lean.with_name(lean.stem + '-' + mode + '.s'), 'patch_layouts', mode)
if kind == 'du512':
    # Keep the pre-ring DU512 stages emitted by the original builder as well.
    prelean = patch(p, root / 'lean.s', tail, 'rtepk')
    patch(prelean, root / 'lean-c.s', 'patch_layouts', 'c')
