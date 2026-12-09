# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Run the two complete manifest batches strictly sequentially."""
from pathlib import Path
import subprocess,sys
W=Path(__file__).resolve().parents[1]
for name,tag in [('manifest.json','priority'),('small-manifest.json','small')]:
 with (W/f'results/batch-{tag}-final.log').open('w') as f:
  subprocess.run([sys.executable,str(W/'drivers/batch.py'),'specs/'+name],cwd=W,stdout=f,stderr=subprocess.STDOUT,check=True)
 print('COMPLETE',tag,flush=True)
print('FINAL_BATCHES_DONE',flush=True)
