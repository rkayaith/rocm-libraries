# tile48: FlyDSL's 48×64 4-wave tile in hipBLASLt (T=512)

PyTorch `Y[512,1152] = X[512,5120] @ W[1152,5120].T`, MXFP8, BF16 out, MI355X (gfx950).
hipBLASLt descriptor m=1152 (A = weight), n=512 (B = tokens), k=5120. FlyDSL's `t48x64` tile is
48 tokens × 64 weight rows, so in hipBLASLt terms it is **MT64x48** (MT0 = 64 weight rows,
MT1 = 48 tokens): MIWaveTile [1,3], MIWaveGroup [4,1], each wave 16 weight rows × 48 tokens
(6 MFMA 16×16×128 per DU256 iteration), 18 × 11 = 198 WGs, no K split. The last N tile has 32
valid tokens.

Timer: asmlab graph replay through close512's `chain_replay.py` (72 rotating weights, 405 MiB;
2 traversals, 5 warmups, 30×5 replays, forward/reverse passes). All rows share X/SX and the
rotating W/SW slots (`P` rows get the COL16_4R16 copy of the same weights); FlyDSL is the real
call. Two separate processes on GPU 0 ([final1.json](results/final1.json),
[final2.json](results/final2.json)); each Δ is against the previous row in the same process.

| Row | µs (proc 1 / 2) | Δ µs | Kind |
|---|---:|---:|---|
| R0 route base: TensileLite MT64x64x256 MIWT [1,4] MIWG [4,1], DU256, PGR2, no split, 144 WGs (close512 `f44.s`) | 18.27 / 18.24 | — | generated |
| R1 TensileLite MT64x48x256 MIWT [1,3] + fixes for blockers (b), (c) (`t48-fix.s`), 198 WGs | 17.14 / 17.12 | −1.13 / −1.12 | generated + asm |
| R2 ghost rows 48–63 out of range: B traffic is 48 rows, as in FlyDSL (`t48-ng.s`) | 17.13 / 17.12 | −0.01 / −0.00 | asm |
| R3 direct-to-VGPR preshuffled weights, 2 VGPR buffers (`t48-dtv.s`) | 15.71 / 15.73 | −1.42 / −1.38 | asm (port of close512 `patch_dtv44`) |
| R4 lean no-split store (`t48-dl.s`) | 15.02 / 15.04 | −0.69 / −0.69 | asm (port of close512 `patch_lean44`) |
| R5 XCD-local tile mapping: kernarg WGM 6, WGMXCC 8 (same code as R4) | 13.88 / 13.87 | −1.14 / −1.17 | host parameter |
| R6 4-buffer DTV, distance 2, + 3-stage B/scale LDS ring (`t48-d2r3l.s`, WGM 6/8) | 13.82 / 13.83 | −0.06 / −0.04 | asm (close512 `patch_dtv44d`, `patch_ring44`) |
| Reference: MT64x64 with R3–R5 (close512 `f44-dtv-ls.s`, capture `f44w6x8`) | 14.84 / 14.82 | | asm |
| FlyDSL `t48x64x256_w1x4_nb5_sk1_bd2_xcd` (real call) | **12.03 / 12.04** | | |

Max forward/reverse order spread 0.12%. At equal features (DTV, lean store, XCD mapping) the
48-row tile is **0.96 µs** faster than the 64×64 route (14.84 → 13.88, same process). Remaining gap
to FlyDSL: **1.79 µs** (R6).

Other variants (paired, same process as R0–R4, default mapping; [time-chain1.json](results/time-chain1.json),
[time-chain2.json](results/time-chain2.json); XCD sweep [time-xcc.json](results/time-xcc.json)):

| Variant | µs | vs |
|---|---:|---|
| 4-buffer DTV distance 2 / 3, lean (`t48-d2l`, `t48-d3l`) | 15.25 / 15.46 | R4 15.03 |
| + B/scale ring: d2/N3, d2/N4, d3/N4 (`t48-d2r3l`, `t48-d2r4l`, `t48-d3r4l`) | 15.04, 15.43, 15.58 | R4 15.03 |
| WGM/WGMXCC 8/8, 11/8, 2/8 (R4 code) | 13.98, 14.19, 14.60 | R5 13.87 |
| d3/N4 ring at WGM 6/8 | 14.32 | R5 13.87 |

