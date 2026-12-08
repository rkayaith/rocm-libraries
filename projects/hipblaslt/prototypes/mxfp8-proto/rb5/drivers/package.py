# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Package the exact validated sources and text evidence in the task checkout."""
from pathlib import Path
import json,shutil,subprocess as sp
W=Path(__file__).resolve().parents[1];repo=W/'checkout';expected=repo.resolve();assert Path(sp.check_output(['git','-C',str(repo),'rev-parse','--show-toplevel'],text=True).strip())==expected
out=repo/'projects/hipblaslt/prototypes/mxfp8-proto/rb5';out.mkdir(parents=True,exist_ok=True)
files=[]
for directory in ['drivers','specs','results']:
 for p in (W/directory).rglob('*'):
  if not p.is_file() or p.is_symlink() or any(n in p.parts for n in ['__pycache__','cap','superseded-handoff']):continue
  if p.suffix not in ['.py','.sh','.json','.jsonl','.txt','.log','.s']:continue
  files.append(p)
for p in (W/'kernels').glob('*'):
 if not p.is_file():continue
 # Underscore labels identify every timed custom source. Hyphen aliases are obsolete handoff files.
 if p.suffix in ['.s','.diff','.json'] and ('-regen4_dtl' in p.name or any('-'+x in p.name for x in ['mfma_lds_interleave','coalesced_lds_reuse','cross_tile_lds_prefetch','k_loop_unroll4'])):files.append(p)
files.extend((W/'kernels/default').glob('*.disasm'))
files.extend(W/n for n in ['STATUS.md','RESOURCES.md','LARGEN-HANDOFF.md'] if (W/n).exists())
for p in files:
 dest=out/p.relative_to(W);dest.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,dest)
print('PACKAGED',len(files),str(out))
