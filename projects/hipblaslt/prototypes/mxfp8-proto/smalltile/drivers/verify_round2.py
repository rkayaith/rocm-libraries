# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Check published selection, launch parallelism, source identity and full gates."""
from pathlib import Path
import json,hashlib,collections
W=Path(__file__).resolve().parents[1]
counts=[]
for p in (W/'incoming/gpu5/results').glob('r2-*-selection.json'):
 s=json.loads(p.read_text());M,N,K=s['shape'];tag=f'r2-{M}_{N}_{K}';B=p.parent
 files=sorted(B.glob(tag+'-long-r[1-6].json')) or sorted(B.glob(tag+'-std-r[1-6].json'))
 assert len(files) in [3,6],(tag,len(files))
 primary=[c for c in s['selected'] if c['id'] in s['primary_ids']]
 assert all(n==3 for n in collections.Counter(tuple(c['tile']) for c in primary).values())
 seen=set()
 for c in primary:
  if K==5120:continue
  spec=next(v['spec'] for v in json.loads((W/'incoming/gpu5/specs'/f'{tag}-finalists.json').read_text())[0]['variants'] if v['label']==c['id'])
  key=c['source_sha256'],spec.split('=',1)[1];assert key not in seen;seen.add(key)
 for f in files:
  r=json.loads(f.read_text());gate=json.loads(f.with_name(f.stem+'-gate.json').read_text());assert gate['pass_']
  comps=next(x for x in json.loads((W/'specs/comparators.json').read_text()) if [x['M'],x['N'],x['K']]==[M,N,K])
  for v in comps['variants']:
   assert r['variants'][v['label']]['source_sha256']==v['sha256']==hashlib.sha256((W/v['kernel_path']).read_bytes()).hexdigest()
  for c in s['selected']:
   label=c['id'];v=r['variants'][label];check=r['check'][label]
   assert check['ok'] and check['deterministic'] and check['repeat']>=20 and check['stress_launches']>=300 and check['stress_mismatches']==0
   assert v['source_sha256']==c['source_sha256']==hashlib.sha256((W/c['source']).read_bytes()).hexdigest()
   assert c['remaining_unmatched']==0 and r['slot_check'][label]['rotation_MiB']>=400
   if K==5120 or c.get('legacy_grid'):continue
   a,b=c['tile'];tiles=((M+a-1)//a)*((N+b-1)//b);mode=c['launch_mode'];patch=v['reconstructed']['argument_patches']
   assert v['grid']==(256 if mode=='SK256' else tiles)
   if mode=='DP-SK':assert patch['skGrid']==tiles and patch['skTiles']==tiles and patch['SKItersPerWG']==patch['ItersPerTile'] and patch['kernel info0']==0
   if mode=='DP-NOSK':assert patch['kernel info0']==1
 for mode in ['head','tail','negative']:
  r=json.loads((B/'validation'/f'{tag}-{mode}.json').read_text());assert r['validation_pass']
  for c in s['selected']:assert r['variants'][c['id']]['source_sha256']==c['source_sha256']
 if K!=5120:
  screen=json.loads((B/f'{tag}-screen-summary.json').read_text());times=s['screen_us'];bytile=collections.defaultdict(list)
  argv={}
  for probe in screen['screen']:
   if probe.get('data'):
    for arg in probe['data']['argv']:
     if '=plain:' in arg:argv[arg.split('=',1)[0]]=arg.split('=',1)[1]
  for c in screen['jobs']:
   if c['id'] in times:bytile[tuple(c['tile'])].append(c)
  for tile,xs in bytile.items():
   unique={}
   for c in sorted(xs,key=lambda c:times[c['id']]):unique.setdefault((c['source_sha256'],argv[c['id']]),c['id'])
   assert set(list(unique.values())[:3])=={c['id'] for c in primary if tuple(c['tile'])==tile}
 counts.append(dict(shape=s['shape'],primary=len(primary),full=len(s['selected']),orders=len(files)))
assert len(counts)==6 and sum(x['primary'] for x in counts)==75 and sum(x['full'] for x in counts)==129,counts
(W/'results/round2-final-independent-verification.json').write_text(json.dumps(dict(pass_=True,counts=counts,source_launch_selection_and_runtime_checks=True),indent=2)+'\n')
print('PASS',counts)
