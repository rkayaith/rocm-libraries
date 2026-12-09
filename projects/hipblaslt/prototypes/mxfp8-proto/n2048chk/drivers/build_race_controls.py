# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,copy,re,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/complete-manifest.json').read_text())[0];v=next(v for v in r['variants'] if v['label']=='epilogue_overlap');p=w/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text();a=s.index('/* PRELOOP start */');b=s.index('/* K tile 19 */',a);sec=s[a:b]
controls={
 'all_frontier_wait0':s[:a]+re.sub(r's_waitcnt vmcnt\(\d+\)', 's_waitcnt vmcnt(0)',sec)+s[b:],
 'preloop_wait0':s.replace('s_waitcnt vmcnt(18)\ns_barrier','s_waitcnt vmcnt(0)\ns_barrier',1),
 'sa_publication_wait0':s.replace('   // SA compact row\n','   // SA compact row\ns_waitcnt vmcnt(0)\n',1),
 'store_read_wait0':s[:b]+s[b:].replace('s_waitcnt lgkmcnt(5)\nbuffer_store','s_waitcnt lgkmcnt(0)\nbuffer_store',1)}
rr=copy.deepcopy(r);rr['id']='race-controls';rr['path_rows']=[];rr['variants']=[copy.deepcopy(v)];rr['orders']=3
for n,t in controls.items():
 f=w/'kernels/race-controls'/f'{n}.s';f.parent.mkdir(exist_ok=True);f.write_text(t);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(f.relative_to(w)))))
 q=copy.deepcopy(v);q.update(label=n,spec=n+'='+v['spec'].split('=',1)[1].replace(str(p.relative_to(w)),str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=str(p.relative_to(w)));rr['variants'].append(q)
(w/'specs/race-controls.json').write_text(json.dumps([rr],indent=2)+'\n')
