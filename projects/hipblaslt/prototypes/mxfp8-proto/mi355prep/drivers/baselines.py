# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Capture fresh defaults and audit foreign activity before task C timing."""
from pathlib import Path
# Reuse the exact task-adapted casefix disk/activity gate and owned invocation.
p=Path(__file__).with_name('batch.py');exec(compile(p.read_text().split('for r in rows:')[0],str(p),'exec'))
wait_idle();ret,ss=invoke(['python','drivers/config_rows.py'],{},'results/config-rows.log');assert ret==0
for r in rows:
 disk();wait_idle();cap='results/cap/hipbmm-'+r['shape']
 if sp.run(['docker','exec',C,'test','-d',cap+'/caps']).returncode:
  ret,ss=invoke(['bash','patches/capture.sh',cap,'hipbmm'],dict(ASMLAB_T=r['N'],ASMLAB_H1=r['K'],ASMLAB_H2=r['M']),f"results/capture-{r['shape']}.log");assert ret==0,r['shape']
 print('DEFAULT_CAPTURED',r['shape'],flush=True)
print('BASELINES_DONE',len(rows),flush=True)
