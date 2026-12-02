# T128 four-wave assembly chain

Source: `rkayaith/mxfp8-proto-t128` /
`c2e91611b89e3901aabbc1ec44bf9161dfb6100b`, based on develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`.
PyTorch `Y[128,1152] = X[128,5120] @ W[1152,5120].T`;
hipBLASLt descriptor m=1152, n=128, k=5120. The portable builder preserves
the original `chain.sh` sequence and flags, including the dropped-partial
negative, then adds separate `p`, `c` and `pc` layout stages.

After [asmlab setup](../asmlab/README.md), run from the repository root:

```sh
GENOVERHEAD_FASTPATH=0 TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078 \
  python3 projects/hipblaslt/tensilelite/tensilelite/bin/Tensile projects/hipblaslt/tensilelite/prototypes/mxfp8-t128/m64.yaml \
  <generation-dir> --prebuilt-client=<tensilelite-client>
python3 projects/hipblaslt/prototypes/mxfp8-proto/m128/chain.py <m64-base.s> <output-dir> 3p2i
python3 projects/hipblaslt/prototypes/mxfp8-proto/m128/replay.py check <capture> <output-dir>/ek.s --out <checks.json>
python3 projects/hipblaslt/prototypes/mxfp8-proto/m128/replay.py time <capture> <output-dir>/ek.s --out <timing.json>
```

Capture with `TUNE_HIPBLASLT_USO=0 TENSILE_STREAMK_FIXED_GRID=144` and
T=128. This wrapper sets `fixture.T=128`; the base asmlab fixture defaults
to T32. `3p2i` is a three-stage ring with lookahead two and late accumulator
initialization. The stages use `xml`, `preduce`, lean stores, per-wave counters
and loop-end exchange exactly as the source. Helpers live in their earlier
optimization commits. The original `layout_replay.py`, `att_range.py` and
`wave_trace.py` remain at their source paths. No new GPU results are claimed.

Follow-up stages (fast prologue, XCD-local split placement, FlyDSL partial-exchange policy, rows 13-18): see [close128/README.md](close128/README.md).
