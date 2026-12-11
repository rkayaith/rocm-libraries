# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import subprocess,shutil
W=Path(__file__).resolve().parents[1];C=W/'checkout';out=W/'baseline-source'
for p in (C/'projects/hipblaslt/tensilelite/tensilelite').rglob('*.py'):
 q=out/p.relative_to(C);q.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,q)
for name in subprocess.check_output(['git','-C',str(C),'diff','--name-only','mxopt-v6'],text=True).splitlines():
 p=out/name
 if not name.endswith('.py'):continue
 r=subprocess.run(['git','-C',str(C),'show','mxopt-v6:'+name],capture_output=True)
 if r.returncode==0:p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(r.stdout)
 elif p.exists():p.unlink()
print('BASELINE_SOURCE_READY')
