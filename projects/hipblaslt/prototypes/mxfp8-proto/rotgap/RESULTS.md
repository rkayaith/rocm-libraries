# rotgap: why full activation rotation shrinks our lead over FlyDSL, and how much of it is recovered

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs). Timing, counters, thread traces and timestamps on physical GPU 5 (PCI `0000:98:00.0`); correctness, stress and negative controls on shared dev GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-rotgap` (round7 env image `sha256:df83b293…`): hipBLASLt TheRock CI develop `e20e1a01` (`libhipblaslt.so.1.5` `5a87cb01…`), AITER `78f41670`, FlyDSL 0.4.0, ROCm 7.2.3. hipBLASLt problem dimensions throughout: M = H2 (weight rows), N = T (tokens), K = H1. All kernels here are hand-written or hand-patched assembly (labelled per row), launched through the coverage/hazsweep `rt.py` bridge.

## Answer

- What costs us: only the freshness of the activation data X matters (rotating only the activation scales costs nothing; rotating only X costs the full amount). It is a contention effect, not a per-request one: with one workgroup per XCD the n512c kernel runs 10.28 µs with fresh X vs 10.13 shared; with all 198 workgroups 11.83 vs 10.22. Our K loops are bounded by per-CU memory-instruction issue back-pressure (load latency × outstanding capacity); fresh X makes every CU's loads wait on HBM instead of MALL, the per-CU load rate falls from ~75 to ~58 B/ns at n512c, and because our loop has no slack this shows 1:1 in the kernel time. FlyDSL's loop is slower for other reasons (VALU/LDS scale handling) and needs only ~55 B/ns, so the same latency rise is mostly hidden: it loses 0.35 µs where we lost 1.6.
- What it is not: the XCD map (FlyDSL's own `_xcd` map on our kernel still loses 1.33 µs; the best map moves 0.1), cross-XCD duplicate reads (8 XCDs reading identical lines concurrently cost almost nothing over one: duplicates are merged or served from MALL), activation scales, TLB (1 extra UTCL1 miss per CU).
- What it is: time tracks unique HBM bytes (~0.42 µs per MB at the margin at n512c) and how the fresh activation stream is fetched. The fix that carries most of it is new (not a FlyDSL technique): `grouped-activation-prefetch`, fetching each activation row's next 2–4 K slices together every 2–4 K tiles instead of one slice per tile.
- Results (9 paired runs per binding: forward, reversed order and A/B subsets; sacrificial variant directly after hipbmm; FlyDSL best in every run; µs medians, Δ = median (min to max) of per-run paired differences):

| Shape (M, N, K) | Full rotation: ours before → after | Δ | Margin vs FlyDSL best before → after | Shared activations: ours before → after | Margin before → after |
|---|---:|---:|---:|---:|---:|
| n512c (1152, 512, 5120) | 11.851 → **10.851** | −1.004 (−1.035 to −0.982) | −0.54 → **−1.54** (FlyDSL best 12.39) | 10.218 → **9.962** | −1.80 → **−2.06** |
| n2048b (1152, 2048, 5120) | 22.959 → **22.395** | −0.529 (−0.612 to −0.387) | −1.96 → **−2.45** (FlyDSL best 24.91) | 20.849 → 20.844 | −3.08 → −3.11 |
| m1792n512 (1792, 512, 5120) | 13.055 → **12.693** | −0.362 (−0.379 to −0.323) | −2.70 → **−3.08** (FlyDSL best 15.78) | 11.888 → **11.468** | −3.62 → **−4.04** |

- Every final is bitwise equal to production `hipb_mm`, passes the strict probe on all slots, 20-launch determinism and a 300-launch bitwise stress under full rotation; the wrong-weight-scale negative control fails for every row. Every timing run passed the relaxed idle gate.
- Remaining full-rotation cost at n512c is 0.89 µs (10.85 vs 9.96), FlyDSL's 0.37. Graph-mode timestamps put 0.76 µs of it in the fill (first touch of the fresh activation tiles before the first MFMA) and 0.19 µs in the loop; at the measured ~0.42 µs per MB the 2.6 MB of fresh X alone account for ~1.1 µs, so what is left is the unavoidable first fetch of the fresh activations at the bandwidth the fill achieves. The fill variants tried (shallower fill with catch-up) gain ≤0.06 under full rotation and lose 0.07–0.36 shared: low value.
- Other finals with a full-vs-shared gap in hazsweep's table (l512, l128): our kernels are not slower with fresh activations there (they are 1–1.7 µs faster at these power-capped shapes); the margin change comes from FlyDSL gaining more under full rotation. Grouped prefetch costs l128 +1.4 µs. Details [below](#other-finals).

## Evidence

### Bindings and diagnostics (n512c final `c6-asr` + hazsweep fix, µs, one paired run each unless noted; full rotation / shared)

| Experiment | Ours | FlyDSL best |
|---|---:|---:|
| Final as is | 11.85 / 10.21 | 12.38 / 12.04 |
| Only X rotated per slot (SX shared) / only SX rotated (X shared) | 11.80 / 10.22 | |
| In-loop activation copies re-read one hot K tile (diagnostic, wrong output) | 10.93 / 10.45 | |
| All activation copies re-read K tile 0 (diagnostic) | 10.14 / 10.13 | |
| In-loop weight loads re-read one hot K tile (diagnostic) | 10.03 / 8.46 | |
| Grid 198 / 144 / 96 / 48 / 8 workgroups (diagnostic subsets) | 11.83 / 11.92 / 11.94 / 11.65 / 10.28 ; 10.22 / 10.62 / 10.58 / 10.13 / 10.13 | |
| 8 XCDs run the same 4 × 5 tile block (identical lines, 1/8 the unique data) vs 8 disjoint blocks (same L2-miss traffic) | 9.30 vs 11.78 ; 8.60 vs 10.43 | |
| XCD maps (map patch [xmap.py](patches/xmap.py)): hard-coded WGM 6 / WGMXCC 8, 4 × 2 rectangles, 2 × 4, FlyDSL `_xcd` order | 11.85, 11.74, 11.77, 12.79 ; 10.21, 10.19, 10.50, 11.45 | |
| Kernel-argument WGM word 1/2/3/6/9/18, WGMXCC 1/8 | 11.82–11.86 (the final hard-codes its map) | |

Counters (rocprofv3, 24 eager launches, per-dispatch medians; [pmc/](results/pmc), shared → full rotation): ours beyond-L2 reads 27.56 MB in both bindings (FlyDSL 51.79 MB, with 10k `TCC_EA0_RDREQ_DRAM_CREDIT_STALL`, ours 0); average EA read latency ours 805 → 920 cycles, FlyDSL 884 → 826; `TA_TA_BUSY` ours +18 %, FlyDSL +11.5 %; `SQ_BUSY_CYCLES` ours +14 %, FlyDSL +5 %; `TCP_UTCL1_TRANSLATION_MISS` 198 → 407 / 196 → 394 (one extra miss per CU for the fresh X page); `TCP_UTCL1_STALL_INFLIGHT_MAX` ours 1.15 M → 1.55 M, FlyDSL 0.85 M → 1.04 M.

Thread trace (dispatch 10, eager; [att/](results/att), `ktile.txt` per K tile, `att_top.py`): our wave lifetime 20962 → 24144 cycles (fill 5824 → 7544, K tiles 1–9 8116 → 10360, the later tiles without activation copies slightly faster); the time goes to issue back-pressure at the first weight load after each tile's activation copies (~400 cycles per tile under full rotation, ~150 shared) and the barrier that waits for the slowest wave. FlyDSL 21000 → 22750 (fill 5580 → 6996, K tiles 1–11 +260 in total). Thread tracing staggers workgroup starts by up to 7 µs, so the timestamps below are the reference.

Graph-mode per-K-tile timestamps ([tsk.py](patches/tsk.py): `s_memrealtime` after every K-loop barrier; [ts/](results/ts)), median over waves of the barrier time, ns from the first wave start:

| Kernel, binding | Fill done (barrier before tile 0) | K tiles 1 → 11 (copies + weights) | K tiles 11 → 19 (weights only) | Last wave end (p50) |
|---|---:|---:|---:|---:|
| `c6-asr`, shared | 2200 | 375 ns per tile | 250 ns per tile | 8980 |
| `c6-asr`, full rotation | 2880 | 482 ns per tile | 249 ns per tile | 10680 |
| final `a5`, shared | 2250 | 5490 ns over tiles 1 → 19 | | 8725 |
| final `a5`, full rotation | 3010 | 5680 ns over tiles 1 → 19 | | 9660 |

28 KB per CU per loaded K tile in 375 / 482 ns = 75 / 58 B/ns per CU. FlyDSL moves the same 572 KB per CU in a ~10.3 µs wave span (~55 B/ns) and is not limited by it.

### n512c chain (M=1152 N=512 K=5120; hand-written loop, [emit512.py](patches/emit512.py) on route512's `r6-sps`, align512's `align_scale.py`, hazsweep's `hazscan.py fix`; [chain512.sh](patches/chain512.sh), [summary](results/summary-chain-n512.txt))

| Row | Change | Full rotation µs | Δ | Shared µs | Δ |
|---|---|---:|---:|---:|---:|
| `a0` | n512c final `c6-asr` + hazard fix (bitwise identical to hazsweep's kernel) | 11.851 | | 10.218 | |
| `a1` | [`grouped-activation-prefetch`](#grouped-activation-prefetch) (new): activation K tiles fetched 4 at a time every 4 K tiles (ring of 10, distance 7–10) | 11.267 | −0.591 (−0.605 to −0.570) | 9.971 | −0.242 (−0.252 to −0.237) |
| `a2` | `row-complete-copies` (new): each wave fetches both 128-byte K halves of its 8 rows back to back (n512c split the halves over different waves) | 11.249 | −0.020 (−0.043 to +0.008) | 9.976 | +0.007 |
| `a3` | `copy-issue-order` changed to weights first, LDS reads, first MFMA half, then the activation group (FlyDSL order: weights first) | 10.900 | −0.352 (−0.369 to −0.331) | 9.998 | +0.021 |
| `a4` | 11 activation stages (`prefetch-lookahead` depth, was 10) | 10.928 | +0.029 | 9.968 | −0.030 |
| `a5` | `xcd-grouping` refined: 4 × 2 per-XCD rectangles (weights 5,5,4,4 × tokens 6,5), grid 240, idle workgroups exit at entry | **10.851** | −0.076 (−0.109 to −0.057) | **9.962** | −0.014 |
| FlyDSL best (`t48x64x256_w1x4_nb9/nb12_sk1_bd2_xcd`) | | 12.389 | | 12.021 | |

`a5` − `a0`: −1.004 (−1.035 to −0.982) full rotation, −0.264 (−0.289 to −0.249) shared. `a2` and `a4` are neutral at their chain position; they are kept because the final was validated with them. Power median 846–873 W (below the 1000 W cap), shader clock ~2195 MHz.

### n2048b chain (M=1152 N=2048 K=5120; n2048b's [emit_loop](patches/emit2048.py) + [spec_prologue](patches/spec2048.py), [summary](results/summary-chain-n2048.txt))

| Row | Change | Full rotation µs | Δ | Shared µs | Δ |
|---|---|---:|---:|---:|---:|
| `b0` | n2048b final `e3ws` + hazard fix (bitwise identical to hazsweep's) | 22.959 | | 20.849 | |
| `b2` | 4 activation stages (`lds-ring` depth, was 3); weight-scale / token-scale panels and the output staging moved up, LDS 163840 | 22.976 | +0.002 | 20.805 | −0.033 |
| `c7` | `load-spread` completed: the 14–20 loads of each K tile spread evenly over its 24 MFMAs (was one load per MFMA from MFMA 1, so all loads in the first MFMAs) | **22.395** | −0.536 (−0.618 to −0.484) | **20.844** | +0.007 |
| FlyDSL (tuned `t96x128x256_w1x4_nb3_sk1_bd2_xcd`, the best configuration found for this shape) | | 24.914 | | 23.988 | |

At the 1000 W cap (power median 997–999 W, shader clock 2017–2086 MHz), so absolute values move ±0.2 between runs. Grouped prefetch does not carry over here: with 3 stages the group fetch leaves one K tile of lead (+0.35), with 4 stages it is neutral (+0.12 / −0.03 with load spreading). Weights before activations within the spread (`WFIRST`) was −0.15 full / +0.06 shared in one run (not adopted). Other maps (WGM 4/11/22, no XCD remap) are slower in both bindings.

### m1792n512 chain (M=1792 N=512 K=5120; m1792n512's whole-kernel generator [gen64.py](patches/gen64.py), [summary](results/summary-chain-m1792.txt))

| Row | Change | Full rotation µs | Δ | Shared µs | Δ |
|---|---|---:|---:|---:|---:|
| `g0` | m1792n512 final `c10-asr` (no hazard sites; bitwise identical to hazsweep's) | 13.055 | | 11.888 | |
| `g1` | `grouped-activation-prefetch`: pairs of K tiles every 2 K tiles (6 stages) | 12.669 | −0.392 (−0.414 to −0.380) | 11.868 | −0.021 |
| `h2` | weights 3 K tiles ahead (`prefetch-lookahead`, was 2) | **12.693** | +0.031 | **11.468** | −0.392 (−0.432 to −0.320) |
| FlyDSL best (`t64x64x256_w1x4_nb5_sk1_bd2`) | | 15.775 | | 15.521 | |

`h2` − `g0`: −0.362 full rotation, −0.438 shared.

### grouped-activation-prefetch

Goal: fetch the activation stream so that a row's consecutive K slices reach HBM together. FlyDSL (and our previous loops) copy one 256-byte K slice of every activation row per K tile, so each 256-byte piece of a 5120-byte row is requested ~0.4 µs after the previous one; with fresh activations every piece is a separate HBM access. The emitters now issue the copies of K tiles `[t+S−BP+1, t+S]` at every `BP`-th K tile into the free stages of the ring (the prologue fills the first `S−BP+1` stages), so each row is fetched 512–1024 contiguous bytes at a time. Finer interleaving of the group (each copy slot for all tiles of the group back to back, via the instruction offset; note that on gfx950 the MUBUF instruction offset also moves the LDS destination of an LDS-DMA load, so M0 is lowered by it) gave nothing over plain grouping. It needs enough ring depth that the first tile of a group still has ≥2 K tiles of lead (n512c 10–11 stages, m1792n512 6; n2048b's 3–4 stages are too shallow). Not a FlyDSL technique.

## Other finals

| Final (M, N, K) | Paired runs here, full / shared (ours; FlyDSL best) | Finding |
|---|---|---|
| l512 (25600, 512, 6144) | ours 85.11, 85.99 / 86.79, 86.99; FlyDSL best 94.19, 94.39 / 97.03, 97.54 | Ours is 1.0–1.7 µs faster with fresh activations (power-capped shape); FlyDSL gains 2.8–3.1, which is what moved hazsweep's margin. A grouped-prefetch variant of the l512 emitter (5 stages fit the 160 KB LDS exactly) failed validation (emitter change incomplete, wrong output) and was not timed; with no fresh-activation penalty on our side it is low value. |
| l128 (25600, 128, 6144) | final 39.66, 39.90 / 40.34, 40.36; FlyDSL best 43.33 / 43.02 | Same: ours not slower with fresh activations. Grouped prefetch: +1.4 (pairs), +1.3 (triples), +1.0 (pairs, 6 stages) full rotation; not applicable. |
| others in hazsweep's table | | full-vs-shared differences ±0.03 µs (small activations); not examined. |

## Ideas tried (n512c unless noted; full rotation / shared Δ vs the row they modify, one paired run unless noted)

| Idea | Δ | Note |
|---|---|---|
| Weight lookahead 2 instead of 3 (on `c6`) | −0.22 / +0.13 | fewer outstanding weight loads; superseded by grouping |
| Weights-first or later activation copies: orders `WLB`, `WLMBN`, `WLMNB`, `LMWBN`, `BMWLN` (on `c6`) | −0.10 to −0.12 / −0.03 to +0.30 | after grouping `WLMBN` is worth −0.35 |
| Row-complete copies across waves (`pair`) / within a wave (`wpair`) on `c6` | −0.12 / 0, −0.09 / −0.01 | |
| Ring depth 6 / 8 instead of 10 (weights 3 ahead); 9 instead of 10 (weights 2 ahead); 11 instead of 10 | +0.21 / +0.08; +0.04; −0.06 (one run), +0.03 (chain) | |
| Shallower fill with catch-up (F 2–8, C 2–3), on `c6` and on `a5` | +0.26 to −0.08 / +0.07 to +0.60 | the fill is first-touch HBM bound |
| Per-XCD K-start stagger so duplicate reads of other XCDs hit MALL (diagnostic: bases offset, no wrap, wrong output) | shared +0.34; full rotation reads past X and faults | not pursued; changes the K order (not bitwise) |
| Instruction-offset interleaving within a group (`BINT`) | +0.02 / 0 | |
| n2048b: grouped prefetch S 3 / S 4, maps WGM 4 / 11 / 22 / no XCD remap, LSTART 4 / LEVERY 2 / EVEN (3 stages) | +0.35 / +0.12, +0.05 to +1.6, −0.15 / −0.35 / −0.37 | load spreading (EVEN) kept |
| m1792n512: pairs with 5 / 6 / 7 / 8 stages, triples, groups of 4, weights 1 ahead | −0.42 / −0.41 / −0.23 / −0.19, +0.11 to +0.33, 0 to +0.11, +3.5 | |

## Validation

[chk-chain-*](results/) (dev GPU 7, full rotation, 4 slots): strict probe PASS (rel L2 1.66e-3, every element within bound), 20-launch determinism, bitwise equal to the production capture (`5899032e…` n512c, `d7850f14…` n2048b, and the production capture at M=1792), 300-launch bitwise stress 0 mismatches for every row; [neg-chain-*](results/): every row fails with rolled weight scales. All GPU 7 checks of the final chains ran before 15:29 UTC (n512c, 15:16) or after it (n2048b / m1792n512, 15:54), outside shortk's s_trap window. Hazard scan: every final is clean under hazsweep's rules (`hazscan.py fix` applied; xmap code adds no sites). Gates: 54 / 54 chain timing runs PASS ([idle/](results/idle)).

## Files

Remote workspace `round7/rotgap` (mirrored here, no `.s`): [patches/](patches) — emitters with the new options ([emit512.py](patches/emit512.py) `BPAIR`, `QMAP`, `BINT`, `DGB`/`DGW` diagnostics; [emit2048.py](patches/emit2048.py) `BPAIR`, `WFIRST`, 4-stage LDS map; [gen64.py](patches/gen64.py) `BPAIR`; [gen128.py](patches/gen128.py), [emit_l512.py](patches/emit_l512.py) `BPAIR`), [xmap.py](patches/xmap.py) (per-XCD maps and diagnostics), builders `build512.sh`, `build2048.sh`, `build1792.sh`, `build128.sh`, `build_l512.sh`, [chain512.sh](patches/chain512.sh), runner [rt.py](patches/rt.py) (`RT_XROT_KEYS`, `RT_TSK`), [hz.sh](patches/hz.sh), [pmc.sh](patches/pmc.sh), [att.sh](patches/att.sh), [att_ktile.py](patches/att_ktile.py), [att_top.py](patches/att_top.py), [tsk.py](patches/tsk.py), [ts.sh](patches/ts.sh), [chainsum.py](patches/chainsum.py), queues `q*.sh`; [specs/](specs); [results/](results) (timing JSONs `timex*/times*`, checks, `summary-chain-*.txt`, pmc, ts, att summaries, idle gates). Kernel hashes: n512c `a0` `87655898…`, final `a5` `21b5dd5a…`; n2048b `b0` `7fcee223…`, final `c7` `ae242a04…`; m1792n512 `g0` `9f368c90…`, final `h2` `e3d1dd4b…` (first 16 hex digits of SHA-256).
