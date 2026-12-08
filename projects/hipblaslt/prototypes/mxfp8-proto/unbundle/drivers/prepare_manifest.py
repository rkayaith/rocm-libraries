# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from pathlib import Path
import json,hashlib,difflib
W=Path(__file__).resolve().parents[1];P=W.parent/'mi355prep'
rs=json.loads((P/'specs/manifest.json').read_text());iv=json.loads((W/'evidence/split-sources.json').read_text());out=[]
desc={
 'raw_rolled_generic':'weights-to-registers prerequisite: raw row-major gathers, rolled whole-K loop; generated prologue and stock epilogue retained',
 'raw_rolled_specialized':'specialized-prologue: skip generated dispatch/tile setup; same rolled loop and stock epilogue',
 'raw_unrolled_specialized':'whole-K-loop-unroll: one straight-line body per 256-K tile, distinct operand stages/buffers; one-tile-at-a-time loads',
 'preshuffle_lookahead1':'preshuffle-to-registers: coalesced COL16_4R16 loads replace raw row-major gathers; one-tile lookahead',
 'preshuffle_serial_stock':'weight-prefetch-lookahead: three 256-K tiles ahead instead of one; activations/scales remain serial',
 'preshuffle_ring_stock':'lds-ring: fill all activation/scale K tiles in distinct LDS stages in the prologue; stock epilogue',
 'preshuffle_ring_lean':'lean-epilogue: direct non-temporal BF16 stores replace the generated epilogue; exact original bundled child',
}
for r in rs:
 if r['shape'] not in ['128_1280_4096','32_2048_5120']:continue
 r['id']='unbundle-'+r['shape'];oldv=r['variants'];oldp=r['path_rows'];r['variants']=oldv[:3];r['path_rows']=oldp[:3]
 for v in [v for v in iv if v['shape']==r['shape']]:
  cap='/prototypes/round7/'+('m4096n128/results/cap/ga2d256n4' if r['N']==128 else 's5120/results/cap/w2n4');grid=256 if r['N']==128 else 160
  r['variants'].append(dict(label=v['label'],description=desc[v['label']],spec=f'{v["label"]}={v["layout"]}:/workspace/{v["path"]}:{grid}:0x40010001:block=128,info0=0,cap={cap}',sha256=v['sha256']))
  r['path_rows'].append(dict(label=v['label'],original_description=desc[v['label']],original_produced_by='hand-patched assembly',optimization=v['label']))
 # Keep all descendants unchanged; the last split is byte-identical to oldv[3].
 assert r['variants'][-1]['sha256']==oldv[3]['sha256']
 r['variants']+=oldv[4:];r['path_rows']+=oldp[4:]
 out.append(r)
(W/'drivers/manifest.json').write_text(json.dumps(out,indent=2)+'\n')
print('Prepared complete chains',[(r['shape'],len(r['variants']),r['slots']) for r in out])
