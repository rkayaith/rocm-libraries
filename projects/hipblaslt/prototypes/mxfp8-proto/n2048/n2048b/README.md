# n2048b: M=1152 N=2048 K=5120, beating FlyDSL with a FlyDSL-structured K loop on hipBLASLt's kernel

PyTorch `Y[2048,1152] = X[2048,5120] @ W[1152,5120].T` (T=2048, H1=5120, H2=1152), MXFP8 (E4M3, UE8M0 scales), BF16 output. hipBLASLt descriptor dimensions: M=1152 (A = weights, preshuffled COL16_4R16 in the chain rows marked p), N=2048 (B = tokens), K=5120. Tile names are hipBLASLt `MT<M tile>x<N tile>x<DepthU>`: MT128x96x256 = 128 weight rows × 96 tokens × 256 K, which is FlyDSL's `t96x128x256`.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950), timing and profiling on physical GPU 6 (PCI `0000:e8:00.0`), development on shared GPU 7. Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-n2048b` (round7 env image `sha256:df83b293…`; hipBLASLt TheRock CI develop e20e1a01 `libhipblaslt.so` `5a87cb01…`, AITER 78f41670, FlyDSL 0.4.0, asmlab harness 62827327).

## Answer

The last chain B kernel of round 6 (24.30 µs) trailed FlyDSL (23.3–23.5 µs) by 0.8–1.0 µs. Four changes bring the hipBLASLt-based kernel to **20.77–20.79 µs, 2.57–2.73 µs faster than FlyDSL** in the same paired runs:

1. Finish the under-implemented epilogue steps the FlyDSL way: enter the lean store straight from the last K iteration (−0.42..−0.45), and write the output as whole lines from an LDS-staged tile (−0.34..−0.37).
2. Re-emit the K loop with FlyDSL's structure: one barrier per K tile, weights 2 K tiles ahead in 3 register buffers (FlyDSL `bd2`), activations through an LDS ring with LDS-read prefetch, whole-K scale panels (FlyDSL `scale_preload`), 3 LDS stages (FlyDSL `nb3`). The decisive part is the weight lookahead: with weights only 1 tile ahead each K tile waits ~900 cycles for its weights (thread trace).
3. Replace the generic prologue with closed-form setup for this launch (−0.94..−0.99).

The final kernel reads exactly the same bytes from beyond L2 as the generated kernel (55.7 MB per call, L2 hit 0.75); FlyDSL reads 61.7 MB. Its K loop is 29% shorter than FlyDSL's (25860 vs 36314 cycles per wave): FlyDSL spends ~10k cycles per wave more in VALU and LDS instructions (per-tile scale byte reads and their address arithmetic), while our loop is bounded by memory-instruction issue back-pressure.

## Chain (paired runs, gate PASS; [final1](results/final1.json), [final2](results/final2.json) (reversed variant order), [final3](results/final3.json) (subset))

