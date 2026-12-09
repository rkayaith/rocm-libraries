import sys,json,copy,hashlib
from pathlib import Path
from fused_specialize import lean,trim
# Reuse generator via exec after suppressing final-manifest write side effects.
import final_experiments as e
w=e.W;r=json.loads((w/'specs/experiment-v2.json').read_text())[0]
for new,flags,fn,ef in [('final_early_cross',dict(nd=3,lrp=1,xp=0),lambda s:s,True),('final_early_cross_lean_trim',dict(nd=3,lrp=1,xp=0),lambda s:trim(lean(s)),True),('final_lookahead_lean_trim',dict(nd=3),lambda s:trim(lean(s)),False),('final_entry_lean_trim',dict(nd=2),lambda s:trim(lean(s)),True),('final_tail_nocross_lean_trim',dict(nd=3),lambda s:trim(lean(s)),True),('final_tail_interleave_lean_trim',dict(nd=3,lrp=1,lgp=1),lambda s:trim(lean(s)),True)]:
 v=e.build(new,e.common|flags,ef);p=w/v['spec'].split(':')[1].removeprefix('/workspace/');p.write_text(fn(p.read_text()));v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();r['variants'].append(v)
r.update(id='final-level-32_1280_4096-v3');(w/'specs/manifest.json').write_text(json.dumps([r],indent=2)+'\n')
print('V3',len(r['variants']))
