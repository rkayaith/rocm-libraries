# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Debug: error map of one layout variant. Usage: dbg_layout.py CAP CODE.s [p]  (dev GPU)"""
import sys
import torch
import fixture, lab
from aiter.ops.shuffle import shuffle_weight
cap_dir, code = sys.argv[1], sys.argv[2]
feat = sys.argv[3] if len(sys.argv) > 3 else 'p'
fixture.setup_environment()
original = fixture.logical_inputs
saved = {}
def logical(data, backend):
    x, w, sw = original(data, 'flydsl'); saved.update(x=x, w=w, sw=sw); return x, w, sw
fixture.logical_inputs = logical
realhip, roles, ref, info = fixture.build('hipbmm', 'probe', 1)
r = roles(0)
cap = lab.Capture(cap_dir)
v = lab.Variant('dbg', cap, code, nslots=1)
v.shared = {'X': r['X'].view(torch.uint8), 'SX': r['SX'].view(torch.uint8)}
wt = shuffle_weight(saved['w'], (16, 16)) if 'p' in feat else r['W']
v.slots = [{'W': wt.view(torch.uint8).clone(), 'SW': r['SW'].view(torch.uint8).clone()}]
outs = [v.launch(0).float() for _ in range(3)]
torch.cuda.synchronize()
T, H2 = ref.shape
for o in outs:
    bad = ((o - ref).abs() > ref.abs() * 2**-7 + ref.pow(2).mean().sqrt() * 2**-10)  # [T, H2]
    b = bad.view(2, 16, H2 // 32, 2, 4, 4)  # n-tile, n, wg, wave, lanegroup, r
    print('bad frac', bad.float().mean().item(),
          'by n-tile', b.float().mean(dim=(1, 2, 3, 4, 5)).tolist(),
          'by wave', b.float().mean(dim=(0, 1, 2, 4, 5)).tolist(),
          'by lanegroup', b.float().mean(dim=(0, 1, 2, 3, 5)).tolist(),
          'by r', b.float().mean(dim=(0, 1, 2, 3, 4)).tolist())
    wg = b.float().mean(dim=(0, 1, 3, 4, 5))
    print('  wgs bad (first 16)', [round(x, 2) for x in wg[:16].tolist()], 'n_bad_wgs', int((wg > 0).sum()))
print('nan', [torch.isnan(o).sum().item() for o in outs], 'zero', [(o == 0).sum().item() for o in outs])
