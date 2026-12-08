# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Wait for the mandatory disk floor, then resume cached complete-chain work within the reservation."""
from pathlib import Path
from datetime import datetime,timezone
import time,shutil,subprocess
w=Path(__file__).resolve().parents[1]
deadline=datetime(2026,12,8,23,10,tzinfo=timezone.utc)
with (w/'results/disk-watch.log').open('a') as log:
 while datetime.now(timezone.utc)<deadline:
  free=shutil.disk_usage('/').free
  log.write(f'{datetime.now(timezone.utc).isoformat()} root_free={free}\n');log.flush()
  if free < 51*2**30:
   time.sleep(30);continue
  with (w/'results/batch-complete.log').open('w') as f:
   p=subprocess.run(['python3',str(w/'drivers/batch.py'),'specs/complete-manifest.json'],stdout=f,stderr=subprocess.STDOUT,cwd=w)
  if p.returncode==0:
   log.write('COMPLETE_CHAIN_DONE\n');break
  if 'root below 50 GiB' not in (w/'results/batch-complete.log').read_text():
   log.write('COMPLETE_CHAIN_VALIDATION_OR_RUN_FAILURE\n');break
 else:log.write('RESERVATION_DEADLINE_NO_COMPLETE_CHAIN\n')
