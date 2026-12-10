# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Select from the completed owned screen, then run one final full chain."""
from pathlib import Path
import json,statistics as st,time,subprocess as sp,hashlib,os
while Path('/proc/3953815').exists():time.sleep(3)
runs=[json.loads(Path(f'results/round2-bank-spacing-screen-long-r{i}.json').read_text()) for i in [1,2,3]]
gaps={n:st.median(r['timing'][f'bank{n}']['median_us']-r['timing']['hand']['median_us'] for r in runs) for n in [12,18,16]}
n=min(gaps,key=gaps.get);variant=f'bank{n}';print('SELECTED',variant,gaps,flush=True)
Path('results/round2-selected-spacing.json').write_text(json.dumps(dict(variant=variant,screen_gaps_us=gaps),indent=2)+'\n')
r=json.loads(Path('specs/round2-final-native-banks.json').read_text())[0];r['id']='round2-final-spacing';r['variants']=[v for v in r['variants'] if v['label']=='prod' or (v['label'].startswith('g') and v['label'][1:].split('_')[0].isdigit()) or (v['label'].startswith('h') and v['label'][1:].isdigit())]
for v in r['variants']:
 if v['label'].startswith('g'):
  v['spec']=v['spec'].replace('generated-round2-bank16',f'generated-round2-{variant}')
  p=v['spec'].split(':')[1].replace('/workspace/','');v['sha256']=hashlib.sha256(Path(p).read_bytes()).hexdigest()
Path('specs/round2-final-spacing.json').write_text(json.dumps([r],indent=2)+'\n')
sp.run(['python3','drivers/batch.py','specs/round2-final-spacing.json'],check=True)
p=Path('drivers/features_batch.py');p.write_text(p.read_text().replace('generated-round2-lrbase',f'generated-round2-{variant}'))
r=json.loads(Path('specs/round2-fallback-mapping.json').read_text())
for v in r[0]['variants']:
 if v['label']!='prod':
  v['spec']=v['spec'].replace('generated-round2-lrbase',f'generated-round2-{variant}');v['sha256']=hashlib.sha256(Path(v['spec'].split(':')[1].replace('/workspace/','')).read_bytes()).hexdigest()
Path('specs/round2-fallback-mapping.json').write_text(json.dumps(r,indent=2)+'\n')
sp.run(['python3','drivers/batch.py','specs/round2-fallback-mapping.json'],env=dict(os.environ,VALIDATE_ONLY='1'),check=True)
sp.run(['python3','drivers/features_batch.py'],check=True)
sp.run(['python3','drivers/cleanup.py'],check=True)
