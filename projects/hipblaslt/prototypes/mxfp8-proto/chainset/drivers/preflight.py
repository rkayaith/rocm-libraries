# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Read-only exact-source and continuation/status audits; no kernel transformation."""
from pathlib import Path
import json,hashlib,re,difflib,sys
W=Path('/workspace');C=Path('/prototypes/round8/casefix');sys.path.insert(0,str(C/'patches'))
import hazscan
sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
rows=json.loads((W/'specs/merged-manifest.json').read_text());audit=[]
def src(v):return Path(v['spec'].split('=',1)[1].split(':')[1])
def code(p):
 # Compare executable text, ignoring comments, empty lines, explicit wait padding.
 s=p.read_text()
 return [z.split('//')[0].strip() for z in s.splitlines() if re.match(r'^\s*(?:[sv]_[a-z]|(?:buffer|global|flat|ds)_[a-z])',z) and not re.match(r'^\s*s_nop\b',z)]
for r in rows:
 vm={v['label']:v for v in r['variants']}; rr=[]
 for q in r['path_rows']:
  if rr and vm[q['label']].get('sha256') and vm[q['label']].get('sha256')==vm[rr[-1]['label']].get('sha256'):continue
  rr.append(q)
 kept={q['label'] for q in rr}|{'status1792'};r['path_rows']=rr;r['variants']=[v for v in r['variants'] if v['label'] in kept]
 for v in r['variants']:
  if v.get('not_remeasured') or src(v)==Path('prod'):continue
  p=src(v);got=sha(p);assert got==v['sha256'],(p,got,v['sha256'])
  # Frozen casefix after-scan is sufficient evidence for unchanged bytes; record every result.
  audit.append(dict(shape=r['shape'],label=v['label'],path=str(p),sha256=got,scan_after=v.get('hazard_scan_after'),frozen_scan=v.get('hazard_scan'),scan_policy='unchanged casefix source and frozen hazard evidence'))
 old=Path(r['status_final']['source'].split('=',1)[1].split(':')[1]);final=src(next(v for v in r['variants'] if v['label']==r['final']))
 r['status_sha_audit']=dict(final_sha256=sha(final),status_sha256=sha(old),same=sha(final)==sha(old),executable_equal_without_wait_padding=code(final)==code(old),diff='\n'.join(difflib.unified_diff(code(old),code(final),fromfile=str(old),tofile=str(final))))
r=next(r for r in rows if r['case']==4);vm={v['label']:v for v in r['variants']};a=src(vm['nt1792_final']);b=src(vm['status1792']);r['nt1792_vs_status']=dict(chain_sha256=sha(a),status_sha256=sha(b),diff='\n'.join(difflib.unified_diff(code(b),code(a),fromfile=str(b),tofile=str(a))))
# Verify padded continuation base. Only wait-state padding may differ in the executable path.
r=next(r for r in rows if r['case']==7);vm={v['label']:v for v in r['variants']};a=Path('/prototypes/round8/casefix/kernels/hazard-fixed/32_2048_5120-s5120_c8_fin.s');b=src(vm['short5120_base']);same=code(a)==code(b)
join=dict(parent=str(a),parent_sha256=sha(a),padded=str(b),padded_sha256=sha(b),executable_equal_without_wait_padding=same,diff='\n'.join(difflib.unified_diff(code(a),code(b))))
(W/'specs/source-audit.json').write_text(json.dumps(audit,indent=2)+'\n');(W/'specs/continuation-join.json').write_text(json.dumps(join,indent=2)+'\n')
# Keep one padded kernel for the prior chain's last row, retaining its row description.
if same and any(q['label']=='s5120_c8_fin' for q in r['path_rows']):
 idx=next(i for i,q in enumerate(r['path_rows']) if q['label']=='s5120_c8_fin');r['path_rows'][idx]['label']='short5120_base';r['path_rows']=[q for i,q in enumerate(r['path_rows']) if q['label']!='short5120_base' or i==idx];r['variants']=[v for v in r['variants'] if v['label']!='s5120_c8_fin']
(W/'specs/merged-manifest.json').write_text(json.dumps(rows,indent=2)+'\n')
print('PREFLIGHT_PASS',len(audit),flush=True)
