# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,copy,re,hashlib,difflib
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/scale-controls.json').read_text())[0];rr=copy.deepcopy(r);rr.update(id='panel-controls',variants=[],path_rows=[])
for parent in ['epilogue_overlap_sa_regular','direct_terminal_sa_regular']:
 v=copy.deepcopy(next(v for v in r['variants'] if v['label']==parent));p=w/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text()
 def sub(m):
  addr,round_=m.groups();return f'buffer_load_dwordx4 v[232:235], v{addr}, s[sgprSrdMXSB:sgprSrdMXSB+3], 0 offen offset:0 // SB ordinary panel round {round_}\ns_waitcnt vmcnt(0) // explicit SB read complete\nv_add_u32 v236, m0, v197\nds_write_b128 v236, v[232:235]\ns_waitcnt lgkmcnt(0) // explicit SB publication complete'
 t,n=re.subn(r'buffer_load_dwordx4 v(213|214|215|216), s\[sgprSrdMXSB:sgprSrdMXSB\+3\], 0 offen offset:0 lds   // SB panel round ([0-3])',sub,s);assert n==4
 label=parent.removesuffix('_sa_regular')+'_panel_regular';f=w/'kernels/panel-controls'/f'{label}.s';f.parent.mkdir(exist_ok=True);f.write_text(t);f.with_suffix('.diff').write_text(''.join(difflib.unified_diff(s.splitlines(True),t.splitlines(True),fromfile=str(p.relative_to(w)),tofile=str(f.relative_to(w)))));v.update(label=label,spec=label+'='+v['spec'].split('=',1)[1].replace(str(p.relative_to(w)),str(f.relative_to(w))),sha256=hashlib.sha256(t.encode()).hexdigest(),audit_parent=str(p.relative_to(w)),parent_sha256=hashlib.sha256(s.encode()).hexdigest());rr['variants'].append(v)
(w/'specs/panel-controls.json').write_text(json.dumps([rr],indent=2)+'\n');x=(w/'drivers/completion_batch.py').read_text().replace('completion-forward','panel-forward').replace('completion-reverse','panel-reverse').replace('completion-random-load','panel-random-load');(w/'drivers/panel_batch.py').write_text(x)
