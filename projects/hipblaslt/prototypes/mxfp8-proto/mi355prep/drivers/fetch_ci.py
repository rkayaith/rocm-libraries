# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Populate the pinned full CI installation using verified public artifacts."""
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path
import hashlib,json,urllib.request,shutil,sys,time
W=Path('/workspace');D=Path('/venv/ci-archives');D.mkdir(exist_ok=True)
records=json.loads((W/'specs/full-ci-download-checksums.json').read_text())
def fetch(r):
 p=D/r['name']
 for attempt in range(3):
  try:
   if not p.exists() or p.stat().st_size!=r['size_bytes']:
    with urllib.request.urlopen(r['url'],timeout=120) as src,p.open('wb') as dst:shutil.copyfileobj(src,dst)
   with p.open('rb') as f:assert hashlib.file_digest(f,'sha256').hexdigest()==r['sha256'],p
   print('VERIFIED',r['name'],flush=True);return p
  except Exception:
   if attempt==2:raise
   time.sleep(1)
with ThreadPoolExecutor(max_workers=8) as pool:paths=list(pool.map(fetch,records))
sys.path.insert(0,'/env/therock-tools');from _therock_utils.artifacts import ArtifactPopulator
P=Path('/dev/shm/rkayaith-mi355prep-20261207/rocm')
ArtifactPopulator(output_path=P,flatten=True)(*paths)
print('FULL_CI_POPULATED',len(paths),flush=True)
