# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Debug: compare patch_dtv_w2 mode-z register dumps of two kernels. Usage: dbg_dump.py CAP A.s B.s (dev GPU)"""
import sys, struct
import torch
import fixture, lab
cap_dir, ca, cb = sys.argv[1:4]
fixture.setup_environment()
cap = lab.Capture(cap_dir)
import os
if os.environ.get('DUMP2'):
    DS = [12, 13, 14, 15]; DV = [208, 128, 129, 132, 136, 144, 160, 175]
else:
    DS = [2, 3, 4, 5, 8, 12, 13, 14, 15, 19, 28, 30, 32, 34, 38, 56, 64, 65, 66, 68, 69] + list(range(76, 88))
    DV = [0, 7, 8, 10, 12, 13, 15, 16]


def dump(code):
    v = lab.Variant('z', cap, code, nslots=1)
    y = v.launch(0)
    torch.cuda.synchronize()
    st = torch.empty(0, dtype=torch.uint8, device='cuda').set_(y.untyped_storage()).cpu().numpy().tobytes()
    return st


A, B = dump(ca), dump(cb)
nd = 0
for wg in range(32):
    for w in range(2):
        base = wg * 8192 + w * 4096
        for i, r in enumerate(DS):
            a, b = struct.unpack_from('<I', A, base + 4 * i)[0], struct.unpack_from('<I', B, base + 4 * i)[0]
            if a != b and nd < 60:
                print(f'wg{wg} w{w} s{r}: {a:#x} vs {b:#x}'); nd += 1
        for j, r in enumerate(DV):
            for lane in range(64):
                o = base + 256 * (j + 1) + 4 * lane
                a, b = struct.unpack_from('<I', A, o)[0], struct.unpack_from('<I', B, o)[0]
                if a != b and nd < 60:
                    print(f'wg{wg} w{w} v{r} lane{lane}: {a:#x} vs {b:#x}'); nd += 1
print('differences printed', nd)
