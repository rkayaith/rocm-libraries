# close512: closing the M=1152 N=512 K=5120 gap (T=512)

PyTorch `Y[512,1152] = X[512,5120] @ W[1152,5120].T`, MXFP8, BF16 out, MI355X. hipBLASLt
descriptor m=1152 (A = weight), n=512, k=5120. Timer: asmlab graph replay (72 rotating weights,
405 MiB, 2 traversals, 5 warmups, 30×5 replays, forward/reverse passes), paired in one process
with shared X/W buffers and the real FlyDSL call (`chain_replay.py`, the layout fixture of
`layouts/layout_replay.py` with a `P` label prefix for preshuffled-weight contexts).
Labels: "independent" = our own asm on the t512 Tensile kernel; "from FlyDSL" = a FlyDSL
feature (`t48x64x256_w1x4_nb5_sk1_bd2_xcd`) ported onto a TensileLite-generated kernel.

## Main table ([final-close512.json], one process, GPU 1 idle: [idle-final.txt])

| Row | µs | Δ µs | Kind | Origin |
|---|---:|---:|---|---|
| t512 final chain, COL16_4R16 preshuffled weights (LDS-staged) (`final-p.s`) | 13.49 | — | asm | — |
| Per-wave last-arrival reduction: no barriers / LDS broadcast, byte-packed per-wave counters (`p-pw.s`) | 13.16 | −0.33 | asm | independent |
| D store as 4 dwordx4 per lane via `v_permlane16_swap` (`p-pw4.s`) | 12.76 | −0.40 | asm | independent |
| Prologue: F==3 StreamK split-init fast path (no float-reciprocal divisions) (`p-pw4-sk.s`) | **12.60** | −0.16 | asm | from FlyDSL (fast prologue) |
| FlyDSL route R0: TensileLite MT64×64×256 MIWaveTile [1,4] MIWaveGroup [4,1] (4 waves, each 16 weight rows), DU256, PGR2, no split, 144 WGs (`f44.s`) | 18.26 | | generated (TensileLite + gate lift) | from FlyDSL (no split-K, 4 waves w1x4) |
| R1: direct-to-VGPR preshuffled weights, 2 VGPR buffers, A out of LDS (`f44-dtv.s`) | 16.16 | −2.10 | asm | from FlyDSL (bd2) |
| R2: XCD-local tile mapping, host kernarg WGMXCC=8, WGM=6 (same code) | 15.41 | −0.75 | generated code, host parameter | from FlyDSL (`_xcd`) |
| R3: lean no-split store (alpha, bf16, 4 dwordx2 per lane; stock epilogue bypassed) (`f44-dtv-ls.s`) | 14.84 | −0.57 | asm | from FlyDSL (short epilogue) |
| FlyDSL `t48x64x256_w1x4_nb5_sk1_bd2_xcd` (real call) | **12.05** | | | |

Max forward/reverse order spread 0.08%. Independent chain ends 0.55 µs above FlyDSL; the FlyDSL
route ends 2.79 µs above FlyDSL.

Validation: every row passes the strict probe (rel L2 1.66e-3, per-element bound) and 20-launch
bitwise determinism; all rows of each base are bitwise-equal to their capture output
(`bitwise_equal_capture: true`; the fixed-reducer split rows below change the K split and are
not). Wrong-scale controls (weight scales shifted by one byte) fail for every row: rel L2 1.19
for `p-pw`, `p-pw4`, `p-pw4-sk`, `p-pw4-sk-dtv`, `f44-dtv-ls` ([final-negative.json]),
`f44-dtv` ([f44-dtv-neg.json]); plain-layout `pw4` 1.55. All timed `.s` are reproduced byte for byte by
[build.py](build.py) (33 kernels, [kernel-hashes.txt]).

## Further rows (each a paired A/B against its predecessor, same process)

