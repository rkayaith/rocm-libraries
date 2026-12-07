# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Fetch unchanged casefix Python archives via a faster client, verifying original SHA256s."""
from pathlib import Path
import json,sys,hashlib,subprocess,concurrent.futures,urllib.parse
manifest=Path(sys.argv[1]);dest=Path(sys.argv[2]);dest.mkdir(parents=True,exist_ok=True)
records=json.loads(manifest.read_text())
def one(r):
 if r['name']=='torch':return None
 url=r['url'];name=urllib.parse.unquote(url.rsplit('/',1)[1]);p=dest/name
 expected=r['hashes']['sha256']
 if not p.exists() or hashlib.file_digest(p.open('rb'),'sha256').hexdigest()!=expected:
  subprocess.run(['curl','-fLsS','--retry','3','--max-time','600',url,'-o',str(p)],check=True)
 assert hashlib.file_digest(p.open('rb'),'sha256').hexdigest()==expected,p
 d=dict(name=r['name'],version=r['version'],url=url,archive=name,sha256=expected,bytes=p.stat().st_size);print(json.dumps(d),flush=True);return d
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as e:out=[r for r in e.map(one,records) if r]
(dest/'archives.json').write_text(json.dumps(out,indent=2)+'\n')
