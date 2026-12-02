# AIHPBLAS-5998-preshuffle MXFP8 prototype

COL16_4R16 weight packing and corresponding generator/assembly reads; activation scales retain their original layout.

Source base: ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950,
PyTorch `Y[T,1152] = X[T,5120] @ W[1152,5120].T`; hipBLASLt
descriptor **m=1152, n=T, k=5120**, TN (descriptor A is the weight).
These are research prototypes; each assembly edit requires matching generated
assembly and a capture with the same kernarg ABI and launch geometry.

Set `SwizzleTensorA: true` in ProblemType and supply weight bytes from AITER `shuffle_weight(W, (16,16))`. Optional client packing knobs: `PRESHUFFLE_F8_MIKV` and `PRESHUFFLE_F8_PACKK`. Shared layout scripts also implement compact modes `c`/`pc`, so they live in this earliest layout commit. The generator caps swizzled DepthU at 256; stock T128 DU512 preshuffle remains invalid, while the develop DU512 adapted ring has its separately guarded layout path.

Run from the repository root; replace angle-bracket paths with your inputs.

```sh
TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078 \
  python3 projects/hipblaslt/tensilelite/tensilelite/bin/Tensile \
  <config.yaml> <output-dir> --prebuilt-client=<tensilelite-client>
python3 projects/hipblaslt/prototypes/mxfp8-develop-chain/patch_layouts.py <lean.s> <preshuffled.s> p
python3 projects/hipblaslt/tensilelite/prototypes/mxfp8-t128/preshuffle.py <loop-end.s> <preshuffled.s>
```

Source: `rkayaith/mxfp8-proto-preshuffle` / `fa93725d0872b775f4c8df7ee12fb36b8069443d`; `rkayaith/mxfp8-proto-devchain` / `924f68bceb5d3983fedbe8c5668852533a81c73c`; `rkayaith/mxfp8-proto-layouts` / `f6214cd3611069c5ddb0912b04adc930e232db92`; `rkayaith/mxfp8-proto-t128` / `c2e91611b89e3901aabbc1ec44bf9161dfb6100b`.
