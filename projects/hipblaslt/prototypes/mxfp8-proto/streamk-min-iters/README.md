# streamk-min-iters MXFP8 prototype

Lets `hipb_mm` keep uniform summation order (USO, the gfx950 handle default) and still
launch FlyDSL-style four-way split-K grids. Source base: ROCm develop
`e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Target: MI355X / gfx950, PyTorch
`Y[N,H2] = X[N,H1] @ W[H2,H1].T`, hipBLASLt descriptor **m=H2, n=N, k=H1**, TN.

Three environment knobs, all off (develop behavior) by default:

| Variable | Where | Effect |
|---|---|---|
| `TENSILE_STREAMK_MIN_ITERS_PER_CU` | `tensilelite/src/ContractionSolution.cpp`, USO grid snap (develop L7522-7523, L7573) | per-split iteration floor of the snap; develop `8` |
| `ORIGAMI_STREAMK_MIN_ITERS_PER_CU` | `shared/origami/src/origami/streamk.cpp`, `grid_k_split_aware` (develop L494) | per-split floor of the default k-split grid predictor; develop `8` |
| `TENSILE_STREAMK_USO_EXACT_GLOBAL=1` | `tensilelite/src/StreamK.cpp`, `usePerTileSplit` (develop L357) | do not set `MagicShiftItersPerTile` bit 29 when the static tree split is already exact (`grid = tiles*F`, `F | itersPerTile`, whole K units) |

The streamk-grid commit's `TUNE_HIPBLASLT_USO=0|1` handle override is used only for
the USO-off reference arm.

Findings (graph replay, shared inputs, MI355X): with `TENSILE_STREAMK_MIN_ITERS_PER_CU=4`
the USO-on N32 DU256 MT32x32 and N128 MT64x64x256 kernels launch at grid 144, pass the
strict probe, 20-launch determinism and a cancellation-data uniformity test, and produce
output bitwise equal to the USO-off case-study launch. Without the bit-29 elision they are
slower (N32 base +0.60, lean chain +0.76 us; N128 base +0.71 us) because the device runs
the division-based per-tile mapping and the fast-prologue asm guard falls back. With the
elision the non-pointer kernel arguments equal the USO-off launch and timing matches
within noise. Splits down to one iteration validate for DU256/DU512; DU128 with
pre-swizzled scales needs whole two-iteration scale epochs (one iteration is refused by
the USO launch gate).

Build the patched host libraries (`tensilelite-host`, `hipblaslt`, `origami`) and install
the complete consumer prefix at `/opt/rocm`. Keep `CPATH`, `AITER_HIPBLASLT_PATH` and
`HIPBLASLT_TENSILE_LIBPATH` unset. After [asmlab setup](../asmlab/README.md) (its
fixture must read `ASMLAB_T`, `ASMLAB_H1`, `ASMLAB_H2`), from the repository root:

```sh
S=projects/hipblaslt/prototypes/mxfp8-proto/streamk-min-iters
# grid, probe, 20-launch determinism, uniformity (add --data cancel for order-sensitive data)
ASMLAB_T=32 TENSILE_STREAMK_FIXED_GRID=144 TENSILE_STREAMK_MIN_ITERS_PER_CU=4 \
  ASMLAB_DIR=<scratch> ASMLAB_RE='^Cijk_' LD_PRELOAD=<asmlab_shim.so> \
  python3 $S/uniform.py <out.json> --sol <DU256-solution>
# default selection with the Origami floor lowered as well
ASMLAB_T=128 TENSILE_STREAMK_MIN_ITERS_PER_CU=4 ORIGAMI_STREAMK_MIN_ITERS_PER_CU=4 \
  TENSILE_STREAMK_USO_EXACT_GLOBAL=1 <asmlab capture.py> <capdir> hipbmm
# paired replay with shared inputs; ^b0/^b1 clear/set kernarg bit 29, @p preshuffled W
ASMLAB_T=32 python3 $S/pair.py time A=<usooff-cap>:<lean.s> B=<usoon-cap>:<lean.s> \
  B0=<usoon-cap>:<lean.s>^b0 --out <timing.json>
python3 $S/kcompare.py <out.json> <capture-root>   # kernel/grid/non-pointer kernarg diffs
```
