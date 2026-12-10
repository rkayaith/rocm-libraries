from pathlib import Path
import json,shutil,hashlib,sys
W=Path(__file__).resolve().parents[1];D=W/'checkout/projects/hipblaslt/prototypes/mxfp8-proto/repstep';D.mkdir(parents=True,exist_ok=True)
for name in ['drivers','patches','diffs']:
 shutil.copytree(W/name,D/name,dirs_exist_ok=True,ignore=shutil.ignore_patterns('__pycache__','*.pyc','rt-count.py'))
(D/'kernels').mkdir(exist_ok=True)
for mp in ['manifest.json','manifest-n128.json','manifest-n25600.json']+[p.name for p in (W/'specs').glob('manifest-removal-*.json')]:
 for r in json.loads((W/'specs'/mp).read_text()):
  paths={q['kernel_path'] for q in r['path_rows']}|{v['spec'].split(':')[1].removeprefix('/workspace/') for v in r['variants'] if v['label']!='prod'}
  for rel in paths:
   dst=D/rel;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(W/rel,dst)
shutil.copytree(W/'inputs/finalchk1/asmlab',D/'asmlab',dirs_exist_ok=True,ignore=shutil.ignore_patterns('__pycache__','*.pyc','*.so'))
for p in (W/'specs').glob('*'):
 if p.is_file():(D/'specs').mkdir(exist_ok=True);shutil.copy2(p,D/'specs'/p.name)
for task in ['plsinkeep','n128chain','finalchk1']:
 rs=json.loads((W/(task+'-manifest.json')).read_text());selected=[r for r in rs if r['shape'] in ['32_1280_4096','32_1280_8192','128_5120_1152','32_6144_25600']];paths=set()
 for r in selected:
  for q in r['path_rows']:
   if q['label']=='prod':continue
   paths.add(q['kernel_path'])
 source=W/'inputs'/task
 result=json.loads((source/'results.json').read_text())
 for r in result['shapes']:
  if r['shape'] not in {z['shape'] for z in selected}:continue
  paths.add(r['rows'][0]['kernel_url'].split('/'+task+'/',1)[1])
 for rel in paths:
  p=source/rel;dst=D/'inputs'/task/rel;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,dst)
 for rel in ['results.json','RESULTS.md','METHOD.md']:
  p=source/rel
  if p.exists():shutil.copy2(p,D/'inputs'/task/rel)
 shutil.copy2(W/(task+'-manifest.json'),D/(task+'-manifest.json'))
 for p in (source/'specs').glob('*source*'):
  if p.is_file() and p.stat().st_size<8*2**20:
   dst=D/'inputs'/task/'specs'/p.name;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,dst)
for q in json.loads((W/'n128chain-manifest.json').read_text())[0]['path_rows']:
 p=W/'inputs/n128raw'/('128_5120_1152-'+q['label']+'.s')
 if p.exists():dst=D/'inputs/n128raw'/p.name;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,dst)
if (W/'inputs/repstep-v1').exists():shutil.copytree(W/'inputs/repstep-v1',D/'inputs/repstep-v1',dirs_exist_ok=True)
if (W/'inputs/repstep-eafad7f0').exists():shutil.copytree(W/'inputs/repstep-eafad7f0',D/'inputs/repstep-eafad7f0',dirs_exist_ok=True)
shutil.copy2(W/'inputs/generator-0dc576dd.tar.gz',D/'inputs/generator-0dc576dd.tar.gz')
shutil.copytree(W/'kernels/generated/n128-pgr2',D/'kernels/generated/n128-pgr2',dirs_exist_ok=True)
# Retain accepted current evidence and first failed validation as a diagnostic only.
R=D/'results';R.mkdir(exist_ok=True)
for p in (W/'results').rglob('*'):
 rel=p.relative_to(W/'results')
 if not p.is_file() or 'build' in rel.parts or 'static-cache' in rel.parts or 'cap' in rel.parts:continue
 if p.suffix not in ['.json','.jsonl','.log','.txt','.dot','.s']:continue
 if 'raw-' in p.name or p.stat().st_size>8*2**20:continue
 dst=R/rel;dst.parent.mkdir(parents=True,exist_ok=True);shutil.copy2(p,dst)
shutil.copytree(W/'experiments/ring4-resource',D/'experiments/ring4-resource',dirs_exist_ok=True)
for name in ['RESOURCES.md','REPRODUCE.md','STATUS.md','RESULTS.md','results.json']:
 if (W/name).exists():shutil.copy2(W/name,D/name)
manifest=[dict(path=str(p.relative_to(D)),sha256=hashlib.sha256(p.read_bytes()).hexdigest()) for root in ['inputs','kernels','drivers','patches','asmlab','experiments'] for p in (D/root).rglob('*') if p.is_file()]
(D/'specs/source-provenance.json').write_text(json.dumps(dict(incoming=[dict(task=t,commit=c) for t,c in [('plsinkeep','9a28bfd43dae93fa648b5464765862e29392cd45'),('n128chain','eb147c62f34960c88eb3cf45dde4d42cf8d0bf7e'),('finalchk1','b0fea2c25563cf0ad5901f96691a0dd7f5037a05')]],generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',reviewed_parent_revision='eafad7f0fd15d6caf5130b3f538fe83a966cfd0a',source_rebuild='Hand-patched assembly on the exact frozen kernels; generated parent instructions retained. Source SHA256s and parent-to-child diffs identify every working-tree change.',files=manifest),indent=2)+'\n')
print(D)
