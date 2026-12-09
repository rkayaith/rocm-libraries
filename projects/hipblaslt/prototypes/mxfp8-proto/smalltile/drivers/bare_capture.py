# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Read capture metadata without importing Torch, HIP or allocating device memory."""
from pathlib import Path
from types import SimpleNamespace
import json,struct

def loadcap(path):
 p=Path(path);roles=json.loads((p/'roles.json').read_text());y=roles['Y']['ptr'];chosen=None
 for cap in sorted((p/'caps').iterdir(),key=lambda q:int(q.name)):
  ka=(cap/'kernarg.bin').read_bytes();words=struct.unpack_from(f'<{len(ka)//8}Q',ka)
  if any(y<=w<y+roles['Y']['nbytes'] for w in words):chosen=cap
 assert chosen;meta=json.loads((chosen/'meta.json').read_text());co=Path(meta['code_object']);elfs=list((p/'co').glob(co.stem+'*.gfx950.elf'))
 if not elfs:elfs=list((p/'co').glob('*.gfx950.elf'))
 assert len(elfs)==1,elfs
 return SimpleNamespace(meta=meta,elf=elfs[0])
