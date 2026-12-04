"""Verify the actual derived runtime code objects also have zero gfx950 sites."""
import hashlib,importlib.util,json,shutil,tempfile
from pathlib import Path
W=Path('/workspace');assert shutil.disk_usage('/').free>=100*2**30
s=importlib.util.spec_from_file_location('hazscan',W/'patches/hazscan.py');h=importlib.util.module_from_spec(s);s.loader.exec_module(h)
rows=[]
for e in json.loads((W/'specs/hazard-audit.json').read_text()):
 if 'fixed' not in e:continue
 objects=list((W/'results/build').glob(Path(e['fixed']).stem+'.*.hsaco'));assert objects,e['fixed']
 for obj in objects:
  with tempfile.TemporaryDirectory(dir=W/'fixed') as td:
   old=tempfile.tempdir;tempfile.tempdir=td
   try:r=h.scan(obj)
   finally:tempfile.tempdir=old
  assert r['sites']==0 and r['pk_f32_invalid_opsel']==0,r
  rows.append(dict(fixed_sha256=e['fixed_sha256'],binary=str(obj),binary_sha256=hashlib.sha256(obj.read_bytes()).hexdigest(),sites=r['sites'],warnings=r['warnings']))
(W/'results/fixed-binary-scans.json').write_text(json.dumps(rows,indent=2)+'\n');print('Zero-site runtime code objects:',len(rows))
