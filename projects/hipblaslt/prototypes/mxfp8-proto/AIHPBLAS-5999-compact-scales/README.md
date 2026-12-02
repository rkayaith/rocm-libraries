# AIHPBLAS-5999-compact-scales MXFP8 prototype

Compact logical row-major 32×32 UE8M0 weight scales, including client upload and generator reads.

Source base: ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950,
PyTorch `Y[T,1152] = X[T,5120] @ W[1152,5120].T`; hipBLASLt
descriptor **m=1152, n=T, k=5120**, TN (descriptor A is the weight).
These are research prototypes; each assembly edit requires matching generated
assembly and a capture with the same kernarg ABI and launch geometry.

Use `MXBlockFreeA: 32`, `MXBlockA: 32`, `MXScaleFormat: 1`; the weight scale tensor is `SW[1152/32,5120/32]` in logical row-major order. `COMPRESS_NEG=2` deliberately reads the wrong row group; `COMPRESS_NEG=1` is another indexing control. `COMPRESS_DEBUG=1` dumps the client scale head. The strict probe/tolerance is inherited from `mx-scale-probe`, and shared assembly layout modes are in `AIHPBLAS-5998-preshuffle`.

Run from the repository root; replace angle-bracket paths with your inputs.

```sh
COMPRESS_PROBE=1 COMPRESS_BF16_TOL=0.0078 \
  python3 projects/hipblaslt/tensilelite/tensilelite/bin/Tensile \
  <config.yaml> <output-dir> --prebuilt-client=<tensilelite-client>
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_layouts.py <lean.s> <compact.s> c
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_layouts.py <lean.s> <both.s> pc
python3 projects/hipblaslt/tensilelite/prototypes/mxfp8-t128/compact.py <preshuffled.s> <both.s>
```

Source: `rkayaith/mxfp8-proto-compact-scales` / `c43f018bfce390f1474a207bd38ffda294307ad7`; `rkayaith/mxfp8-proto-t128` / `c2e91611b89e3901aabbc1ec44bf9161dfb6100b`.
