# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess as s,json,time
W=Path('/dev/shm/rkayaith-smalltile-20261209/workspace')
while 'GENERATION_DONE' not in (W/'results/round2-generate.log').read_text():time.sleep(5)
initial=json.loads((W/'results/round2-generation.json').read_text());dp=json.loads((W/'results/round2-dp-generation.json').read_text());(W/'results/round2-generation.json').write_text(json.dumps(initial+dp,indent=2)+'\n')
with (W/'results/round2-pad-all.log').open('w') as f:s.run(['docker','exec','rkayaith-aiter-custom-hipblaslt-image-proto-fullci-smalltile-cpu','/venv/bin/python','drivers/pad_round2.py'],stdout=f,stderr=s.STDOUT,check=True)
(W/'results/round2-padding-all-done').write_text('all generated accepted sources padded and rescanned\n');print('ROUND2_CPU_DONE',flush=True)
