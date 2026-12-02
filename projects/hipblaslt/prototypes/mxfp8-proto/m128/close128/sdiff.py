# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Compare two c128 state dumps (sd mode): sgprs s0-s99 (lane 0) and v0-v31 (64 lanes) per wave of WGs 0-7."""
import sys, torch
a, b = (torch.load(f).view(32, 8704 // 4) for f in sys.argv[1:3])
for w in range(32):
    sa, sb = a[w, :100], b[w, :100]
    ds = [f"s{i}:{sa[i].item() & 0xffffffff:x}/{sb[i].item() & 0xffffffff:x}" for i in range(100) if sa[i] != sb[i]]
    va, vb = a[w, 128:].view(32, 64), b[w, 128:].view(32, 64)
    dv = [f"v{j}" for j in range(32) if not torch.equal(va[j], vb[j])]
    print(f"wg{w // 4} w{w % 4}:", " ".join(ds), "| vdiff", " ".join(dv))
