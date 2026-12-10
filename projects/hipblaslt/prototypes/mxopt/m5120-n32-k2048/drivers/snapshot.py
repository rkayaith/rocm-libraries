# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
import json,shutil,subprocess as sp,sys
from pathlib import Path
W=Path(__file__).resolve().parents[1];R=W/'checkout';ref=sys.argv[1];dst=W/sys.argv[2];prefix='projects/hipblaslt/tensilelite/tensilelite';shutil.copytree(R/prefix,dst/prefix,dirs_exist_ok=True,ignore=shutil.ignore_patterns('__pycache__'))
files=sp.check_output(['git','diff','--name-only',ref,'HEAD','--',prefix],cwd=R,text=True).splitlines()
for f in files:
 p=dst/f;r=sp.run(['git','show',ref+':'+f],cwd=R,capture_output=True)
 if r.returncode:
  if p.exists():p.unlink()
 else:p.parent.mkdir(parents=True,exist_ok=True);p.write_bytes(r.stdout)
print('SNAPSHOT',ref,dst,len(files))