## Blockers and what it took

- **(a) Even-MIWaveTile rule for MX subtile.** `Solution.py` rejects MIWT [1,3]. Generator: close512's
  `C512_ODD=1` bypass (its `tensilelite-close512.diff`, unchanged; tile48 adds no generator edits).
  The kernel then generates (`t48-gen.s`); the generator's client run crashes, and through
  `hipb_mm` the unfixed scale offset of (c) points past the end of the scales.
- **(b) GR K-partition gate.** With 3 B subtiles per K partition and 2 subtiles per cooperative
  load, the generator (`C512_KBUG=1` bypass) emits only the K-partition-0 B loads: the second load's
  rows 48–63 overwrite k1 slot 0, and the k1 loads are never emitted (the `vmcnt` bookkeeping still
  counts 4 B loads). Fix in asm (`patch_t48fix.py`): use f44's B LDS layout (4 slots per K
  partition, k1 at +8192, so the ghost rows land in an unread slot); emit the two k1 loads at f44's
  positions (m0 +8064/+12160, global `offset:128`); remap the B k1 LR offsets 6144/8192/10240 →
  8192/10240/12288. The B region grows from 12 to 16 KB: LDS block 36864 → 40960, MXSA/MXSB LDS
  bases +4 KB, LDS 73728 → 81920 B. The load sequence is then f44's, instruction for instruction.
  R2 makes the ghost lanes out of range (waves 2–3 of the two `s75` loads use `v7 + 2^31`).
- **(c) Scales only in host-preswizzled 32-row groups.** The generator offsets the B-scale tile by
  `WG1 × roundup(48/32) = 2` groups. That is wrong for every 48-row tile and reads past the end of
  the scales for WG1 ≥ 8 (the memory fault). Odd tiles start mid-group and the MFMA `op_sel` is
  static. Fix in asm (`patch_t48fix.py`): group base `(3·WG1) >> 1`; after every B-scale
  `ds_read_b32` pair, two `v_perm_b32` with per-WG selectors realign the bytes so the generated
  `op_sel` stays valid. Even WG1: identity. Odd WG1: `d0 = [g0b1, g1b0, g0b3, g1b2]`,
  `d1 = [g1b1, -, g1b3, -]`. The permutes sit before the first consuming MFMA or before the block
  exit, so every path permutes once. Cost: 2 VALU + `s_nop 2` per iteration (one pair).
  NoSwizzle row-major scales were not needed.
- **TensileLite client segfault during generation.** It loads the `/opt/rocm`
  `libtensilelite-host` (close512 note). The kernel was validated through `hipb_mm` instead
  (private install: develop install + this one solution).

## Validation

- Every row passes the strict probe (rel L2 1.66e-3, per-element bound 0.48) and 20-launch
  bitwise determinism, and is bitwise-equal to the f44 output (`out_sha256 5899032e…`; no split,
  same K order) ([chk-t48a.json](results/chk-t48a.json), [chk-ring.json](results/chk-ring.json),
  [chk-dl.json](results/chk-dl.json), [chk-xcc.json](results/chk-xcc.json)).
- Negative controls fail: weight scales rolled by one byte, every row R1–R6 and variant, rel L2
  1.19 ([neg-chain.json](results/neg-chain.json)); `t48-fix-neg.s` (identity selector on odd tiles)
  rel L2 0.82 ([neg-t48a-sel.json](results/neg-t48a-sel.json)).
- The lean store path is taken: `s_endpgm` before its first store fails the check
  ([diag-dl.json](results/diag-dl.json)).
- GPU 0 idle before each timed set (0%, 0% VRAM).

## What ATT shows

Warm iteration 4, per-wave medians in ns ([att/](results/att/); FlyDSL from t512 `att/f0`):

| Kernel | prologue | first data | MFMA span | post-MFMA | last wave end |
|---|---:|---:|---:|---:|---:|
| R1 `t48-fix` | 1386 | 1275 | 10977 | 1513 | 15831 |
| R4 `t48-dl` | 1436 | 1750 | 9313 | 785 | 14026 |
| FlyDSL | 713 | 1386 | 7229 | 341 | 10436 |

