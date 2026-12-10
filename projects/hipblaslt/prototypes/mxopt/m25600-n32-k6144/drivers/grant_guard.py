# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Enforce the explicit GPU grant by stopping only this task's labeled container."""
import datetime as dt,time,json,subprocess as sp,shutil
from pathlib import Path
C='rkayaith-aiter-custom-hipblaslt-image-proto-fullci-conv25600'
p=Path('results/gpu-grant-end.txt')
while True:
 end=dt.datetime.fromisoformat(p.read_text().strip())
 if dt.datetime.now(dt.timezone.utc)>=end-dt.timedelta(seconds=5):break
 state=json.loads(sp.check_output(['docker','inspect',C]))[0]
 if not state['State']['Running']:print('ALREADY_STOPPED',flush=True);raise SystemExit
 time.sleep(5)
state=json.loads(sp.check_output(['docker','inspect',C]))[0];assert state['Config']['Labels']['task']=='round8/conv25600'
if state['State']['Running']:sp.run(['docker','stop','--time','1',C],check=True)
record=dict(container=C,stopped=True,reason='GPU grant expiry',end=end.isoformat(),root_free_bytes=shutil.disk_usage('/').free)
Path('results/grant-expiry-stop.json').write_text(json.dumps(record,indent=2)+'\n');print('OWN_CONTAINER_STOPPED_AT_GRANT',flush=True)
