# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,shutil
import hazscan
W=Path('/workspace');p=W/'specs/chain.json';rows=json.loads(p.read_text());rows[0]['spec']=rows[0]['spec'].replace('=p:','=plain:',1)
assert shutil.disk_usage('/').free>=100*2**30
src=Path('/prototypes/round5/close512/kernels/f44.s');dst=W/'kernels/chain/reference.s'
hz=hazscan.fix(src,dst);scan=hazscan.scan(dst);assert scan['sites']==0
r=dict(tag='ref',shape='512_5120_1152',spec='ref=plain:kernels/chain/reference.s:144:0x40010001:info0=1',name='reference-MT64x64',old_report_us=18.96,sha256=hashlib.sha256(dst.read_bytes()).hexdigest(),source=str(src),original_sha256=hashlib.sha256(src.read_bytes()).hexdigest(),hazard_fix=hz,hazard_scan=dict(sites=scan['sites'],counts=scan['counts']),kind='chain512')
rows=[r]+[r for r in rows if r['tag']!='ref'];p.write_text(json.dumps(rows,indent=2)+'\n');print('CHAIN_TOTAL',len(rows),flush=True)
