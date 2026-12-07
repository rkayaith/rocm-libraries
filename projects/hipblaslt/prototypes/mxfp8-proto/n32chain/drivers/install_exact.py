# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,subprocess,urllib.parse,time
D=Path('/dev/shm/rkayaith-n32chain-python-archives');W=Path('/workspace')
rs=json.loads(Path('/prototypes/round8/casefix/specs/python-packages.json').read_text());paths=[]
for r in rs:
 if r['name']=='torch':continue
 p=D/urllib.parse.unquote(r['url'].rsplit('/',1)[1])
 while not p.exists():time.sleep(5)
 assert hashlib.file_digest(p.open('rb'),'sha256').hexdigest()==r['hashes']['sha256'],p
 paths.append(str(p))
for n,h in [('joblib-1.6.0-py3-none-any.whl','3dbbf9f6e4b592a2357b854608e980fe6390d131d7a82f011a377ef2ebef7aba'),('cloudpickle-3.1.3-py3-none-any.whl','1654f4f18e416447210a63c5c25a135d65a292156aa5fa519dfa4baf7726dddb')]:
 p=D/n
 while not p.exists():time.sleep(5)
 assert hashlib.file_digest(p.open('rb'),'sha256').hexdigest()==h,p
 paths.append(str(p))
subprocess.run(['python','-m','pip','install','--no-cache-dir','--no-deps','--no-build-isolation','--no-index','--report','results/exact-python-install.json',*paths],check=True)
subprocess.run(['python','patches/repoint_rocm_packages.py'],check=True)
for n in ['smoke_torch','smoke_aiter']:subprocess.run(['python','patches/'+n+'.py'],check=True)
print('EXACT_ENV_READY',flush=True)
