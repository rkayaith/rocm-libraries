# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Reconstruct exact executable chain bytes from frozen inputs and recorded diffs."""
from pathlib import Path
import json,hashlib,subprocess as sp,shutil,sys
W=Path(__file__).resolve().parents[1];out=Path(sys.argv[1]).resolve();assert out!=W
for r in json.loads((W/'specs/current-lineage.json').read_text()):
 dst=out/r['output'];dst.parent.mkdir(parents=True,exist_ok=True)
 if r.get('frozen_path'):
  src=W/r['frozen_path'];diff=W/r['diff_from_frozen'];assert hashlib.sha256(src.read_bytes()).hexdigest()==r['origin_sha256']
 elif r.get('parent'):
  src=out/r['parent'];diff=W/r['diff'];assert hashlib.sha256(src.read_bytes()).hexdigest()==r['parent_sha256']
 else:
  # Production disassembly is the exact audited artifact; the shipped HSACO is separately identified.
  src=W/r['output'];diff=None
 if diff and diff.stat().st_size:sp.run(['patch','--batch','--silent','--output',str(dst),str(src),str(diff)],check=True)
 else:shutil.copy2(src,dst)
 assert hashlib.sha256(dst.read_bytes()).hexdigest()==r['output_sha256'],r['output']
print('RECONSTRUCTED',out)
