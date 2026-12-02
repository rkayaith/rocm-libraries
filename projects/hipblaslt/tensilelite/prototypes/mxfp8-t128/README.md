# MXFP8 T=128 assembly prototypes (not for merge)

Base: rocm-libraries develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Shape: PyTorch
`Y[128,1152] = X[128,5120] · W[1152,5120]ᵀ` (descriptor m=1152, n=128, k=5120), MI355X / gfx950.

These scripts post-process the TensileLite-generated MT64x64x256 4-wave MXFP8 subtile kernel
(`m64.yaml`, generated with this tree's TensileLite) into asm prototypes, replayed with asmlab
against a hipb_mm capture at StreamK grid 144 (`TUNE_HIPBLASLT_USO=0 TENSILE_STREAMK_FIXED_GRID=144`).

`chain.sh <base.s> <ring mode> <tag>` applies, in order: `ring.py` (N-stage LDS ring, lookahead,
scale panel), `fastpro.py xml` (prologue trims), `reduce.py preduce` (last-arrival split-K with
parallel reload), `lean.py` (guarded lean epilogue), `reducew.py` (per-wave counters), `earlyk.py`
(partial exchange at loop end). `preshuffle.py` (COL16_4R16 weights) and `compact.py` (compact
32x32 weight scales) apply to the result; `layout_replay.py` is the layouts fixture adapter
(with a captured-FlyDSL replay row). `reduce2.py`, `att_range.py`, `wave_trace.py` are
experiment/analysis helpers.

Graph replay (same process as FlyDSL 7.45 µs): tuned winner 10.66 → MT64x64 4w grid144 14.46 →
ring 13.03 → reduce 11.26 → parallel reload 10.71 → prologue 10.43 → lean epilogue 9.96 →
per-wave 9.77 → loop-end exchange 9.31 → lookahead 2 9.02 → preshuffle 8.77 (FlyDSL 7.46) →
compact scales 8.78. Specialised to this launch (K % 256 == 0, uniform splits, guarded lean path).
Full results and validation: tmp/gap-prototype-20261201/round5/t128/RESULTS.md in the analysis workspace.
