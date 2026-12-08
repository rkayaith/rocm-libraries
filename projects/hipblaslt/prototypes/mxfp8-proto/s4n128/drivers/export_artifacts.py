# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,shutil,difflib,hashlib
w=Path('/workspace');out=w/'export';out.mkdir(exist_ok=True)
def cp(p,rel=None):
 q=out/(rel or p.relative_to(w));q.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,q)
for dn in ['drivers','patches','asmlab','specs','results','kernels']:
 for p in (w/dn).rglob('*'):
  if not p.is_file() or '__pycache__' in p.parts or 'cap' in p.parts or p.suffix in ['.so','.o','.bin','.elf','.pt','.pkl'] or 'generator' in p.parts:continue
  cp(p)
r=json.loads((w/'specs/status-manifest.json').read_text())[0];lineage=json.loads((w/'results/port-lineage.json').read_text());fixed=Path(lineage[0]['source']);original=Path(lineage[0]['parent_source'])
lineage[0]['diff']=str(w/'kernels/four-wave/f2_generated.diff');Path(lineage[0]['diff']).write_text(''.join(difflib.unified_diff(original.read_text().splitlines(True),fixed.read_text().splitlines(True),fromfile=str(original),tofile=str(fixed))))
lineage[1]['parent_source']=str(fixed);lineage[1]['parent_sha256']=hashlib.sha256(fixed.read_bytes()).hexdigest();Path(lineage[1]['diff']).write_text(''.join(difflib.unified_diff(fixed.read_text().splitlines(True),Path(lineage[1]['source']).read_text().splitlines(True),fromfile=str(fixed),tofile=lineage[1]['source'])))
(w/'results/port-lineage.json').write_text(json.dumps(lineage,indent=2)+'\n');cp(w/'results/port-lineage.json')
for row in lineage:
 cp(Path(row['diff']))
for v in r['variants']:
 src=v['spec'].split('=',1)[1].split(':')[1]
 if src.startswith('/prototypes/'):
  p=Path(src);assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256'];cp(p,Path('kernels/current')/p.name)
# Archive capture metadata and launch words, without the 580 MiB bundled libraries/input copies.
for v in r['variants']:
 if 'cap=' not in v['spec']:continue
 p=Path(v['spec'].split('cap=')[1]);dst=out/'capture-metadata'/p.name
 for q in p.rglob('*'):
  if q.is_file() and (q.suffix=='.json' or q.name=='kernarg.bin'):
   z=dst/q.relative_to(p);z.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(q,z)
print('EXPORTED',sum(p.stat().st_size for p in out.rglob('*') if p.is_file()))