Timer: asmlab graph replay, 72 rotating weight slots (419 MiB; every variant's kernargs carry 72 distinct W and SW pointers, `slot_check` in each JSON), 2 traversals, 5 warmups, 30 samples × 5 replays, forward and reverse passes, median of pass medians (max order spread 0.87%). All rows share one X/SX allocation and the same W/SW slots; FlyDSL (real AITER call `t96x128x256_w1x4_nb3_sk1_bd2_xcd`) reads the same X bytes and the same preshuffled W slot tensors (asserted byte-equal to its own fixture; its scale tensors are its own format). Power at the 1000 W cap (median 981–988 W, max 1014 W), shader clock median 2181–2188 MHz.

| Row | Kernel | Kind | µs (final1 / final2 / final3) | Δ µs |
|---|---|---|---:|---:|
| hipbmm default (MT96x128x128, StreamK grid 192) | `prod` | shipped library | 28.94 / 28.95 / – | |
| `tuned-kernels`: MT128x96x256, 4 waves `MIWaveGroup` [4,1] (round 6) | `tuned` | TensileLite | 25.71 / 25.73 / – | −3.23 / −3.21 |
| + `preshuffle-to-registers`, `load-spread`, `lean-epilogue`, `wide-output-store` (lane swap) (round 6 chain B end) | `x4` | hand-patched assembly | 24.29 / 24.30 / 24.31 | −1.43 / −1.43 |
| + `lean-epilogue` completed: lean store entered straight from the last K iteration (no tail-loop/GSU/post-loop selection, no epilogue kernarg loads or guards), last token tile (32 of 96 valid) clipped by the D SRD bounds instead of the stock epilogue | `d` | hand-patched assembly | 23.84 / 23.88 / – | −0.45 / −0.42 |
| + `wide-output-store` done FlyDSL's way (replaces the lane swap): tile staged in LDS, every store instruction writes 4 whole 256-byte token rows | `ds` | hand-patched assembly | 23.51 / 23.51 / 23.53 | −0.34 / −0.37 (−0.78 vs `x4` in final3) |
| + `prefetch-lookahead`: K loop re-emitted with one barrier per K tile, weights 2 K tiles ahead in 3 register buffers (FlyDSL `bd2`), activations in a 2-stage LDS ring read one tile ahead, per-tile scales as generated | `e2t` | hand-written loop (assembly) | 21.91 / 22.04 / 22.03 | −1.60 / −1.47 / −1.50 |
| + `scale-preload`: whole-K scale panels in LDS (weights: each wave its own 32-row group, 5 × 1 KB; tokens: 3 × 5 KB shared), per-tile scale loads removed | `e2d` | hand-written loop | 21.66 / 21.78 / – | −0.24 / −0.26 |
| + `lds-ring`: 3 activation stages, loads 3 tiles ahead of the MFMA (FlyDSL `nb3`) | `e3` | hand-written loop | 21.72 / 21.76 / – | +0.06 / −0.01 |
| + `specialized-prologue`: generic prologue (~4030 cycles to the first load) replaced by closed-form setup (~870 cycles), first two weight K tiles issued first | `e3ws` | hand-patched assembly | **20.77 / 20.78 / 20.79** | −0.94 / −0.99 (−1.24 vs `e2t` in final3) |
| FlyDSL (real call, same X and W buffers) | | | 23.34 / 23.50 / 23.52 | |

`e3ws` − FlyDSL: −2.57 / −2.72 / −2.73 µs. Every row passes the strict probe (rel L2 1.66e-3, every element within bound, all slots), 20-launch bitwise determinism, and is bitwise equal to the production `hipb_mm` output (`d7850f143f08a243`); the wrong-weight-scale control fails for every row (rel L2 1.22, [final-neg.json](results/final-neg.json)).

The `lds-ring` step is within noise on this chain position but is worth −0.33 µs after the specialized prologue (`f3` 20.66 vs `f2` 20.99 with 2 stages, [sw1](results/sw1.json)).

## Why the loop rewrite wins: decomposition (paired, [e1](results/e1.json), [e2](results/e2.json), [rep1–3](results/rep1.json))

Same emitted loop, varying one parameter at a time (S = activation LDS stages, D = weight register lookahead in K tiles, scales per tile or preloaded); µs, ranges over the paired runs that contain the variant:

| Variant | S | D | scales | µs |
|---|---:|---:|---|---:|
| `e1` | 2 | 1 | per tile | 28.72 / 28.74 |
| `e1p` | 2 | 1 | preload | 26.64 |
| `e31t` | 3 | 1 | per tile | 28.72 |
| `e31p` | 3 | 1 | preload | 26.77 |
| `e2t` | 2 | 2 | per tile | 21.83 – 22.04 |
| `e2d` | 2 | 2 | preload | 21.45 – 21.78 |
| `e3t` | 3 | 2 | per tile | 21.61 / 21.95 |
| `e3` | 3 | 2 | preload | 21.49 – 21.80 |
| generated loop (`ds`, D = 1 with half-tile waits, 4 barriers per K tile) | 2 | 1 | per tile | 23.48 – 23.54 |

With one barrier per K tile and D = 1, the single wait at the top of each K tile has to cover every load of the previous K tile, so each tile exposes the weight latency (28.7 µs, worse than the generated loop's split waits). D = 2 removes it (−5 to −7 µs). Thread trace, `e31p` (D = 1) vs `e3` (D = 2), per wave ([att/e31p](results/att/e31p/summary.txt), [att/e3](results/att/e3/summary.txt)): `s_waitcnt vmcnt` 18754 → 233 cycles (36% of wave time → 0.6%), MFMA span 40578 → 25878 cycles; the cost moves to load-issue back-pressure (weight loads 5878 → 9172 stall cycles, LDS-DMA 3443 → 5275). FlyDSL's own ablation agrees: `bd1` instead of `bd2` costs it 2.1 µs (round 6).

## Verification of the speed-up

- Repeated paired runs with different compositions (rep1–3, final1–3, sp1, sw1, wg1, fe1–2): FlyDSL 23.30–23.53 µs; generated-loop `ds` 23.48–23.54; `e3` 21.49–21.80; final `e3ws` 20.72–20.79.
- Counters (rocprofv3, 48 eager calls cycling over the 72 slots, per-dispatch medians; [pmc](results/pmc)):

| | `ds` (generated loop) | `e3` | `e3ws` (final) | FlyDSL |
|---|---:|---:|---:|---:|
| read requests beyond L2 (`TCC_EA0_RDREQ`), all DRAM-tagged | 435.9k | 436.7k | 436.2k | 482.7k |
| bytes beyond L2 per call | 55.7 MB | 55.7 MB | 55.7 MB | 61.7 MB |
| L2 hit rate | 0.752 | 0.754 | 0.753 | 0.723 |
| mean EA read latency, cycles | 664 | 645 | 649 | 825 |

  The new loop reads exactly the bytes the generated kernel reads; unique input is ~16.9 MB (weights 5.9 MB, activations 10.5 MB, scales), and the 419 MiB weight rotation exceeds the 256 MB MALL, so every call streams its weights from HBM. No caching or rotation artifact.
- Rotating slots: for every variant and for FlyDSL, the kernargs of the 72 slots carry 72 distinct W and SW pointers; each graph replays every slot twice.

## Thread trace (GPU 6, warm dispatch 5; per-wave median cycles at ~2.15 GHz)

| Kernel | start → first VMEM | → first MFMA | MFMA span | last MFMA → end | wave lifetime |
|---|---:|---:|---:|---:|---:|
| `x4` (round 6 end) | 3788 | 1594 | 39930 | 3572 | 48622 |
| `ds` | 3796 | 1534 | 36188 | 1958 | 43378 |
| `e31p` (D = 1) | 4104 | 5072 | 40578 | 1804 | 51638 |
| `e3` | 4030 | 6050 | 25878 | 1838 | 37748 |
| `e3ws` (final) | 866 | 5354 | 25860 | 1950 | 33980 |
| FlyDSL | 1172 | 6548 | 36314 | 1068 | 45054 |

Per instruction class, cycles per wave (final vs FlyDSL, [att/e3ws](results/att/e3ws/summary.txt), [att/fly](results/att/fly/summary.txt)): weight loads 10814 vs 4093, LDS-DMA 5281 vs 2243 (issue back-pressure), MFMA 9372 vs 13014, VALU 1787 vs 11105, LDS 2959 vs 8020, SALU 1379 vs 2541, vmcnt waits 536 vs 299, barriers 771 vs 2123. FlyDSL issues 1923 VALU per wave (scale-address arithmetic, 70 `ds_read_u8` per wave for byte-wise scales) against our 250; our scales are read as one dword per lane per K tile from the panels. Single-dispatch trace timing exaggerates the gap (16.7 vs 21.7 µs last wave end) compared with the replay timer.

## Ideas tried and their Δ (paired)

| Idea | Change | Δ µs | Verdict |
|---|---|---:|---|
| Alpha multiply and `+0.0` kept in the lean store | `d` with alpha (`n8-da`) | +0.15 | dropped for this launch (alpha = 1; production needs a runtime guard) |
| Weight lookahead 1 → 2 K tiles | `e31p` → `e3` | −5.0 | the decisive step |
| Scale preload at D = 1 / D = 2 | `e1` → `e1p` / `e2t` → `e2d` | −2.1 / −0.25 | kept |
| 3 vs 2 LDS stages | `e2d` → `e3` / `f2` → `f3` | ±0.06 / −0.33 | kept (FlyDSL `nb3`) |
| Specialized prologue | `e3` → `e3s` | −0.71 | kept |
| First weight tiles issued before panels and activations | `e3s` → `e3ws` | −0.05 | kept (noise-level) |
| Accumulators in VGPRs (FlyDSL) | `e3ws` → `e3vws`; `e3` → `e3v` | −0.02 / ±0.4 | no gain, not kept |
| Convert straight from VGPR accumulators, no copies or `s_nop` | `f3` → `f3e` | +0.07 / −0.01 | no gain |
| VMEM load placement: first load after MFMA 0 / 1 / 4, evenly spread, 3 LDS reads per MFMA | `f3l0`, `f3l4`, `f3ev`, `f3ev0`, `f3r3` | +0.05 to −0.03 | no gain |
| Workgroup mapping: WGM 2 / 4 / 6 / 8 / 11 / 22, no XCD remap | `f3g*`, `f3x1*` | +0.31 / +0.21 / −0.05 / 0 / 0 / +1.64, XCD remap off +0.45 | WGM 8 + XCD remap (as captured) kept |
| Stream-K over all 256 CUs (beyond FlyDSL; 198 tiles leave 58 CUs idle) | equal chunks, last-arrival fixup (`sk1`); same without fixup (diagnostic) | +5.5; +0.8 to +1.2 | rejected (section below) |

## Remaining gap attribution and what is left

There is no gap to FlyDSL left: the final kernel is 2.6–2.7 µs faster. Of the final kernel's 33980-cycle wave: 866 to the first load, 5354 filling 3 activation stages and 2 weight tiles (FlyDSL 6548), 25860 in the K loop (19 intervals of ~1360 cycles, bounded by memory-instruction issue back-pressure: 9.4k + 4.2k stall cycles per wave at load issue; vmcnt waits are 1.6% and barriers 2.3% of wave time), 1950 after the last MFMA (store drain at `s_endpgm` 514 cycles; FlyDSL 1068 total). Low-value items measured above (placement, mapping, accumulator location, epilogue VALU) move ≤ 0.07 µs. Stream-K over all 256 CUs (beyond FlyDSL) was prototyped afterwards and is slower (next section): even without any fixup the 256-workgroup loop loses the K-lock-step L2 sharing (55.7 → 86.1 MB beyond L2).

## FlyDSL techniques: how they carried over

| FlyDSL (`t96x128x256_w1x4_nb3_sk1_bd2_xcd`) | Here | Notes |
|---|---|---|
| `bd2`: weights to registers 2 K tiles ahead, 3 register sets | 3 VGPR buffers × 32, loaded 2 tiles ahead | was 1 ahead in round 6; decisive |
| `nb3`: 3 activation LDS stages | 3 stages × 24 KB, one barrier per K tile, LDS reads of tile t+1 during tile t into a second register set (AGPRs, as FlyDSL feeds MFMAs from AGPRs) | |
| `scale_preload` | whole-K panels, one dword per lane per K tile | FlyDSL reads scale bytes with `ds_read_u8` and modular address arithmetic |
| `store_tile` (LDS-staged whole-line stores) | same (row pitch 272 B), 6 × 16-byte stores per lane | |
| accumulators in VGPRs | tried, no gain | |
| `_xcd` tile order | hipBLASLt WGMXCC 8 + WGM 8 | equivalent value (XCD remap worth 0.45 here) |
| compile-time setup | closed-form specialized prologue | |

## Beyond FlyDSL: Stream-K over all 256 CUs (prototype; negative)

Idea (not a FlyDSL technique; FlyDSL also launches one workgroup per tile): 198 tiles occupy 198 of 256 CUs, so spread the 198 × 20 = 3960 K-tile iterations over 256 workgroups in equal contiguous chunks (120 ranges of 16, 136 of 15; range r = (wg % 8) × 32 + wg / 8, so each XCD runs 32 consecutive ranges in the data-parallel tile order). Every tile then has exactly two parts held by consecutive ranges; 140 ranges span two tiles. `patches/emit_sk.py` (hand-written assembly on the final kernel's loop, prologue and store): per-stream buffer-base switch at the segment boundary, accumulators moved to `a[192:239]` at the boundary, null 16th iteration for ranges of 15, and a last-arrival fixup: each segment stores its FP32 partial (system scope), one lane adds to the tile's counter, the second arrival re-arms it, reloads the other part in parallel (12 × 16 bytes per lane) and adds with `v_pk_add_f32` (two parts, so the result does not depend on the arrival order), then writes the tile with the LDS-staged store.

| Kernel | µs (sk1 / sknf / sk2 / sk3 paired runs) | Notes |
|---|---:|---|
| final data-parallel kernel `e3ws` (198 workgroups) | 20.66 / 20.69 / 20.77 / 20.66 | |
| Stream-K `sk1` (256 workgroups, last-arrival fixup) | 26.17 / 26.41 / 26.18 / 26.24 | strict probe passes, 20-launch deterministic (`b152d8cb…`, not bitwise equal to the unsplit kernel, as expected), wrong-scale control fails |
| diagnostic: same Stream-K loop, no partial exchange (each range stores its last segment as the tile; wrong output) | – / 21.44 / 21.80 / 21.87 (pass medians 20.89–22.63) | upper bound for any fixup |
| diagnostic: data-parallel kernel with 16 of 20 K tiles (198 workgroups; wrong output) | – / 17.35 / – / – | the earlier "−3.2 µs" estimate; it removes 20% of the work rather than redistributing it |
| FlyDSL | 23.28 / 23.51 / 23.33 / 23.43 | |

Why it loses (rocprofv3, [pmc/sk1](results/pmc/sk1/summary.txt), [pmc/sknofix](results/pmc/sknofix/summary.txt); thread trace [att/sk1](results/att/sk1/summary.txt)):

- Even with no fixup the 256-workgroup loop is slower than the 198-workgroup one: data read from beyond L2 rises from 55.7 MB to 86.1 MB per call (L2 hit 0.75 → 0.63). In the data-parallel kernel every workgroup is at the same K tile at the same time, so each XCD's ~25 tiles share their weight and activation K slices in L2; equal Stream-K chunks start at different K offsets (k1 = start mod 20), and that temporal sharing is lost. The extra 58 CUs do not buy bandwidth: per-iteration time rises from ~1360 to ~1456 cycles and the fill to the first MFMA from 5354 to 6608 cycles.
- The fixup adds ~8900 cycles per wave after the last MFMA (10864 vs 1950): system-scope partial stores and their `vmcnt(0)` (500–1070 cycles each), the arrival atomic and its barriers, the reload and the tile store, twice for ranges that span two tiles. With all 256 ranges ending at the same time, 58 tiles necessarily have both parts finishing at the end (256 ending parts for 198 tiles), so a mid-loop partial store or an XCD-local exchange could shorten but not remove this tail, and cannot beat the no-fixup bound above.

Verdict: equal-chunk Stream-K is not a lever for this shape; the planned follow-ups (mid-loop partial stores, prefetched peer reload, XCD-local L2 exchange) are bounded by the no-fixup diagnostic, which is already slower than the data-parallel kernel. A K-phase-aligned split (198 workgroups doing K tiles 0–15 of their tile in lock-step, 58 doing the 4-tile K tails of 3–4 tiles each) keeps the main sharing but adds ~20% of the traffic with little reuse plus a fixup for every tile; its no-fixup bound is untested.

New pitfall: in the first `emit_sk.py` build the reload destination `v[168:215]` overlapped the slot-offset registers v213–v215, so a range that was second arrival on its first segment stored its second segment's partial to garbage addresses (only tiles whose part 0 had a boundary at iteration 4 or 5 failed). The offsets now live in v221–v223.

## Notes and pitfalls (document for production)

- **Alpha shortcut.** The lean store drops `alpha *` and the stock `+0.0` (alpha = 1 for `hipb_mm`); keeping them costs 0.15 µs. A production version needs a runtime guard (alpha == 1, beta == 0, no bias/activation/scale vector) with the stock epilogue as fallback.
- **`v_readfirstlane` hazard (gfx950).** `v_readfirstlane_b32 s93, v192` placed directly after the VALU that wrote v192 returned stale values in some waves (their M0 wave offset was wrong, so their LDS-DMA writes landed in the wrong slots; ~all output wrong, nondeterministic across workgroups). Reading the wave id from v0 instead fixed it. LLVM-generated code inserts a wait state here; hand-written assembly must too.
- **MX scale SRD limits.** The generated MXSA/MXSB buffer descriptors set `num_records = (groups − 1) × group span + 256`, because the per-tile loads advance the SRD base by 256 bytes per K tile; that window covers only one K tile of the last 32-row group. Whole-K panel loads through these SRDs were silently clipped (zeros past byte 15616 of the weight panel and 10496 of the token panel; rel L2 0.70). The panel code sets its own limits (weights 4 × 5120, tokens valid groups × 5120). A generator `scale-preload` must recompute the scale SRD limits.
- DS instructions are not clamped by M0 on gfx950 (tested while debugging).
- **Launch-specific.** `patch_direct.py`, `emit_loop.py` and `spec_prologue.py` hard-code this launch: M=1152 N=2048 K=5120 (20 K tiles), MT128x96x256, 198 workgroups, kernarg WGM word 0x2008 (WGM 8, WGMXCC 8), one tile per workgroup, ArgType 0, alpha 1, beta 0, no bias/activation/scale vector, preload entry. The specialized prologue's register values were checked against the generic prologue's by register dumps of all 792 waves (all live-in registers equal; the SrdA record count differs and is unused; D differs only because each launch allocates a new D).
- LDS map (139264 B allocated): activation stages at 24576·s, weight-scale panel 73728 (20 KB), token-scale panel 94208 (15 KB), output staging 110592 (26 KB).

## Timing gate

Per coordinator rule, a run counts if GPU 6 shows 0% GFX activity and 283 MB VRAM before and after (foreign KFD contexts with no VRAM are allowed), and FlyDSL stays within 2% of its previous paired median. Every run listed here passed ([idle/](results/idle), `gate=` in the `*-before`/`*-after` records; the after-sample is taken 4 s after the run because the first e1 after-sample caught our own exiting process at 1921 MB, re-sampled at 283 MB). FlyDSL medians across all runs: 23.30–23.53 µs (max step between consecutive runs 0.7%).

## Artifacts

- [patches/](patches): `rt.py` (runner: shared buffers, FlyDSL bound to the same X/W, slot check, telemetry, dump and partial-K diagnostics), `in.sh`, `timed.sh`, `idle.sh` (gate), `att.sh`, `att_seg.py`, `att_when.py`, `pmc.sh`, `pmc_sum.py`; kernels: `patch_direct.py` (direct lean store, `stage` = LDS-staged whole lines), `emit_loop.py` (K loop emitter: S, D, SC, ACC, EARLYW, placement knobs; diagnostic NT/SKIPMF/VM0/GENLDS/NOLOOP), `spec_prologue.py` (WGM/XCC options), `build8.py` (rebuilds all 47 kernels from round 6's `b-sp-x4.s`; hashes in [k8-hashes.txt](results/k8-hashes.txt)), `dbg_regs.py` (register/LDS dumps).
- Inputs: round 6/7 `b-sp-x4.s` rebuilt byte for byte by round6/n2048 `build.py` ([rebuild-hashes.txt](results/rebuild-hashes.txt)); captures `hipbmm-n2048`, `flydsl-n2048`, `f128du256` from round7/n2048.
- Remote: `round7/n2048b` on the MI350X host (kernels `k8/`, raw ATT and counter output).
- Published on `rkayaith/rocm-libraries` branch `rkayaith/mxfp8-proto` under `projects/hipblaslt/prototypes/mxfp8-proto/n2048/n2048b/`: commit `c5f326b1845` "mxfp8-proto: n2048b" (chain), then "mxfp8-proto: n2048b Stream-K" (this section). `build8.py` regenerates every `.s` from round 6's `b-sp-x4.s`, which round6/n2048 `build.py` on the same branch rebuilds.
