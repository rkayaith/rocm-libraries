# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Which weight layout does hipBLASLt's rocRoller MXFP8 swizzleA path consume?

Runs AITER hipb_mm with bpreshuffle=True and VEC32_UE8M0 scales (the only
gfx950 MXFP8 preshuffled-weight path, served by rocRoller) on several
candidate host layouts of the same weight, and prints the relative L2 error
of each against an FP32 reference.

PyTorch dimensions: Y[T, H2] = X[T, H1] @ W[H2, H1].T. hipb_mm passes
hipBLASLt A = W (descriptor m = H2), B = X (n = T), k = H1.

Requires a gfx950 GPU, PyTorch and AITER.
"""
import json

import torch
from aiter import HipblasLtMatmulScaleMode as Mode
from aiter import hipb_create_extension, hipb_mm
from aiter.ops.shuffle import shuffle_weight


def quant_mx(x):
    """Per-row 1x32 UE8M0 quantization to FP8 E4M3."""
    rows, k = x.shape
    blocks = x.float().view(rows, k // 32, 32)
    amax = blocks.abs().amax(dim=2).clamp(min=torch.finfo(torch.float32).tiny)
    bits = (torch.ceil(torch.log2(amax / 448.0)) + 127.0).clamp(0, 254)
    q = (blocks * torch.exp2(127.0 - bits)[:, :, None]).view(rows, k)
    return q.to(torch.float8_e4m3fn), bits.to(torch.uint8)


def dequant_mx(q, bits):
    scale = torch.exp2(bits.float() - 127.0)[:, :, None]
    return (q.float().view(q.shape[0], -1, 32) * scale).view(q.shape)


def tiles(w, r, c, inner_col_major=False):
    """Row-major grid of r x c tiles; each tile row-major (or column-major)."""
    n, k = w.shape
    v = w.view(n // r, r, k // c, c)
    v = v.permute(0, 2, 3, 1) if inner_col_major else v.permute(0, 2, 1, 3)
    return v.reshape(n, k)


CANDIDATES = {
    "unshuffled": lambda w: w,
    "COL16_4R16 (AITER shuffle_weight 16x16)": lambda w: shuffle_weight(w, (16, 16)),
    "16x32 tiles, row-major": lambda w: tiles(w, 16, 32),
    "16x32 tiles, column-major": lambda w: tiles(w, 16, 32, True),
    "16x64 tiles, row-major": lambda w: tiles(w, 16, 64),
    "32x32 tiles, row-major": lambda w: tiles(w, 32, 32),
}


def main():
    hipb_create_extension()
    vec = int(Mode.VEC32_UE8M0)
    for t, h1, h2 in ((32, 5120, 1152), (128, 1280, 4096), (512, 2048, 5120)):
        torch.manual_seed(0)
        xq, xs = quant_mx(torch.randn(t, h1, device="cuda") * 0.5)
        wq, ws = quant_mx(torch.randn(h2, h1, device="cuda") * 0.05)
        ref = dequant_mx(xq, xs) @ dequant_mx(wq, ws).T
        row = {"T": t, "H1": h1, "H2": h2}
        for name, layout in CANDIDATES.items():
            w = layout(wq.view(torch.uint8)).contiguous().view(torch.float8_e4m3fn)
            y = hipb_mm(xq, w.t(), -1, out_dtype=torch.bfloat16, scaleA=xs, scaleB=ws,
                        bpreshuffle=name != "unshuffled", scaleA_mode=vec, scaleB_mode=vec)
            row[name] = ((y.float() - ref).norm() / ref.norm()).item()
        print(json.dumps(row), flush=True)


if __name__ == "__main__":
    main()
