# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import re,json,sys
W=Path(__file__).resolve().parents[1];B=W.parent
s=(W/'drivers/prepare.py').read_text();a=s.index('def graft(');b=s.index('out=[];lineage=[]',a);exec(s[a:b])
shape='32_2048_5120';r=next(s for s in json.loads((B/'unbundle/results.json').read_text())['shapes'] if s['shape']==shape);old=(B/'unbundle'/r['rows'][3]['kernel_path']).read_text();parent=B/'branchgen/kernels-branch-defaults/mi355prep-5120-32-s5120_w2n4/kernel.s';new=graft(old,parent.read_text(),5120,32);p=W/'probes'/f'{shape}-default-generic.s';p.parent.mkdir(parents=True,exist_ok=True);p.write_text(new)
