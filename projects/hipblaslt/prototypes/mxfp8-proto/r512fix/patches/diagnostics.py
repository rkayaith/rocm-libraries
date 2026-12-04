# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Bound and hazard-pad the two report-numbered rejected four-stage diagnostics."""
from pathlib import Path
import hashlib,json,shutil
import hazscan
from fix_bounds import bounds
W=Path(__file__).resolve().parents[1]
assert shutil.disk_usage('/').free>=100*2**30,'PAUSED_DISK_LT_100_GIB'
chain=json.loads((W/'specs/chain.json').read_text());rows=[]
for name,base in [('x-d2r4l-ewb','c07'),('x-r4-sps','c11')]:
    src=Path('/prototypes/round7/route512/kernels')/(name+'.s')
    original=src.read_text();bounded,counts=bounds(original,src)
    tmp=W/'kernels/diagnostics'/(name+'-bounds.s');tmp.parent.mkdir(parents=True,exist_ok=True);tmp.write_text(bounded)
    dst=tmp.with_name(name+'-fixed.s');fix=hazscan.fix(tmp,dst);scan=hazscan.scan(dst)
    assert scan['sites']==0 and scan['pk_f32_invalid_opsel']==0,scan
    tag=name.replace('-','_');r=dict(tag=tag,shape='512_5120_1152',name=name,source=str(src),original_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),spec=f'{tag}=p:{dst.relative_to(W)}:198:0x80006:info0=1',fix_counts=counts,hazard_fix=fix,hazard_scan=dict(sites=scan['sites'],counts=scan['counts']),comparison=base,old_report_delta_us=.39)
    rows.extend([next(x for x in chain if x['tag']==base),r]);print('DIAGNOSTIC',name,counts,fix['fixed_sites'],flush=True)
(W/'specs/diagnostics.json').write_text(json.dumps(rows,indent=2)+'\n')