| Attempt | µs (vs predecessor) | Δ µs | Kind | Origin |
|---|---:|---:|---|---|
| Plain-layout chain: t512 final → per-wave last arrival → dwordx4 store ([pw-q.json]) | 13.84 → 13.52 → 13.32 | −0.32, −0.20 | asm | independent |
| DTV weights on the t512 chain kernel instead of its 4-stage LDS ring (paired vs LDS-staged preshuffle `p-pw4-sk`, [chain-dtv.json]) | 15.20 (12.59) | +2.61 | asm | from FlyDSL (bd2) |
| Fixed reducer: uneven K split 12/12/16, short peers store + signal, long slot reduces | 13.80 / 13.45 atomic poll (13.11) | +0.34 | asm | independent |
| Reduce-scatter: each of the 3 slots reduces and stores 1/3 of the tile | 16.43 / 13.49 atomic poll (13.10) | +0.39 | asm | independent |
| Partial stores straight from AGPRs | 13.33 (13.10) | +0.23 | asm | independent |
| L2-scope partials / `sc1` loads / `sc0` loads / `sc1` stores | 13.68 / 13.23 / 13.19 / 13.20 (13.13) | +0.06…+0.55 | asm | independent |
| Hazard `s_nop` trim / acc reads interleaved with partial stores | 13.09 / 13.09 (13.13) | −0.04 each | asm | independent |
| WGM==3 tile-mapping fast path | 13.25 (13.19) | +0.06 | asm | from FlyDSL (fast prologue) |
| StreamK grid 256 (all CUs, global mapping; synthesized capture), no-fixup floor | 13.25 vs 11.37 at grid 216 | | diag | independent |
| R2 variants WGM/WGMXCC = 8/8, 18/8, 2/8, 1/8, 8/1 ([f44-xcc.json]) | 15.46, 15.46, 15.72, 16.50, 16.61 (16.16) | | host parameter | from FlyDSL |
| R4: DTV prefetch distance d (4 VGPR buffers, 4× unrolled loop) + N-stage B/scale ring, WAR barriers dropped: d2/N3, d2/N4, d3/N4, d3/N5, d3/N6 ([f44-nobar.json]) | 15.55, 14.87, 14.86, 15.22, 15.60 (14.84) | ≥ +0.02 | asm | from FlyDSL (nb5, deeper weight prefetch) |
| R4 variants: d3 at iteration start, d2/d3 after the B loads, N-stage ring with WAR barriers ([f44-d3.json], [f44-de.json], [f44-ring.json]) | 15.16, 14.88, 14.91, 15.15–15.58 (14.83) | ≥ +0.04 | asm | from FlyDSL |
| R5: power-of-two WGM fast path (WGM 8) ([f44-pro.json]) | 14.91 (14.89) | +0.02 | asm | from FlyDSL (fast prologue) |
| Diag: weights re-read from one K slice (wrong output) / activations same | 11.36 / 15.77 (14.88) | | diag | |

## What the ATT and diagnostics show

- **Independent chain.** ATT of the per-wave kernel: the last arrival now ends 2.7 µs after its
  last MFMA (4.25 µs before): partial store issue 0.57 µs (acc reads + 8 dwordx4), store drain
  0.62, counter atomic round trip 0.51, reload issue and wait ≈0.7, sum and store ≈0.4. All
  three slots of a tile finish their K range at the same time, so this chain is on the critical
  path whatever the protocol: designating a reducer (uneven split) or sharing the reduction
  (reduce-scatter) both cost more than they save, and none of the cache-scope variants shortens
  the drain. The no-fixup floor of the same kernel is 11.37 µs.
- **FlyDSL route.** On `f44-dtv-ls` the median wave spends 1.39 µs in the prologue, 1.25 to the
  first MFMA, 9.35 in the MFMA span and 0.80 after it (FlyDSL: 0.71 / 1.39 / 7.23 / 0.34). The
  span is waiting on weights: with weights re-read from one K slice the kernel runs 11.36 µs,
  below FlyDSL. It is not prefetch depth: three iterations of weights in flight, a 6-stage
  activation ring and dropping both write-after-read barriers per iteration remove the vmcnt
  stalls but not the time (ATT `c512-d3r4`: the wait moves to the barriers). It is not L2 traffic
  either: FlyDSL has twice the L2 misses (TCC_MISS 414k vs 211k, EA read requests 405k vs 202k;
  [pmc]).

## FlyDSL 64(W)×48(T) tile and unshuffled scales

- The 48-wide tile does not generate in develop TensileLite. Gates hit, in order:
  `UseSubtileImpl=1 with MX datatype requires even MIWaveTile, got [1, 3]` (lifted: waves port
  plus an env bypass, [tensilelite-close512.diff](patches/tensilelite-close512.diff));
  `UseSubtileImpl=1 hits the subtile GR K-partition bug on tensor B: loadRatioGR=2.0 with
  localSubtileGrid=[3, 2]` at DU256 (known bug, pending `fix_subtile_gr_missing_k_partition`);
  DU128 instead takes the dual-period path, which asserts `prefetchNextPartition requires more
  than one partition`; `UseSubtileImpl=0` is rejected with `gfx950 MX requires UseSubtileImpl`.
  Bypassing the K-partition gate generates a kernel that faults the GPU (memory access fault in
  the client). Structurally, HostPreSwizzle scales come in 32-row groups: the generated MXSB tile
  offset is `WG1 * roundup(48/32) = 2` groups, but a 48-row tile starts mid-group for odd WG1, and
  the MFMA scale `op_sel` is static, so odd tiles need a runtime byte realignment.
