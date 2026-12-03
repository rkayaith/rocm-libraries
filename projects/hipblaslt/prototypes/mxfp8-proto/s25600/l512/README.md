# l512: M=25600 N=512 K=6144 — hand-written kernel 7.6 µs faster than FlyDSL's best config (MI350X)

PyTorch `Y[512,25600] = X[512,6144] · W[25600,6144]ᵀ` (T=512, H1=6144, H2=25600). hipBLASLt problem dimensions: M=25600 (weight rows, A), N=512 (tokens, B), K=6144. MXFP8 E4M3 with UE8M0 scales, BF16 output (26 MB); the 157 MB weight stream comes from HBM every call.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). Timing and profiling on physical GPU 5 (PCI `0000:98:00.0`), development and correctness on shared GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-l512` (round7/env image `df83b293…`), hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so` `5a87cb01…`), AITER `78f41670`, FlyDSL 0.4.0, asmlab `62827327` with the round7 shape fixture; runner [rt.py](patches/rt.py) (from round8/l128 and n512c).

## Answer

- Final kernel (hand-written assembly emitted by [emit_l.py](patches/emit_l.py), spliced into a generated kernel's argument layout): **85.50 µs against FlyDSL's best config 93.11 µs** on the same activation and preshuffled weight buffers: **−7.61 µs** (−8.45 to −7.56) in five repeated paired runs. Against FlyDSL's tuned config (the production AITER call): −8.45 µs (−10.13 to −7.56). hipbmm default: 101.98 µs.
- hipbmm default (Origami on MI350X): `MT224x256x128`, 4 waves along N (`MIWaveTile` [14,4], `MIWaveGroup` [1,4]), PGR2, both operands through LDS (DTL), NTA4, StreamK grid 230 (115 weight tiles × 2 token tiles), kernel arguments WGM 2 / WGMXCC 8. FlyDSL's tuned config at T=512 is not the `bmm` family of the other case studies but the 8-wave GEMM `flydsl_mxfp8_8w_256x256x128_F8_F8_B16_2x8`: 256 tokens × 256 weight rows per workgroup (200 workgroups), 8 waves (2 along tokens × 4 along weights), both operands through a 2-stage LDS ring, ping-pong barriers between the two wave groups, waves_per_eu 2, XCD swizzle 8, 2-byte output stores.
- The decisive structure is FlyDSL's 256×256 tile with a different data path: 4 waves each own 64 weight rows × all 256 tokens, weights go straight from the preshuffled layout to registers 2 K tiles ahead, only the tokens go through LDS (whole-row copies into an XOR-swizzled 4-stage ring, read 3 blocks ahead, one barrier per K tile). It is 6.99 µs faster than the best TensileLite kernel and already beats FlyDSL. Whole-line output stores (−4.33) and a K loop small enough for the instruction cache (−2.66) make the rest; non-temporal weight loads add −0.83.
- This shape is **power-bound**: every kernel runs at the 1000 W cap (GFX clock ~1.47–1.66 GHz sustained, MCLK 1900). Time is energy per call / 1000 W. The final kernel spends fewer cycles than FlyDSL (thread trace: 119k vs 134k cycles per wave lifetime, MFMAs 82 % vs 73 % of it) and runs at a slightly higher clock (~1.50 vs ~1.46–1.49 GHz). Counters: half of FlyDSL's LDS instructions (1.31M vs 2.76M per call), 1/9 of its LDS bank conflicts, the same bytes from HBM (195 vs 193 MB).
- What is left (per wave, eager trace at ~2 GHz): ~7.4k cycles of start-up waiting for the first weight and token tiles in the all-workgroup start burst (FlyDSL 8.3k), ~8.5k cycles of loop overhead spread over the K loop (VMEM issue back-pressure ~40–55 cycles per load, LDS-read waits, one barrier per K tile), 3.7k cycles of store drain. Every variant tried on the final structure is within noise or worse (tried table). The one large lever, using all 256 CUs, measured −5 µs as a diagnostic (256 or 248 workgroups doing the same total work), but every correct 248-workgroup kernel built (MT208x256) was slower: its token path either touches twice the cache lines per load or saturates the LDS-DMA issue path.

## Chain (MI350X, paired)

asmlab graph replay through `rt.py`: 8 rotating weight slots (1.24 GB; each variant's kernel arguments carry 8 distinct W and SW pointers, `slot_check` in each JSON), 30 samples × 5 replays, 4 forward/reverse passes. All hipBLASLt-side rows read one shared X/SX and the same rotating W/SW slots (preshuffled `shuffle_weight(16,16)` copies for the hand-written rows); the FlyDSL calls (production `_aiter_gemm` call and `run_gemm_a8w8_mxfp8_gfx950` with an explicit 8-wave kernelName) read the same X bytes and the same preshuffled W slot tensors (byte equality asserted), with their own 32×32 weight-scale tensors. Five repeated paired runs of all chain variants ([chain1..5.json](results/), chain2 and chain4 in reversed variant order); µs is the median over runs, Δ the median (range) of the per-run paired Δs. Gate PASS in every run (GPU 5 0 % activity and baseline VRAM before and after, no foreign VRAM or GFX activity sampled during the run); power median 1000 W, GFX clock median 1498–1512 MHz. Summary: [chainsum.py](patches/chainsum.py).

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default: Origami pick MT224x256x128, 4 waves [1,4], PGR2, DTL A/B, NTA4, StreamK grid 230 (solution 44871) | shipped library | 101.98 | |
| [`tuned-kernels`](#tuned-kernels): FlyDSL's tile MT256x256x128, 4 waves `MIWaveGroup` [2,2] (`MIWaveTile` [8,8]), PGR2, grid 200, kernel argument WGM 8 (best of an 11-kernel sweep) | TensileLite, existing parameters + host parameter | 100.51 | −1.55 (−2.30 to −1.21) |
| Hand-written kernel on the same tile: [`preshuffle-to-registers`](#hand-written-base) (weights 2 K tiles ahead in VGPRs) + [`whole-row-activation-copies`](#hand-written-base) into a 4-stage [`lds-ring`](#hand-written-base) + [`lds-read-prefetch`](#hand-written-base) (token blocks read 3 ahead, one barrier per K tile) + [`weight-sharing-xcd-map`](#hand-written-base); 8-byte output stores, K loop fully unrolled | hand-written assembly | 93.48 | −6.99 (−7.29 to −5.98) |
| + [`whole-line-output-store`](#whole-line-output-store): each wave's tile staged in LDS, every store instruction writes 8 whole 128-byte lines | hand-written assembly | 89.15 | −4.33 (−4.71 to −3.97) |
| + [`instruction-cache-fit`](#instruction-cache-fit) (new name): K loop as a 4-K-tile loop body (4 weight register buffers) instead of 48 unrolled K tiles, code 84 KB → 20 KB | hand-written assembly | 86.49 | −2.66 (−3.18 to −1.56) |
| + [`output-store-hint`](#output-store-hint): non-temporal output stores | hand-written assembly | 86.40 | −0.04 (−0.96 to +0.35) |
| + [`tail-overlap`](#tail-overlap) (new name): the last 2 K tiles computed token half by token half, the first half's stores overlapped with the second half's MFMAs | hand-written assembly | 86.38 | −0.15 (−0.37 to +0.01) |
| + [`weight-load-hint`](#weight-load-hint) (new name): non-temporal weight loads | hand-written assembly | **85.50** | −0.83 (−1.00 to −0.74) |
| FlyDSL tuned `flydsl_mxfp8_8w_256x256x128_F8_F8_B16_2x8` (production AITER call) | AITER `78f41670` | 93.74 | final − this: −8.45 (−10.13 to −7.56) |
| FlyDSL best on MI350X: best of `…_3x8`, `…_1x8`, `…_4x4` and the tuned config in each run | AITER | 93.11 | final − this: −7.61 (−8.45 to −7.56) |

Per run (µs): final 85.29 / 85.62 / 85.50 / 85.25 / 85.55; FlyDSL best 93.74 (tuned) / 93.67 (`1x8`) / 93.11 (tuned) / 92.86 (`1x8`) / 93.11 (tuned). FlyDSL's tuned config is bimodal between runs (93.1–93.7 in the forward-order runs, 95.4–95.7 in the reversed-order runs, a 2.1–2.7 % step; no foreign activity in any run); its best config per run is stable within 0.9 µs. The hand-written rows move by at most 0.4 µs between runs, except `instruction-cache-fit` (86.05–87.32) whose plain output stores give unstable pass medians (below).

Every row is bitwise equal to the production `hipb_mm` output (`444374ae…`; no K split, same K order).

## FlyDSL configs on MI350X (same buffers; [t0.json](results/t0.json), [t1.json](results/t1.json) and the chain runs, every config passes the strict check)

The 8-wave kernel has two knobs, waves_per_eu and the XCD swizzle (`_<wpe>x<xcd>`); the tile is fixed at 256×256×128.

| FlyDSL kernelName | µs (paired runs) |
|---|---|
| tuned `flydsl_mxfp8_8w_256x256x128_F8_F8_B16_2x8` | 94.15, 94.48, 94.11, 93.11–95.72 (chain) |
| `…_3x8` | 93.44, 92.93, 93.95, 93.00–94.89 (chain) |
| `…_1x8` | 93.67, 92.86–96.04 (chain) |
| `…_4x4` | 93.54, 94.38, 93.97–94.92 (chain) |
| `…_2x4` / `…_4x8` / `…_1x4` | 94.04 / 94.28 / 94.82 |
| `…_2x0` / `…_3x4` | 96.44 / 96.19 |
| `flydsl_bmm_mxfp8_mfma_t192x256x128_w1x4_nb4_sk1_bd2_xcd` (T=384 tuned) | 135.70 (300 workgroups) |

No config is consistently faster than the tuned one: per run the best of `2x8`, `3x8`, `1x8` and `4x4` changes, all within ~1 µs. The chain compares against the best of four in each run.

## Power and clock

Sustained per-kernel telemetry ([rt.py](patches/rt.py) `ptime` mode: each variant's graph replayed back to back for 3 s, power and clock medians over the last 2 s; [p1](results/p1.json), [p2](results/p2.json), [p8](results/p8.json)):

| Kernel | µs | power W | GFX MHz | cycles per call |
|---|---:|---:|---:|---:|
| hipbmm default | 101.7–102.8 | 1000 | 1631–1663 | ~169k |
| FlyDSL tuned `2x8` | 95.2–95.3 | 1000 | 1467–1508 | ~141k |
| FlyDSL `3x8` | 94.3–95.2 | 1000 | 1460–1490 | ~139k |
| hand-written base (chain row 3) | 93.3–94.1 | 1000 | 1532–1546 | ~144k |
| final (non-temporal weight loads, chain row 8) | 85.0–86.4 | 1000 | 1468–1508 | ~128k |

All kernels sit at the cap, so a kernel that issues more MFMAs per cycle runs at a lower clock: the default kernel has the highest clock and the most cycles. Two consequences for the diagnostics used here:

- Diagnostics that change how many CUs share the power are valid: the final structure with 256 workgroups doing 38 K tiles each (the same total work as 200 × 48) runs 80.4 µs at 1290 MHz against 85.8 µs at 1497 MHz in sustained replay ([p3](results/p3.json); paired run [d1](results/d1.json): 79.8 vs 85.5); 248 workgroups × 39 K tiles 81.0 µs ([d2](results/d2.json)). Using all CUs would be worth ~5 µs, beyond FlyDSL (which also uses 200 workgroups).
- Diagnostics that leave MFMA operand registers stale are not: MFMA power depends on the operand data. With the weight loads removed (registers keep tile 0's weights) the kernel runs 68.4 µs at 1830 MHz, and with the weight loads turned into LDS-DMA copies that never reach the registers 79.0 µs at 1590 MHz ([p5](results/p5.json), [p6](results/p6.json), [p7](results/p7.json)); the real kernel with weights through LDS (`WLDS`, tried table) is +1.6 µs. Re-reading the same two weight K tiles from L2 instead of HBM (real data in the registers) is −2.5 µs, which bounds the HBM part of the weight stream.

## Steps

All hand-written rows come from one emitter, [emit_l.py](patches/emit_l.py) ([build_chain.sh](patches/build_chain.sh) builds them; hashes in [kernels/SHA256SUMS](kernels/SHA256SUMS)). It keeps the header and argument metadata of the generated MT256x256 kernel (so the launch bridge maps the production kernel arguments by name) and emits the whole kernel body. Every `vmcnt` and `lgkmcnt` comes from simulating each wave's VMEM and LDS issue order. Launch-specific: M=25600, N=512, K=6144, 200 workgroups, alpha 1, beta 0, no bias, activation or scale vector, no argument guards.

### `tuned-kernels`

TensileLite sweeps around the production solution ([cfg/sweep.yaml](cfg/sweep.yaml), [cfg/sweep2.yaml](cfg/sweep2.yaml); [cfg/prod.yaml](cfg/prod.yaml) regenerates the production kernel, bitwise-equal output): MT224x256 and MT256x256 in every 4-wave layout, MT256x128, PLR 0/1, DepthU 64/128/256 (DepthU 256 with PGR2 is rejected, odd `MIWaveTile` [13,4] and [7,8] are rejected under the subtile rule). Paired ([t1](results/t1.json)): MT256x256 [2,2] 100.13 (WGM 2) and 99.44 (WGM 8), [4,1] 101.82, [1,4] 103.16, production 100.99. The chain row uses [2,2] with WGM 8 in the kernel arguments.

### Hand-written base

One kernel replaces the generated one; its parts carry the report's names:

- Decomposition: FlyDSL's 256×256 workgroup tile (200 workgroups) with 4 waves instead of 8. Wave w owns weight rows 64w..64w+63 (4 blocks of 16) and all 256 tokens (16 blocks): 64 `v_mfma_scale_f32_16x16x128_f8f6f4` per K tile of 128, accumulators in `a[0:255]`. FlyDSL's waves own 128 tokens × 64 weight rows each, 2 waves per SIMD.
- `preshuffle-to-registers`: the preshuffled weights (`COL16_4R16`) go straight to VGPRs, 8 × `buffer_load_dwordx4` per wave per K tile, 2 K tiles ahead in 3 register buffers (FlyDSL's `bmm` kernels do this with `bd2`; FlyDSL's 8-wave kernel stages the weights through LDS and every weight byte is read from LDS by 2 waves).
- `whole-row-activation-copies` + `lds-ring`: tokens go through a 4-stage, 32 KB-per-stage LDS ring by LDS-DMA, each copy 8 whole 128-byte token rows; 16-byte chunks are XOR-swizzled (chunk c of token row r at slot c ^ ((r >> 1) & 7)) so the `ds_read_b128` of 16 rows at a fixed K offset is bank-conflict free (FlyDSL: 2 stages, 64 KB per stage, both operands).
- `lds-read-prefetch`: token blocks are read 3 blocks ahead into an 8-slot register ring and every block feeds 4 MFMAs (one per weight block). One barrier per K tile, placed where the first block of the next K tile is read; it also releases the stage that the next copy overwrites (FlyDSL: 4 barriers per K step, the two wave groups one barrier apart).
- Scales: per K-tile pair 2 weight-group and 8 token-group dwords per lane straight to VGPRs, one pair ahead, in the hipBLASLt MX layout (32-row groups, 256 bytes per 256 K, byte `2*kh + sub-block` selected with `op_sel`/`op_sel_hi`). FlyDSL stages its row-major scales through LDS 4 K steps at a time and reads them byte by byte.
- `weight-sharing-xcd-map`: g = (wg % 8) · 25 + wg / 8, weight tile g / 2, token tile g % 2, so both token tiles of a weight tile run on one XCD and the second reads the weights from L2 (195 MB per call from beyond L2: weights 157, tokens 3 MB × 8 XCDs, scales, the 4 pairs split across XCDs).

The MX operand layout: a 16x16x128 FP8 operand lane l holds row l & 15 and the 16-byte K chunks (l >> 4) and (l >> 4) + 4 of the 128-byte K tile in its two register halves (the preshuffled weight layout encodes the same order). The first build read 32 contiguous bytes per lane and was wrong everywhere.

### `whole-line-output-store`

Each wave's 64 weight rows of one token are one 128-byte line of D. The wave writes its BF16 tile into a private 16 KB LDS area (128 tokens per round, chunks XOR-swizzled by token), then every lane reads 16 bytes and every `buffer_store_dwordx4` writes 8 whole lines. The base's 8-byte stores from the accumulators (32 bytes of a line per instruction) left 18.7k cycles per wave after the last MFMA (thread trace, 14k of them stalled on stores); with whole lines 7.1k. FlyDSL stores 2-byte elements (128 `buffer_store_short` per wave, 8.2k cycles after its last MFMA). Non-temporal 8-byte stores were +5.2 µs ([t3](results/t3.json)).

### `instruction-cache-fit`

New name (goal: the K loop fits the instruction cache). The fully unrolled 48-K-tile loop is 84 KB of code; the instruction cache is 64 KB per pair of CUs. With 4 weight register buffers the loop body repeats every 4 K tiles (token stage t % 4, weight buffer t % 4, scale buffer (t / 2) % 2, token register ring period 1), so tiles 0–43 run as an 11-trip loop of 4 K tiles and tiles 44–47 stay unrolled: 20 KB. The wait counts of the loop body are the most conservative of all trips. In isolation: 4 weight buffers unrolled +0.15, folded −2.4 ([t3](results/t3.json)). FlyDSL's compiled K loop is also fully unrolled (`range_constexpr`). Aligning the loop label to 64 bytes: +0.03.

### `output-store-hint`

Non-temporal output stores: −0.04 (−0.96 to +0.35), no measurable gain. Kept because with plain stores the pass medians of one run spread over up to 10 µs (77.7–88.2 in [t4](results/t4.json), 83.2–87.5 in [t3](results/t3.json)) while non-temporal stores are stable within 0.6 µs; at the final kernel plain stores measure −0.07 and −0.08 ([t9a/b](results/)).

### `tail-overlap`

New name (goal: overlap the output stores with the last MFMAs). The last 2 K tiles are computed token half by token half (tiles 46, 47 for tokens 0–127, then tiles 46, 47 for tokens 128–255; both token stages and both weight buffers are resident). The stores of the first half (LDS staging in the stage of tile 44, free by then) are interleaved with the second half's 64 MFMAs. −0.15 (−0.37 to +0.01); post-MFMA time 7.1k → 3.7k cycles per wave. FlyDSL stores after all MFMAs.

### `weight-load-hint`

New name. Non-temporal (`nt`) weight loads: −0.83 (−1.00 to −0.74); in two separate paired runs `nt` −1.24 / −1.14, `nt sc1` −1.37 / −1.10, `sc0` −0.22 / −0.15, `sc1` −0.18 / −0.13 ([t9a/b](results/)). Non-temporal token copies are +3.2 (the tokens are re-read by 100 workgroups from L2). FlyDSL's weight copies use the default policy.

## Where the time goes now

Thread trace (rocprofv3 ATT, eager, warm dispatch, ~2.0 GHz; per-wave median cycles; [att/](results/att)):

| Kernel | start → first VMEM | → first MFMA | MFMA span | last MFMA → end | wave lifetime | MFMA share (3072 × 32 cycles per SIMD) |
|---|---:|---:|---:|---:|---:|---:|
| hipbmm default (1 wave/SIMD, 2688 MFMAs) | 3924 | 2822 | 131212 | 17864 | 155744 | 55 % |
| hand-written base | 1216 | 7306 | 108244 | 18738 | 135446 | 73 % |
| + whole-line stores, loop folded, nt stores | 858 | 7518 | 102966 | 7132 | 118860 | 83 % |
| final | 978 | 7456 | 106826 | 3724 | 119116 | 83 % |
| FlyDSL tuned (2 waves/SIMD, 1536 MFMAs each) | 2494 | 5786 | 118660 | 8224 | 134076 | 73 % |

Per wave of the final kernel: MFMA issue 73.0k cycles (61 %), weight loads 11.9k (6.2k stalled at issue), token LDS-DMA 10.6k (6.9k stalled), LDS reads 7.5k, `lgkmcnt` waits 3.9k, SALU 3.9k, VALU 3.9k, barriers 1.5k. Of the 7.4k cycles to the first MFMA, ~4k are issue stalls of the first loads in the start burst of all 200 workgroups (the first weight load 1.2k, the first token copy 1.1k) and the rest waiting for the first weight tile from HBM; FlyDSL waits the same way (8.3k to its first MFMA). Inside the loop the 8.5k cycles above the MFMA time are spread over all 48 K tiles (~40–55 cycles of issue back-pressure per load, LDS-read waits, one barrier per K tile).

Counters (rocprofv3, 24 eager calls over the 8 slots, per-dispatch medians; [pmc/](results/pmc)):

| | final | FlyDSL `3x8` |
|---|---:|---:|
| read requests beyond L2 (128 B) | 1.52M (195 MB) | 1.50M (193 MB) |
| write requests beyond L2 | 410k | 435k |
| L2 read requests | 5.11M | 5.64M |
| LDS instructions | 1.31M | 2.76M |
| LDS bank-conflict cycles | 205k | 1.84M |
| `GRBM_GUI_ACTIVE` (eager) | 1.156M | 1.305M |
| MFMA FP8 ops | 314.6M | 314.6M |

Under the power cap the remaining levers are energy, not latency: the loop already keeps the MFMA pipe ~92 % busy between the first and the last MFMA. The large one is CU count (diagnostic −5 µs above), which needs a 248- or 256-workgroup decomposition with the same per-MFMA data movement; both designs built for it lost (tried table).

## Tried, not kept (paired, same runs as the compared kernels)

| Idea | Measured on | Δ µs | Source |
|---|---|---:|---|
| Token read lead 2 / 4 / 5 blocks instead of 3 | final structure before the weight hint | +1.84 / +0.48 / +0.57 | t6 |
| Weights 3 K tiles ahead instead of 2 | same | +0.35 | t6 |
| 3 token stages instead of 4 | same | −0.03 | t6 |
| First weight tile and first token tile issued before the second weight tile | loop folded | +0.1 | t4, t5a/b |
| Load spread: token copies of the next stage spread over 8 blocks across the K-tile boundary, weight loads in blocks 5–12 | final | +0.09 / +0.34 | t12a/b |
| Kernel-argument preload, first two weight K tiles issued before the kernel-argument wait (`kernarg-preload-loads`) | final | +0.11 / −0.19 | t13a/b |
| Loop label aligned to 64 bytes | final | +0.03 | chain1 |
| `sc0` / `sc1` weight loads | before the weight hint | −0.1 to −0.2 | t9a/b |
| Non-temporal token copies | before the weight hint | +3.1 / +3.3 | t9a/b |
| Plain output stores at the final structure | before the weight hint | −0.07 / −0.08 (unstable pass medians) | t9a/b |
| Weights by LDS-DMA into wave-private LDS stages, then `ds_read` (FlyDSL's weight path, 3 token stages) | final | +1.6 | t10 |
| MT208x256 on 248 workgroups (beyond FlyDSL; 4 waves along tokens, weights by LDS-DMA, tokens straight to registers): [emit_b.py](patches/emit_b.py) | vs the folded kernel | +14.9 | t7, t8 |
| Same, token copies by LDS-DMA into wave-private stages | vs final | +3.0 | t11 |

Why the 248-workgroup kernels lose: a 16x16 operand register always holds 16 token rows, so a direct token load touches 16 half lines (8 whole lines for a whole-row copy); a diagnostic with whole-line token loads (wrong output) runs 81.2 µs, the correct kernel 100.5, and without any MFMA the half-line token loads alone take 81 µs ([d3](results/d3.json), [p4](results/p4.json)). With the tokens copied through LDS instead, each workgroup issues 15 LDS-DMA copies per wave per K tile (both operands) and stalls 22k cycles per wave at their issue (thread trace [att/c0](results/att/c0)); FlyDSL's both-operand LDS path stalls the same way (13–14k cycles per wave).

## Validation

- Every chain row, every kept or tried variant and FlyDSL: strict probe on all slots (rel L2 1.66e-3, every element within 2⁻⁷|ref| + 2⁻¹⁰·rms), 20-launch bitwise determinism, bitwise equal to the production capture (`out 444374aed4b11b24`) ([chain-check.json](results/chain-check.json), `chk-*.json`, and the `check` section of every timing JSON).
- Negative control (weight scales rolled by one byte) fails for every row (rel L2 0.825) and for FlyDSL (1.165) ([chain-neg.json](results/chain-neg.json), [chain-neg-fly.json](results/chain-neg-fly.json)).
- Store map checked separately for the 248-workgroup kernel (accumulators replaced by their row or token index, [chkmap.py](patches/chkmap.py)).
- Timing gate: relaxed coordinator gate, PASS in every run used here (`results/idle/*-gate.txt`). Until run t4 the gate's process sampler watched GPU 4 (a copy error from l128's scripts; idle checks before and after each run always read GPU 5); every chain run, every row Δ and every tried-table value comes from later runs.

## Notes and pitfalls

- MX 16x16x128 FP8 operand layout: lane l's register halves hold K chunks (l >> 4) and (l >> 4) + 4 (16 bytes each), not 32 contiguous bytes.
- The buffer range check does not include `soffset`: an offset that can be out of range (rows past M) must be in the VGPR offset.
- `v_accvgpr_read` of a ring register: the emitter reuses ring VGPRs after the loop; lane constants needed in the epilogue must be recomputed (first 248-workgroup build stored nothing).
- VOP3 instructions take no literal on gfx950 (`v_mul_lo_u32 v, 6144, v` is rejected): constants go through an SGPR.
- Plain BF16 output stores make the graph-replay pass medians unstable on this shape (dirty lines written back during later passes); non-temporal stores do not.
- FlyDSL's tuned config is bimodal between runs here (93.1–93.7 vs 95.4–95.7 µs); compare against its best config per run.

## Artifacts

- [patches/](patches): `emit_l.py` (final kernel emitter; options S, D, NW, R, NS, EPI, STNT, FOLD/FOLD0, TAILH, WPOL/BPOL, WLDS, LSP, PRELOAD, PRO, ALIGN; diagnostics NOMFMA, NT, GRID, DGLDSH, DGNOW, DGNOB, DGWHOT, DGWDTL), `emit_b.py` (248-workgroup MT208x256 kernel; TLDS, NP; diagnostics DGLINE, DBGACC), `build_chain.sh`, `rt.py` (runner: production launch bridged onto each kernel, FlyDSL 8-wave configs on the same buffers via `--flyk 8w_<wpe>x<xcd>`, `ptime` sustained power mode), `chainsum.py`, `pick.py`, `cmpdump.py`, `chkmap.py`, `gate.py`, `timed.sh`, `gated.sh`, `idle.sh`, `att.sh` + `att_*.py`, `pmc.sh`, `gen.sh`.
- [cfg/](cfg): TensileLite configs (production, sweeps). Kernels: generated template `sweep-MT256x256x128_MI16x16x1_MIWT4_16_PGR2_PLR0_WG64_4_1.s` (from cfg/sweep.yaml); chain rows `c1`–`c6` hashed in [kernels/SHA256SUMS](kernels/SHA256SUMS), final `c6.s`.
- FlyDSL source of the tuned kernel: [mxfp8_gemm_8wave.py](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/mxfp8_gemm_8wave.py) and [gemm_a8w8_mxfp8_8wave.py](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/gemm_a8w8_mxfp8_8wave.py) at AITER `78f41670`.
- Remote: `round7/l512` on the MI350X host (captures, generated kernels, raw ATT and counter output).
- Published as [`dc59581e98`](https://github.com/rkayaith/rocm-libraries/commit/dc59581e98) "mxfp8-proto: l512" on `rkayaith/rocm-libraries` branch `rkayaith/mxfp8-proto` (parent `6c1e9a97f1`), under `projects/hipblaslt/prototypes/mxfp8-proto/s25600/l512/` (this file as README.md, emitters, scripts, configs, results; no `.s`). `build_chain.sh` regenerates every row from the generated template, which `gen.sh sweep` with [cfg/sweep.yaml](cfg/sweep.yaml) and `pick.py sweep` rebuild.
