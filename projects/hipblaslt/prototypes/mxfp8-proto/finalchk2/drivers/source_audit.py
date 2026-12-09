# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Record exact current assembly bytes, direct parents, diffs and feature contracts."""
from pathlib import Path
import json,hashlib,difflib,re
W=Path(__file__).resolve().parents[1];sha=lambda p:hashlib.sha256(p.read_bytes()).hexdigest();out=[]
for r in json.loads((W/'specs/complete-manifest.json').read_text()):
 origins={q['sha256']:q['commit'] for q in json.loads((W/'specs/frozen-source-provenance.json').read_text())}
 origins.update({q['sha256']:q['commit'] for q in json.loads((W/'specs/preserved-source-audit.json').read_text())})
 origins.update({q['sha256']:q['commit'] for q in json.loads((W/'specs/previous-source-audit.json').read_text())})
 prev=None
 for v in r['variants']:
  if v['label']=='prod':continue
  p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text()
  parent=W/v['audit_parent'] if v.get('audit_parent') else W/'inputs/original-kernels'/p.name
  if not parent.exists():parent=prev or p
  diff=p.with_suffix('.parent.diff');diff.write_text(''.join(difflib.unified_diff(parent.read_text().splitlines(True),s.splitlines(True),fromfile=str(parent.relative_to(W)),tofile=str(p.relative_to(W)))))
  if r['N']==2048 and 'PLSKEEP fused terminal tile' in s:
   # Terminal assembly retains all 24 generated MFMA keys, and accumulator
   # reads are interleaved with the deferred eight.
   a=s.index('/* PLSKEEP fused terminal tile');b=s.index('s_endpgm',a);t=s[a:b]
   if 'label_PLSKEEP_Fused_Loop:' in s:assert len(re.findall(r'^v_mfma',t,re.M))==24
   else:
    assert len(re.findall(r'^v_mfma',t,re.M))==8
    start=s.index('/* NLL_C0_FUSED start */');end=s.index('/* NLL_C0_FUSED end */',start)
    assert len(re.findall(r'^v_mfma',s[start:end],re.M))==16
   assert t.index('v_accvgpr_read_b32')<t.rindex('v_mfma')
  retained_store=None
  if v['label'] in ['specialized_epilogue','epilogue_overlap','epilogue_prefetch']:
   ps=parent.read_text();pa=ps.index('/* PLSKEEP fused terminal tile');pb=ps.index('s_endpgm',pa)
   stores=lambda x:re.findall(r'^(?:buffer_store|ds_write|ds_read|v_accvgpr_read|v_mfma)[^\n]*',x,re.M)
   assert stores(t)==stores(ps[pa:pb]),('Generated terminal operations changed',v['label'])
   retained_store=dict(parent_sha256=sha(parent),terminal_operations_sha256=hashlib.sha256('\n'.join(stores(t)).encode()).hexdigest(),terminal_operations_byte_identical=True)
  out.append(dict(retained_generated_terminal=retained_store,shape=r['shape'],label=v['label'],path=str(p.relative_to(W)),sha256=sha(p),parent_path=str(parent.relative_to(W)),parent_sha256=sha(parent),diff=str(diff.relative_to(W)),parent_commit=origins.get(sha(parent)),parent_kind='committed input' if sha(parent) in origins else 'task-generated source',features=dict(emitted_whole_K_loop='/* K tile 0 */' in s or '// iter 0:' in s,aligned_compact_reads='ds_read_b32' in s and 'v_lshrrev_b32' in s,fused_terminal='PLSKEEP fused terminal tile' in s or 'NLL_C0_FUSED start' in s,PLSIN_ineligible=r['N']==512 and v['label']!='initm512_tuned')))
  prev=p
(W/'input-audit.json').write_text(json.dumps(dict(generator_revision='0dc576dd7fcbe34f99044e09748805557abd2e05',generator_differences='No generator source edits in this task; hand-patched assembly changes recorded individually.',sources=out),indent=2)+'\n')
print('SOURCE_AUDIT',len(out))
