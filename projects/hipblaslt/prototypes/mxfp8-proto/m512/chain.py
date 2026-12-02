# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""In-progress T512 develop DU128 chain: BASE.s OUTDIR. Does not claim runtime validation."""
from pathlib import Path
import subprocess
import sys
base, root = map(lambda p: Path(p).resolve(), sys.argv[1:3])
root.mkdir(parents=True, exist_ok=True)
scripts = Path(__file__).resolve().parent / 'patches'
def patch(src, dst, script, *args):
    subprocess.run([sys.executable, str(scripts / (script + '.py')), str(src), str(dst), *args], check=True)
    return dst
(root / 'base.s').write_bytes(base.read_bytes())
ring = patch(base, root / 'ring.s', 'patch_ring_dev', '4', '3', 'nobar')
patch(base, root / 'last-arrival.s', 'patch_lastarrival', 'store-first')
patch(ring, root / 'ring-last-arrival.s', 'patch_lastarrival', 'store-first')
patch(base, root / 'scale-fetch.s', 'patch_scalefetch')
patch(base, root / 'uso.s', 'patch_uso')
