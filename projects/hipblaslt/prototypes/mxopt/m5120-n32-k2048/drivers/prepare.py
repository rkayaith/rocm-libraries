# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib
W=Path(__file__).resolve().parents[1];g=json.loads((W/'results/generation.json').read_text());h=json.loads((W/'specs/hand-manifest.json').read_text());r=dict(id='conv5120-ready',shape='32_2048_5120',M=5120,N=32,K=2048,slots=40,tuned_label='tuned',final='epilogue_trim_final',variants=[dict(label='prod',spec='prod=plain:prod:0:0')])
for q in g:
 n=q['label']+('_off' if q['mode']==0 else '');layout='pc' if 'AIHPBLAS-5998-preshuffle' in q['mxopts'] else ('c' if 'AIHPBLAS-5999-compact-scales' in q['mxopts'] else 'plain')
 spec=f"{n}={layout}:/workspace/{q['kernel_path']}:{5120//q['mt']}:0x40010001:block={q['threads']},info0=0,sk=5120/32/2048/{q['mt']}/32/{q['du']}/0"
 if layout!='plain':spec+=',arg.strideMXSA0=64'
 r['variants'].append(dict(label=n,spec=spec,sha256=q['kernel_sha256']))
for v in h['variants'][1:]:
 p=W/'reference-hand'/f"32_2048_5120-{v['label']}.s";assert hashlib.sha256(p.read_bytes()).hexdigest()==v['sha256'],v['label'];n='hand_'+v['label'];spec=v['spec'].replace(v['label']+'=',n+'=',1).replace('/workspace/kernels/','/workspace/reference-hand/');r['variants'].append(dict(label=n,spec=spec,sha256=v['sha256']))
(W/'specs/full.json').write_text(json.dumps([r],indent=2)+'\n');print('PREPARED',len(r['variants']))
