# rocroller-swizzle MXFP8 prototype

Standalone rocRoller swizzle-layout diagnostic through AITER hipb_mm.

Source base: ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950,
PyTorch `Y[T,1152] = X[T,5120] @ W[1152,5120].T`; hipBLASLt
descriptor **m=1152, n=T, k=5120**, TN (descriptor A is the weight).
These are research prototypes; each assembly edit requires matching generated
assembly and a capture with the same kernarg ABI and launch geometry.

Requires a rocRoller-enabled hipBLASLt build and compatible AITER. The filtered source validation build disabled rocRoller; this diagnostic was syntax-checked, not run there. It compares the documented COL16_4R16 packing against 16×32 row-major tiles.

Run from the repository root; replace angle-bracket paths with your inputs.

```sh
python3 projects/hipblaslt/prototypes/rocroller-swizzle-layout/swizzle_layout_probe.py
```

Source: `rkayaith/mxfp8-proto-rocroller-swizzle` / `95a9b2ed5af83fc101c540b00f3d2e5c95ecaf15`.
