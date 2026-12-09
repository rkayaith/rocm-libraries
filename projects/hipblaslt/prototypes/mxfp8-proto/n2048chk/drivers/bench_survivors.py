# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,os,subprocess as sp,sys
from datetime import datetime,timezone
w=Path(__file__).resolve().parents[1];os.chdir(w);r=json.loads((w/'specs/unaligned-chain.json').read_text())[0];c=json.loads((w/'specs/fullwait-controls.json').read_text())[0];good=[]
pool=[(v,'fullwait',78000) for v in c['variants']]+[(v,'panel',52000) for v in json.loads((w/'specs/panel-controls.json').read_text())[0]['variants']]
def eligible(v,kind,expected_checks):
 ok=True
 for name in ['forward','reverse','random-load']:
  p=w/f'results/extended-{kind}-{name}.json';g=w/f'results/extended-{kind}-{name}-gate.json'
  if not p.exists() or not g.exists():ok=False;break
  gate=json.loads(g.read_text());q=json.loads(p.read_text())['check'][v['label']]
  ok &= gate['returncode']==0 and gate['foreign_vram_max']==0 and gate['foreign_gfx_ns_growth']==0 and q['ok'] and q['deterministic'] and q['stress_mismatches']==0 and q['strict_slot_checks']==expected_checks
 return ok
good=[v for v,kind,count in pool if eligible(v,kind,count)]
print('SURVIVORS',[v['label'] for v in good],flush=True)
if not good:
 if datetime.now(timezone.utc)>datetime(2026,12,9,23,6,tzinfo=timezone.utc):print('SKIP_DIAGNOSTIC_DEADLINE',flush=True);sys.exit(0)
 sp.run(['docker','exec','rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n2048chk-gpu7','python3','drivers/scan_manifest.py','specs/lifetime-controls.json'],check=True)
 sp.run([sys.executable,'drivers/lifetime_batch.py','specs/lifetime-controls.json'],check=True)
 good=[v for v in json.loads((w/'specs/lifetime-controls.json').read_text())[0]['variants'] if eligible(v,'lifetime',78000)]
 print('LIFETIME_SURVIVORS',[v['label'] for v in good],flush=True)
 if not good:sys.exit(0)
if datetime.now(timezone.utc)>datetime(2026,12,9,23,0,tzinfo=timezone.utc):print('SKIP_DEADLINE',flush=True);sys.exit(0)
r['id']='survivor-chain';r['variants']+=good;r['final_candidates']=[v['label'] for v in good];r['survivor_paths']={}
controls=json.loads((w/'specs/completion-controls.json').read_text())[0]['variants']
for v in good:
 n=v['label'];parent='direct_terminal' if n.startswith('direct') else 'epilogue_overlap';path=r['path_rows'][:] if parent=='direct_terminal' else r['path_rows'][:-1]
 if n.endswith('both0'):
  q=next(v for v in controls if v['label']==parent+'_wait0')
  if not any(x['label']==q['label'] for x in r['variants']):r['variants'].append(q)
  path.append(dict(label=q['label'],description='global-load-completion: explicitly complete specialized-loop global loads at every publication frontier',produced_by='hand-patched assembly',kernel_path=q['spec'].split(':')[1].removeprefix('/workspace/'),required_by='output-LDS-completion requires this global completion together with complete output LDS reads.'))
 path.append(dict(label=n,description=('explicit-scale-panel-publication: ordinary SA/SB loads followed by completed LDS writes' if n.endswith('panel_regular') else ('resource-lifetime: complete global reads before changing '+('m0' if n.startswith('m0') else 'weight/activation SRDs') if 'lifetime' in n else 'output-LDS-completion: complete all output LDS reads before the first wide output store')),produced_by='hand-patched assembly',kernel_path=v['spec'].split(':')[1].removeprefix('/workspace/')))
 r['survivor_paths'][n]=path
(w/'specs/survivor-chain.json').write_text(json.dumps([r],indent=2)+'\n')
sp.run([sys.executable,'drivers/batch.py','specs/survivor-chain.json'],check=True)
