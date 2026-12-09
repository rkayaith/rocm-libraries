# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build chain rows and final-level removal controls from one flag description."""
import json,copy,hashlib,re
from pathlib import Path
from fused_specialize import lean,aligned_hoist,vector_trim
import final_experiments as e
W=e.W
r=copy.deepcopy(json.loads((W/'specs/completed-32_1280_4096.json').read_text())[0]);r['variants']=[v for v in r['variants'] if v['label'] in {q['label'] for q in r['path_rows']}]
def make(label,nd=5,entry=True,cross=1,partial=1,align=True,sl=True,vt=True,a1=None,nt=False,lb=3):
 flags=e.common|dict(nd=nd,lrp=cross,lgp=partial,a1=(int(vt) if a1 is None else a1),st='nt' if nt else 'plain',lb=lb)
 v=e.build(label,flags,entry);p=W/v['spec'].split(':')[1].removeprefix('/workspace/');s=p.read_text()
 if align:s=aligned_hoist(s)
 if sl:s=lean(s)
 if vt:s=vector_trim(s)
 p.write_text(s);v['sha256']=hashlib.sha256(p.read_bytes()).hexdigest();return v
steps=[('mfma_interleave',dict(nd=2,entry=False,cross=0,align=False,sl=False,vt=False),'mfma-lds-interleave: partial LDS completion waits for the current MFMA operands, beyond native PLR1 placement'),('cross_prefetch',dict(nd=2,entry=False,align=False,sl=False,vt=False),'cross-tile-lds-prefetch: read next-tile half1 in the preceding tile as well as the native PLR1 half0 prefetch'),('aligned_scale_hoist',dict(nd=2,entry=False,sl=False,vt=False),'aligned-scale-reads: hoist invariant compact group address/byte selector and combine two aligned dwords into one b64 read'),('lean_epilogue',dict(nd=2,entry=False,vt=False),'lean-epilogue: specialize unused generated optional-epilogue loads, zero-batch address setup and fixed-K reloads; retain generated NLL stores'),('entry_fill',dict(nd=2,vt=False),'entry-fill: two weight tiles before the argument wait and interleaved initial request order; the subsequent five-tile window consumes this fill'),('weight_window',dict(vt=False),'prefetch-lookahead: widen weight issue to all five K tiles using the preceding entry fill; native activation global reads still use SPREAD'),('epilogue_trim_final',dict(),'epilogue-trim: immediate-zero first MFMA, remove dead orphan-store coordinates and accumulator copies, and reuse the orphan address across both generated store batches')]
for label,opts,desc in steps:
 v=make(label,**opts);v.pop('audit_control',None);r['variants'].append(v);r['path_rows'].append(dict(label=label,description=desc,produced_by='hand-patched assembly',kernel_path=v['spec'].split(':')[1].removeprefix('/workspace/')))
controls=[('without_entry',dict(entry=False)),('without_lookahead',dict(nd=2)),('without_cross',dict(cross=0)),('without_interleave',dict(partial=0)),('without_aligned',dict(align=False)),('without_lean',dict(sl=False)),('without_trim',dict(vt=False)),('without_firstzero',dict(a1=0)),('without_activation_lookahead',dict(lb=2)),('without_plain_store',dict(nt=True)),('without_early_store_row',dict()),('add_lds_read_prefetch',dict(cross=2))]
for label,opts in controls:r['variants'].append(make(label,**opts))
# Historical comparator is not an accepted replacement implementation.
v=copy.deepcopy(next(v for v in e.r['variants'] if v['label']=='sepopt_final'));v['historical_comparator']=True;r['variants'].append(v)
r.update(id='ready2b-32_1280_4096',final='epilogue_trim_final');(W/'specs/manifest.json').write_text(json.dumps([r],indent=2)+'\n')
print('READY2_BUILT',len(r['variants']))
