# T512 develop DU128 chain

PyTorch `Y[512,1152] = X[512,5120] @ W[1152,5120].T`, MXFP8 (E4M3, UE8M0 1x32), BF16 out, MI355X.
hipBLASLt descriptor m=1152 (A = weight), n=512, k=5120.
Base: develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. The develop production pick
(Origami, sol 292) is MT128×64×128, 4 waves, PGR2/PLR0 DTL, StreamK per-tile mapping, grid 216
(72 tiles × 3 K-splits). [dev128.yaml](dev128.yaml) regenerates that kernel; its output is
bitwise-equal to the production kernel.

## Chain (asmlab graph replay, one process, FlyDSL real call 12.05 µs)

| Row | µs | Δ µs | Kind |
|---|---:|---:|---|
| Tuned MT32×64×256, 2 waves, grid 288 | 16.33 | — | generated |
| Develop production MT128×64×128, grid 216 | 17.36 | +1.03 | generated (captured code) |
| Same kernel regenerated from `dev128.yaml` (`base.s`) | 17.01 | −0.35 | generated |
| 4-stage LDS ring, prefetch distance 3, one data barrier per iteration (`ring.s`) | 16.88 | −0.13 | asm |
| Last-arrival StreamK reduction (`ring-last-arrival.s`) | 14.33 | −2.55 | asm |
| Partial exchange right after the loop, reload overlapped with epilogue setup (`ring-early.s`) | 14.20 | −0.13 | asm |
| Lean last-arrival store path (`ring-early-lean.s`) | 13.99 | −0.21 | asm |
| Prologue trims: power-of-two XCD divmod, LDS-read setup after first loads (`final.s`) | 13.76 | −0.23 | asm |
| COL16_4R16 preshuffled weights (`final-p.s`) | 13.52 | −0.24 | asm |
| + compact 32×32 weight scales (`final-pc.s`) | 13.54 | +0.02 | asm |

Compact scales alone on `final.s`: 13.74 (−0.02). Diagnostic, wrong output on purpose (owners
skip the StreamK fixup): 12.04 on `base.s`, 11.53 on `ring.s`.

All asm rows pass the strict scale probe and 20-launch bitwise determinism; plain-layout rows
are bitwise-equal to the production output, layout rows are bitwise-equal to each other; every
wrong-scale control fails.

## What remains (≈1.5 µs)

ATT (warm, per-wave medians, ns) of `final.s` vs FlyDSL `t48x64x256_w1x4_nb5_sk1_bd2_xcd`:
prologue 1472 vs 713, MFMA span 5861 vs 7229, median wave total 8966 vs 9748, last wave end
12261 vs 10436. The Tensile waves finish earlier; the gap is the tail of the three-way split-K
reduction: last arrivals store their partial and wait for it (≈0.5 µs), take the counter
(≈0.35 µs), reload the partials (≈0.45 µs) and run the store path. FlyDSL's 48-wide tile keeps
200 workgroups without any K split; MX subtile tiles cannot be 48 wide (odd MIWaveTile).

Negative results (not in the chain): arrive-first counting +0.9 µs, speculative counter peek
+0.7 µs, L2-scope partials +0.1 µs, `sc1`-scope partials/flags ±0, per-tile mapping already set by
the host. On the older d9536a22 MT64×64×256 and MT32×64×256 bases, deeper rings (3–4 stages,
`patch_ring.py`) and compact scale fetch (`patch_scalefetch.py`, `patch_scaleexec.py`) gave
no gain; FlyDSL configured to Tensile's 288-workgroup 32×64 decomposition is slower with 5
stages (20.47 µs) than with 2 (19.48 µs).

## Build

```sh
TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078 \
  python3 projects/hipblaslt/tensilelite/tensilelite/bin/Tensile projects/hipblaslt/prototypes/mxfp8-proto/m512/dev128.yaml \
  <generation-dir> --prebuilt-client=<tensilelite-client>
python3 projects/hipblaslt/prototypes/mxfp8-proto/m512/chain.py <generated MT128x64x128 .s> <output-dir>
```

Replay with [asmlab](../asmlab/README.md) against a `hipb_mm` capture of the develop production
T512 call (`ASMLAB_T=512`); layout rows use `layout_replay.py` (preshuffled weights from
`aiter.ops.shuffle.shuffle_weight(W, (16, 16))`, compact scales `Sw[36, 160]`).

Scripts: `patch_ring_dev.py` (ring; D=3 moves scale loads one iteration earlier),
`patch_lastarrival.py` (`store-first`, `early`, `early-lean`; `arrive` and `-spec`/`-l2` are
the negative variants), `patch_prologue.py`, `patch_preshuffle_dev.py`, `patch_compact_dev.py`.
The last-arrival path is guarded at run time (three splits per tile, per-tile mapping) and the
lean store path (beta 0, no bias/scale vector/activation, no edge tiles); otherwise the stock
code runs. Partials keep the generator's slot layout and slot-order summation.

## close512 follow-up

[close512/](close512/README.md): per-wave last-arrival reduction, permlane16_swap D store and a
StreamK split-init fast path take `final-p.s` from 13.49 to 12.60 µs (FlyDSL 12.05, same
process); a FlyDSL-route chain on a generated no-split MT64×64×256 4-wave kernel (DTV
preshuffled weights, XCD-local mapping, lean store) goes 18.26 → 14.84 µs.

## tile48: FlyDSL's 48×64 tile

[tile48/](tile48/README.md): FlyDSL's `t48x64` 4-wave tile as a TensileLite MT64×48×256 kernel
(MIWaveTile [1,3], 198 WGs, no split), with hand fixes for the generator's missing K-partition-1 B
loads and for mid-group B scales (`v_perm_b32` realignment). With the close512 route features
(DTV weights, lean store, XCD mapping) it runs 13.82 µs vs 14.83 µs for MT64×64 and 12.03 µs for
FlyDSL (same process).
