# Tuned MXFP8 kernels for small token counts (prototype)

TensileLite configurations for the MXFP8 GEMM
`Y[T, 1152] = X[T, 5120] · W[1152, 5120]ᵀ` on gfx950 (MI355X).
hipBLASLt descriptor: m = 1152 (A = weight), n = T, k = 5120.
All kernels use existing Solution parameters; no generator change.

| File | Purpose |
|---|---|
| `sweep-closest.yaml` | Client sweep around the closest match to FlyDSL's T=32 kernel (MT32x32x256, 1 wave) |
| `lib-closest.yaml` | Library build of MT32x32x256, 1 wave, PGR2, NTA4, WGM16, StreamK 3 |
| `lib-best.yaml` | Library build of MT32x32x512, 1 wave, PGR2, NTA4, WGM1, StreamK 3 |
| `equality-logic-tune.yaml` | Merged Equality logic containing both kernels, as installed for the `hipb_mm` measurements |

- Problem type is the full hipBLASLt production type: bias, activation, scalar A/B
  scales, scale-alpha vector, per-row 1x32 UE8M0 scales (`MXScaleFormat: 1`).
- `lib-best.yaml` keys its logic on k = 10240 only so both kernels coexist in one
  library; it was reached for k = 5120 by explicit solution index.
- Validation used the strict scale probe from the first commit on this branch:
  `TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078`.

Build these with the TensileLite client as described in
`projects/hipblaslt/tensilelite/README.md`.