- Unshuffled (row-major) MX scales are rejected for every gfx950 MX kernel:
  `MXScaleFormat=NoSwizzle is not implemented for UseSubtileImpl=1 (the subtile scale group span
  assumes the swizzled layout)`. The 48-wide tile and the unshuffled-scale asm path moved to the
  `tile48` worker; no shuffled-vs-unshuffled pair was measured here.
- MT64×64 w4x1 needs only the waves lift (A axis MIWaveTile 1 with 4 waves); it generates and
  passes the client's strict probe ([gen-f44.log]).

## Attribution

FlyDSL's 4.28 µs lead over the tuned hipBLASLt kernel (t512) is now 0.55 µs on the independent
chain: the remaining 0.55 µs is the three-way split-K reduction tail (store, drain, counter
round trip, reload: ≈2.7 µs on the last arrival, partly hidden behind the other tiles), which
FlyDSL's no-split tile does not pay. Porting FlyDSL's own decomposition instead recovers 3.42 µs
of the 6.21 µs the generated no-split kernel loses (DTV weights 2.10, XCD-local mapping 0.75,
short epilogue 0.57); the remaining 2.79 µs on that route is the weight stream feeding the MFMA
loop (11.36 µs with cache-resident weights), not prefetch depth, LDS ring depth, barriers or
prologue length (all measured at ≤ ±0.05 µs or worse).

## Artifacts

- Builder [build.py](build.py) (inputs: t512 `final.s`, `final-p.s`, generated `f44.s`), patches in
  [patches/](patches/): `patch_pw.py`, `patch_pro2.py`, `patch_fr.py`, `patch_rs.py`, `patch_dtv.py`
  (t512 kernel); `patch_dtv44.py`, `patch_dtv44d.py`, `patch_ring44.py`, `patch_lean44.py`,
  `patch_pro44.py` (f44); generator config [f44.yaml](patches/f44.yaml), 64×48 attempt
  [fly48.yaml](patches/fly48.yaml), generator diff [tensilelite-close512.diff](patches/tensilelite-close512.diff)
  (waves lift ported to develop + `C512_ODD`/`C512_KBUG` gate bypasses). Analysis helpers
  `att_tail.py`, `att_blocks.py`, `att_lines.py` (ATT PCs → `.s` lines), `pmc.sh`, `import_lib.py`
  (develop-install with one exact-size solution), `chain_replay.py`.
- Captures (remote `round5/close512/cap/`): `f44` (hipb_mm through `lib-f44`, grid 144); `f44wAxB`
  are `f44` with kernarg WGM word = A | B<<16 (CU count 0, except `w8x1`: 256); `g256s` is
  `develop-prod-t512` with grid/skGrid 256 and SKItersPerWG 10. The t512 chain rows use
  `develop-prod-t512`.
- Sources: rocm-libraries develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c` TensileLite (copy
  in `tlsrc/`, git base + the diff above); develop hipBLASLt install `/rebase/develop-install`
  (`libhipblaslt.so` `b51bba51…`); FlyDSL 0.4.0. The generator client must use the develop
  `libtensilelite-host` (`LD_LIBRARY_PATH=/rebase/build-develop/tensilelite`); the container's
  `/opt/rocm` copy segfaults.
- Container `rkayaith-aiter-custom-hipblaslt-image-proto-r5-close512` (image
  `rkayaith-proto-r5-close512:base`, a commit of the r5-t512 container), GPUs 1 (`15:00.0`) and 5
  (`95:00.0`); timing on GPU 1 only, generation on GPU 5. Stopped and retained. GPU 4 not used.

## Build

```sh
python3 m512/chain.py <generated MT128x64x128 .s> <t512-out>          # final.s, final-p.s
# f44.s: develop TensileLite with patches/tensilelite-close512.diff applied, then
TUNE_MX_PROBE=1 COMPRESS_BF16_TOL=0.0078 python3 tensilelite/bin/Tensile m512/close512/patches/f44.yaml <gen-dir> \
  --prebuilt-client=<tensilelite-client>
python3 m512/close512/build.py <t512-out>/final.s <t512-out>/final-p.s <generated MT64x64x256 .s> <out>
```

Helpers (asmlab container, `cwd /workspace`) are in `tools/`; `tools/chain_replay.py` runs the
paired timings (`P`-prefixed contexts use `shuffle_weight(W, (16, 16))` weights).
