# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/v191-controls.json').read_text())[0];proof=[]
for name in ['forward','reverse','random-load']:
 p=w/f'results/extended-v191-{name}.json';d=json.loads(p.read_text());g=json.loads(p.with_name(p.stem+'-gate.json').read_text());assert g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0
 for v in r['variants']:
  if v['label']=='direct_terminal_v191_fixed':continue
  q=d['check'][v['label']];s=w/v['spec'].split(':')[1].removeprefix('/workspace/');assert hashlib.sha256(s.read_bytes()).hexdigest()==v['sha256']==d['variants'][v['label']]['source_sha256']
  expected=v['label']!='epilogue_overlap_v191_trigger';assert bool(q['ok'])==expected and q['deterministic'] and q['stress_mismatches']==0
  if expected:assert q['strict_slot_checks']==78000 and q['stress_launches']==50000 and q['bitwise_equal_capture']
  else:assert q['failing_round']==0 and q['bad_elems']==450482
 proof.append(dict(run_file=str(p.relative_to(w)),gate=g,expected_negative='epilogue_overlap_v191_trigger',positive_labels=[v['label'] for v in r['variants'] if v['label'] in ['epilogue_overlap_v191_fixed','epilogue_overlap_v191_fixed_trigger']],checks={n:q for n,q in d['check'].items() if n!='direct_terminal_v191_fixed'}))
deferred=[]
dr=json.loads((w/'specs/deferred-proof.json').read_text())[0]
for order in ['forward','reverse','random-load']:
 p=w/f'results/extended-deferred-{order}.json';d=json.loads(p.read_text());g=json.loads(p.with_name(p.stem+'-gate.json').read_text());assert g['pass_'] and g['returncode']==0 and g['foreign_vram_max']==0 and g['foreign_gfx_ns_growth']==0
 for v in dr['variants']:
  src=w/v['spec'].split(':')[1].removeprefix('/workspace/');q=d['check'][v['label']]
  assert hashlib.sha256(src.read_bytes()).hexdigest()==v['sha256']==d['variants'][v['label']]['source_sha256']
  assert q['ok'] and q['deterministic'] and q['bitwise_equal_capture'] and q['strict_slot_checks']==78000 and q['stress_launches']==50000 and q['stress_mismatches']==0
 deferred.append(dict(run_file=str(p.relative_to(w)),gate=g))
rec=dict(root_cause='Prefetched W(1) v[188:191] aliases v191 address scratch used after issue and before tile1 consumes W(1). Early completion corrupts address scratch or later scratch writes corrupt the weight word. The wide-row rewrite moved W(1) ahead of that setup, introducing the overlap.',repair='Use v194 for all post-W(1) preloop address scratch. v194 is disjoint from all prefetched W banks and is reinitialized before terminal stores.',cause_reproduced=True,deterministic_trigger='Wait for W(1) before old scratch setup:450482 wrong elements in the first all-slot check. The same wait with disjoint scratch returns the correct captured output.',passing_orders=3,strict_slot_checks_per_positive=234000,stress_launches_per_positive=150000,orders=proof,independent_schedule_repair=deferred,supplementary_static_audit='results/scratch-lifetime-audit.json',intermittent_first_failure='results/failure-analysis.json',intermittent_wave_analysis='results/tagged-failure-wave-analysis.json',collision_replay_analysis='results/collision-replay-analysis.json',limitation='Targeted write-arrival replays are separate causal probes. They need not reproduce the exact originally observed bit pattern; see the retained tensor comparisons.')
(w/'results/root-cause-proof.json').write_text(json.dumps(rec,indent=2)+'\n');print('ROOT_CAUSE_PROOF_PASS')
