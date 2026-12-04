# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Audit current head/tail/negative guard obligations without any hazard work."""
from pathlib import Path
import json
W=Path(__file__).resolve().parents[1]
def load(p):return json.loads((W/p).read_text())
rows=load('specs/guard-final-selections.json')
extra=load('specs/bounds-rechecks.json');compact=next(r for r in extra if r['tag']=='legacy_s1792_bound')
resolved={r['tag']:r for r in extra}
rows=[compact if r['tag']=='legacy_s1792' else resolved.get(r['tag'],r) for r in rows]
(W/'specs/guard-final-resolved.json').write_text(json.dumps(rows,indent=2)+'\n')
allrows=[dict(r,scope='final-inventory') for r in rows]
for f,scope in [('chain.json','main-chain'),('continuation.json','continuation'),('hazard-finals.json','previously-completed-frozen-fixes'),('diagnostics.json','four-stage-diagnostics')]:
    allrows.extend(dict(r,scope=scope) for r in load('specs/'+f))
checks={};archival_failures=[]
for p in sorted((W/'results/guard').glob('*.json')):
    mode=next((m for m in ['head','tail','negative'] if p.stem.endswith('-'+m)),None)
    if not mode:continue
    d=json.loads(p.read_text());sh=d['shape'];shape=f'{sh[0]}_{sh[2]}_{sh[1]}'
    for label,c in d['check'].items():
        if not isinstance(c,dict):continue
        v=d['variants'][label];good=not c['ok'] if mode=='negative' else c['ok'] and c['deterministic'] and c.get('stress_launches')==300 and c.get('stress_mismatches')==0
        evidence=dict(record=str(p.relative_to(W)),label=label,shape=shape,mode=mode,source_sha256=v.get('source_sha256'),pass_=good,slots=d['slots'],check=c,numWG=(v.get('reconstructed') or {}).get('argument_patches',{}).get('numWG'))
        if not good:archival_failures.append(evidence)
        checks.setdefault((label,shape,v.get('source_sha256'),mode),[]).append(evidence)
obligations=[];unresolved=[]
for r in allrows:
    evidence={}
    for mode in ['head','tail','negative']:
        matches=checks.get((r['tag'],r['shape'],r['sha256'],mode),[])
        matches=[e for e in matches if e['pass_'] and (not r.get('launch_correction') or e['numWG']==r['launch_correction']['numWG'])]
        evidence[mode]=matches[-1] if matches else None
    row=dict(scope=r['scope'],tag=r['tag'],shape=r['shape'],sha256=r['sha256'],spec=r['spec'],checks=evidence,pass_=all(evidence.values()))
    obligations.append(row)
    if not row['pass_']:unresolved.append(row)
proof=load('results/compact-bounds-proof.json')
result=dict(obligations=obligations,unresolved=unresolved,archival_failures=archival_failures,compact_bounds_proof=proof)
(W/'results/bounds-guard-ledger.json').write_text(json.dumps(result,indent=1)+'\n')
print('BOUNDS_AUDIT',len(obligations),'obligations',len(unresolved),'unresolved',flush=True)
assert not unresolved,[(r['scope'],r['tag']) for r in unresolved]
