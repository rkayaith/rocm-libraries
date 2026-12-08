# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import shutil,json,hashlib
w=Path(__file__).resolve().parents[1];b=w.parent;g=b/'mi355gen';s=b/'s4w2x2'
for n in ['patches','asmlab','generator']:
 shutil.copytree(g/n,w/n,dirs_exist_ok=True,ignore=shutil.ignore_patterns('__pycache__','*.so','*.pyc'))
for n in ['install_environment.py']:
 shutil.copyfile(b/'mi355prep/drivers'/n,w/'drivers'/n)
for n in ['full-ci-file-manifest.json','python-packages.json','aiter-source-reference-hashes.json','generator-source-audit.json']:
 shutil.copyfile((g/'specs'/n) if (g/'specs'/n).exists() else (b/'mi355prep/specs'/n),w/'specs'/n)
for n in ['generate_largen.py','build_large.sh','static.py']:
 shutil.copyfile(s/'drivers'/n,w/'drivers'/n)
f=w/'drivers/build_large.sh';t=f.read_text().replace('2x4 4x2','2x2 2x4 4x2');f.write_text(t)
f=w/'drivers/batch.py';t=(g/'drivers/batch.py').read_text().replace('mi355gen','s4large').replace('0000:e5:00.0','0000:f5:00.0').replace("'-g','6'","'-g','7'").replace("RT_BUS='e5'","RT_BUS='f5'");f.write_text(t)
r=json.loads((s/'specs/large-manifest.json').read_text())[0];r['id']='s4large';r['variants']=r['variants'][:4]
for v in r['variants']:
 if v['label']=='prod':continue
 rel=v['spec'].split(':')[1][len('/prototypes/'):];p=w/'transfer/prototypes'/rel;p.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(g/'transfer/prototypes'/rel,p);assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256']
for wave in ['2x2','2x4','4x2']:
 for stage in ['base-fixed','lean-fixed','alpha']:
  name=f'w{wave}-{stage}';label=name.replace('-','_');r['variants'].append(dict(label=label,spec=f'{label}=plain:/workspace/kernels/big/generated/{name}.s:3200:8196:block={256 if wave=="2x2" else 512},info0=0,nosk=1'))
(w/'specs/manifest.json').write_text(json.dumps([r],indent=2)+'\n')
print('PREPARED',len(r['variants']))
