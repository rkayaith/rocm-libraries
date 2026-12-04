# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Start the frozen low-N tail only after the capped remeasurement stage finishes."""
import os,time,json,subprocess as sp,sys
from pathlib import Path
W=Path(__file__).resolve().parents[1]
while True:
 try:os.kill(3619454,0)
 except ProcessLookupError:break
 time.sleep(2)
rs=json.loads((W/'specs/manifest.json').read_text())
for r in rs:
 if r['N']<=32:continue
 for i in (1,2,3):
  h=json.loads((W/f"results/r{i}-{r['shape']}.json").read_text());g=json.loads((W/f"results/idle/r{i}-{r['shape']}-gate.json").read_text());assert g['pass_']
  if h['telemetry']['power_w']['max']>=950:
   a=h['argv'];assert '--num' in a and int(a[a.index('--num')+1])>=150,(r['shape'],'capped stage incomplete')
with open(W/'results/batch-low.log','a') as log:sp.run([sys.executable,str(W/'patches/bench.py'),*[r['shape'] for r in rs if r['N']<=32]],stdout=log,stderr=sp.STDOUT,check=True)
print('LOW DONE',flush=True)
