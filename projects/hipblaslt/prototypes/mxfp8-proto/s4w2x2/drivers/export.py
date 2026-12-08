from pathlib import Path
import shutil,json,sys
w=Path(__file__).resolve().parents[1];dest=Path(sys.argv[1]);dest.mkdir(parents=True,exist_ok=True)
def copy(rel):
 p=w/rel;q=dest/rel;q.parent.mkdir(parents=True,exist_ok=True);shutil.copyfile(p,q)
ignore=shutil.ignore_patterns('__pycache__','*.pyc','*.bin','*.elf','build','cap')
for n in ['patches','asmlab']:
 shutil.copytree(w/n,dest/n,dirs_exist_ok=True,ignore=ignore)
for p in (w/'drivers').glob('*'):
 if p.is_file() and not any(x in p.name for x in ['large','pgr1','static','generate.py']):copy(p.relative_to(w))
for n in ['complete-manifest.json','n32-manifest.json','source-lineage.json','generator-source-audit.json','m1152n32k5120-config.json','m1792n32k5120-config.json']:copy(Path('specs')/n)
# Task 1 assembly sources and immediate-parent diffs; large task scratch remains outside this export.
needed=set()
for mf in ['n32-manifest.json','complete-manifest.json']:
 for r in json.loads((w/'specs'/mf).read_text()):
  for v in r['variants']:
   src=v['spec'].split('=',1)[1].split(':')[1]
   if src.startswith('/workspace/kernels/'):needed.add(Path(src[len('/workspace/'):]))
for r in json.loads((w/'specs/source-lineage.json').read_text()):
 needed.update(Path(r[k]) for k in ['parent','output'])
for rel in needed:copy(rel)
for n in ['lineage','default']:
 for p in (w/'kernels'/n).rglob('*'):
  if p.is_file() and '25600' not in str(p):copy(p.relative_to(w))
for p in (w/'kernels/generated').rglob('*'):
 if p.is_file() and ('m1152n32' in str(p) or 'm1792n32' in str(p)) and p.suffix not in ['.elf','.bin']:copy(p.relative_to(w))
for mf in ['n32-manifest.json','complete-manifest.json']:
 for r in json.loads((w/'specs'/mf).read_text()):
  for v in r['variants']:
   src=v['spec'].split('=',1)[1].split(':')[1]
   if src.startswith('/prototypes/'):copy(Path('transfer/prototypes')/src[len('/prototypes/'):])
for p in (w/'results').rglob('*'):
 if not p.is_file() or p.suffix in ['.bin','.elf']:continue
 name=p.name
 if ('s4w2x2-complete-' in name or name in ['aiter-source-check.json','source-preflight.json','import-provenance.json','resources.json','batch-complete.log','final-gpu-processes.json','delivery-audit.json','capture-32_5120_1792.log','capture-32_5120_1152.log'] or name.startswith('fix-')):copy(p.relative_to(w))
for n in ['STATUS.md','RESULTS.md','results.json']:
 if (w/n).exists():copy(n)
print('EXPORTED',dest)