Per-wave cycles, R4 vs FlyDSL: `vmcnt` waits 8597 vs 719, `s_barrier` 4403 (4 per iteration) vs
1581 (about 1 per iteration), VALU 450 vs 1095 instructions. The generated loop waits for
memory; FlyDSL's data has arrived. Deeper prefetch on the generated schedule (`t48-d3r4l`) cuts
the `vmcnt` waits to 2210 cycles but raises load-issue stalls (LDS-DMA 5504, DTV 3618 cycles) and
adds 474 SALU instructions per wave for the ring counters, so it is slower. The R5 ATT (13.2 µs
median wave) does not show the XCD mapping gain; ATT replays with 8 slots and perturbs L2.

## Attribution

FlyDSL's lead over the 64×64 route base is 6.24 µs (18.27 → 12.03). Its 48-row tile accounts
for 1.13 µs as generated (0.96 µs at equal DTV/lean/XCD features), preshuffled direct-to-VGPR
weights for 1.42 µs, the short epilogue for 0.69 µs and XCD-local tile mapping for 1.14 µs;
exact 48-row B traffic and deeper weight/B prefetch on the generated schedule add ≤ 0.06 µs.
The remaining 1.79 µs is FlyDSL's loop and prologue structure: in ATT its MFMA span is 2.1 µs
shorter per wave (memory waits 719 vs 8597 cycles, one barrier per iteration instead of four) and
its prologue 0.7 µs shorter.

## Artifacts and provenance

- Builder [build.py](build.py) regenerates all 15 timed/negative `.s` from `t48-gen.s` byte for
  byte ([kernel-hashes.txt](results/kernel-hashes.txt)). Patches in [patches/](patches/):
  `patch_t48fix.py` (blockers b, c; `--neg`), `patch_ghost.py`, and tile48 ports of close512's
  `patch_dtv44`/`patch_dtv44d`/`patch_lean44`/`patch_ring44` (`patch_dtv48.py`, `patch_dtv48d.py`,
  `patch_lean48.py`, `patch_ring48.py`; changes: register header, temp SGPR, 3 N tiles, 48-row
  N start, D range check for the partial tile). [xcc_cap.py](xcc_cap.py) writes the WGM/WGMXCC
  kernarg word into a capture copy. close512 originals in [../close512/patches](../close512/patches).
- Generation: [t48.yaml](t48.yaml) (close512 `f44.yaml` with MIWT [1,3]), [gen.sh](tools/gen.sh)
  (`C512_ODD=1 C512_KBUG=1`), TensileLite develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c` +
  close512's diff ([tensilelite-close512.diff](../close512/patches/tensilelite-close512.diff), identical to
  `tensilelite-close512.diff`). Base kernel `t48-gen.s` sha256 `7764fb7b6a85…`.
- Capture: [mkcap.sh](tools/mkcap.sh) → `import_lib.py` (develop install `/rebase/develop-install` with
  this kernel as the only MX-F8 Bias_SAB solution; `libhipblaslt.so` `b51bba51…`, `.co`
  `a2822bb2…`) → asmlab `capture.sh` via `hipb_mm` (`cap/t48a`, grid 198, block 256, kernarg WGM
  word `0x40010006`; [cap-t48a-info.json](results/cap-t48a-info.json)). XCD captures `t48wAxB`
  are copies with word `A | B<<16`. Timing/check wrapper [cr.sh](tools/cr.sh) around close512's
  [chain_replay.py](../close512/tools/chain_replay.py). f44 rows use close512's `cap/f44`, `cap/f44w6x8` and
  `kernels/f44.s` (`8fffd484e347…`), `f44-dtv-ls.s`. FlyDSL 0.4.0.
- Remote: `/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round5/tile48`.
  Container `rkayaith-aiter-custom-hipblaslt-image-proto-r5-tile48` (image
  `rkayaith-proto-r5-close512:base`), GPUs 0 (`05:00.0`, all timing and generation) and 2
  (`65:00.0`, unused); mounts round5/t512 at `/workspace`, round5/tile48 at `/workspace/tile48`,
  rebase and close512 read-only. Stopped and retained; GPUs 0 and 2 idle afterwards. GPU 4 not used.
