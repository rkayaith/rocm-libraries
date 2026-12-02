# streamk-grid MXFP8 prototype

Environment override for uniform summation order, allowing experimental StreamK grid sweeps through the existing hipBLASLt API.

Source base: ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950,
PyTorch `Y[T,1152] = X[T,5120] @ W[1152,5120].T`; hipBLASLt
descriptor **m=1152, n=T, k=5120**, TN (descriptor A is the weight).
These are research prototypes; each assembly edit requires matching generated
assembly and a capture with the same kernarg ABI and launch geometry.

Rebuild and install the complete hipBLASLt consumer prefix at `/opt/rocm`. Set these variables before constructing the hipBLASLt handle. Keep `CPATH`, `AITER_HIPBLASLT_PATH`, and `HIPBLASLT_TENSILE_LIBPATH` unset.

Run from the repository root; replace angle-bracket paths with your inputs.

```sh
TUNE_HIPBLASLT_USO=0 TENSILE_STREAMK_FIXED_GRID=144 <hipb_mm-driver>
TUNE_HIPBLASLT_USO=1 TENSILE_STREAMK_FIXED_GRID=72 <hipb_mm-driver>
```

Source: `rkayaith/mxfp8-proto-streamk-grid-uso` / `e84227272f6809f3fd7bb20d6bcb977d66e0bce5`.
