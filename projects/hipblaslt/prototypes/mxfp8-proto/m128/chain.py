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
