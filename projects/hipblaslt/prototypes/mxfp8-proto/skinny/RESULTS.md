# skinny: M=1152 N=1/N=4 K=5120 and M=4096 N=1/N=4 K=1280 beat FlyDSL

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950), timing GPU 4 (PCI 0000:88:00.0), development/validation GPU 7 (PCI 0000:f9:00.0). Software as round7/SETUP.md (rocm-libraries develop `e20e1a01` CI build, AITER `78f41670`, FlyDSL 0.4.0). Dimensions are hipBLASLt problem dimensions: M = H2 (weight rows), N = T (tokens), K = H1; PyTorch `Y[N, M] = X[N, K] @ W[M, K].T`.

## Result

| M | N | K | hipbmm default (shipped skinny kernel) | Final (hand-written skinny kernel) | FlyDSL tuned | Final Δ vs FlyDSL tuned | Final Δ vs FlyDSL's best measured config |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1152 | 1 | 5120 | 5.103 | **3.045** | 4.626 | −1.584 (−1.595 to −1.582) | −1.58 (tuned is best) |
| 1152 | 4 | 5120 | 5.362 | **3.421** | 4.857 | −1.438 (−1.441 to −1.434) | −1.42 (`nb9_sk4_nt_sps` named, 4.845) |
| 4096 | 1 | 1280 | 3.998 | **2.780** | 2.905 | −0.126 (−0.127 to −0.122) | −0.126 (tuned is best) |
| 4096 | 4 | 1280 | 4.032 | **2.851** | 2.962 | −0.109 (−0.254 to −0.088) | −0.087 (−0.110 to −0.081) vs the tuned config called by name (2.939) |

µs, medians of three paired runs of different composition (full chain with real APIs; final + FlyDSL variants + prod with real APIs; full chain), Δ = median (range) of the per-run paired Δs. All gates PASS. Real APIs agree with the captures (M=1152: hipbmm 5.096–5.106 / 5.361–5.363, FlyDSL 4.646–4.651 / 4.861–4.871; M=4096 N=1: hipbmm 4.000, FlyDSL 2.903). At M=4096 N=4 the FlyDSL production call is bimodal over runs (2.94–3.11), the same tuned config called by name through `run_bmm_a8w8_mxfp8` is 2.93–2.96.

All kernels are hand-written assembly (not generated, not hooks): [patches/gen.py](patches/gen.py) (steps 1–2) and [patches/gen3.py](patches/gen3.py) (steps 3–8) emit them; [patches/build_chain.sh](patches/build_chain.sh) builds every row into kernels/chain (SHA256SUMS). They replay on the shipped skinny kernel's captured launch (same 96-byte argument set, relaid out for kernarg preload, see below).

## Where the shipped kernel loses

The default `hipb_mm` at M=1152 N=1–4 K=5120 is not a TensileLite kernel: the Equality shard `gfx950_..._SkinnyGEMM.yaml` routes it to the checked-in custom kernel `CustomKernels/skinny_mxfp8/gemm_BM16_TN1_LANES_K64_WAVES2_UP_ITERS0_PF4_GROUP1_NUM_XCDS8_...s` ("generated out of tree, then hand-edited"; the generator is not in the repo, so changes are made to the `.s`). It computes a 16×16 output tile over the whole K per 2-wave workgroup: 72 workgroups at M=1152, each streaming 80 KB of weights with 4 K steps (32 KB) in flight. Thread trace (N=1): its MFMA span is 2300 ns per wave (FlyDSL 670 ns with 144 workgroups × 40 KB, 9 stages, i.e. the whole split in flight), and 750 ns from wave start to the first load (FlyDSL 550). At M=4096 K=1280 the shard picks the 32×32 variant (`BM16_TN2_..._PF4_GROUP1_NUM_XCDS8`, 128 workgroups).

Shipped alternatives on the same buffers (sel-n1/n4-r1): the shipped VALU skinny kernel (`BM1_TN1_LANES_K16`, 4-row tiles, 288 workgroups) already matches FlyDSL at M=1152 N=1 (4.626 vs 4.631) but is 6.23 at N=4 (one workgroup per token); the 32×32 variants are 6.8–7.5. The shard (tuned on MI355X) picks the 5.10 µs kernel.

## Chain, M=1152 K=5120

Each row is applied on top of the previous one. N=1 / N=4 µs (rows 1–7 from the two full-chain runs, the final from all three).

| Kernel | N=1 µs | Δ µs | N=4 µs | Δ µs |
|---|---:|---:|---:|---:|
| hipbmm default (shipped skinny kernel) | 5.103 | | 5.362 | |
| 1. [`row-slice-mfma`](#row-slice-mfma) (new): 4 weight rows per one-wave workgroup over the whole K, all loads at entry, no split-K, 288 workgroups | 4.059 | −1.041 | 4.214 | −1.149 |
| 2. + [`kernarg-preload-loads`](#kernarg-preload-loads) | 3.800 | −0.260 | 4.106 | −0.107 |
| 3. + [`activation-lds`](#activation-lds): activations and their scales by LDS-DMA, weights to AGPRs, early weight loads, precomputed epilogue | 3.845 | +0.045 | 4.169 | +0.062 |
| 4. + [`cu-balanced-grid`](#cu-balanced-grid) (new): 256 workgroups, 4 or 5 rows each (5 rows × 3 K slices per MFMA) | 3.658 | −0.186 | 3.887 | −0.282 |
| 5. + [`nontemporal-weights`](#nontemporal-weights) | 3.436 | −0.223 | 3.612 | −0.275 |
| 6. + [`load-order`](#load-order): activation/scale LDS loads after the first 2 weight steps | 3.333 | −0.103 | 3.646 | +0.034 |
| 7. + [`xcd-grouping`](#xcd-grouping): the workgroups of one XCD take contiguous rows | 3.197 | −0.137 | 3.535 | −0.111 |
| 8. + [`aligned-slices`](#aligned-slices): 5 rows × 2 K slices per MFMA (20 steps, no partial step) | **3.045** | −0.153 | **3.421** | −0.117 |
| FlyDSL `t16x32x128_w1x2_nb9_sk4_nt_xcd_sps` (N=1) / `..._nt_sps` (N=4) | 4.626 | | 4.857 | |

Step 3 costs 0.05 on its own (on the unbalanced 288-workgroup grid); it is the base the balanced grid is built on (the per-workgroup activation reuse and 4–5-row packing need the generalised kernel).

## M=4096 K=1280

Same generator ([build_chain.sh](patches/build_chain.sh) `m4k_*`). At K=1280 one workgroup per CU (16 rows × 1 slice, 256 workgroups) is 2.999 / 3.030; two workgroups per CU (8 rows × 2 slices, 512 workgroups, weight loads of step 0 before the activation loads) is the final 2.780 / 2.851. Sweep (m4k/m4k2-n1-r1): 4 rows × 2 slices on 1024 workgroups 3.10, 2 rows × 4 slices on 2048 3.28, 4 rows × 4 slices 2.92; non-temporal weights ±0.00 here; activation loads first +0.10, after 5 weight steps +0.17.

## Steps

### `row-slice-mfma`

New, beyond FlyDSL (FlyDSL: 16-token × 32-row tiles, split K 4 ways, 160 workgroups, last-arrival reduction). One wave computes R weight rows × up to 4 tokens over the whole K, so there is no split-K reduction, and every load (weights, activations, both scale streams) is issued at wave start straight to registers. The 16 A rows of the 16×16×128 scaled MFMA are (weight row r, K slice q), the 16 B columns are (token t, K slice q'); the wanted dot products are the diagonal q = q', summed over the slices at the end (DPP for 4 slices, LDS for other counts). Each MFMA therefore consumes 2 KB of weights at any N ≤ 4 (a 16×16 tile at N = 1 uses 1/16 of the B operand). The gfx950 operand layout was established with synthetic tests: lane g (= lane / 16) holds K bytes [16g, +16) and [64 + 16g, +16) of each 128-K step and lane g's scale covers 32-K block g, so an MX block is split over two lanes and each lane's scale register holds the block of its hardware position. Weight scales stay in the shipped pre-swizzled layout (`HostPreSwizzle`), read per lane with a byte shift.

### `kernarg-preload-loads`

As in the m32b chain: the first argument dwords are preloaded into SGPRs and the weight loads are issued before any `s_load`. The custom kernel's argument order comes from its `custom.config` argument list, so the prototype reorders it (A, B, scalesA, scalesB, m, n, numWorkGroups, k first; [patches/relayout.py](patches/relayout.py)); the replay rebuilds the same 96-byte argument set in that order.

### `activation-lds`

Generalised kernel (gen3): weights go global → AGPRs (all steps in flight, 112–160 AGPRs), activations and activation scales are loaded with a few 1 KB LDS-DMA loads (out-of-bounds zero padding plus `ds_write` zero pads for the partial last step) and read with `ds_read`, the result goes through LDS. The weight loads run under a fixed valid-lane `exec`, the first two weight steps are issued before the scale and LDS setup, and the output addresses, masks and descriptor are computed before the MFMA loop.

### `cu-balanced-grid`

New. 288 one-wave workgroups on 256 CUs put two on 32 CUs; dropping the last 32 workgroups (diagnostic, wrong output) took 3.80 → 3.24 µs. The grid is now 256: workgroup w takes 4 contiguous rows plus, for w < M − 4·256, one extra row at 4·256 + w (5 rows packed as 5 rows × 3 slices = 15 of 16 MFMA rows, 14 steps, the partial last step masked). Strided rows (w, w + G, …) instead: +0.12 on this grid and +0.36 on the 288 grid (DRAM-page and scale-line locality of contiguous rows). FlyDSL does not balance (160 workgroups, 36 tiles padded to 40).

### `nontemporal-weights`

FlyDSL's `_nt`: weight loads with `nt`. −0.22 (N=1), −0.28 (N=4). On the weight-scale loads `nt` costs +1.3 (each scale line is read by about 7 workgroups), on the output stores +2.65 (kept plain, as the coordinator's s4096b note).

### `load-order`

The activation and scale LDS loads issued after the first two weight steps instead of first: −0.10 at N=1, +0.03 at N=4 (kept for both, one configuration). All weight loads first: +0.37.

### `xcd-grouping`

Counter finding: beyond-L2 read bytes per call were 7.53 MB against FlyDSL's 6.28 MB, because consecutive workgroups land on different XCDs (w % 8), so the 8 workgroups that share a 32-row weight-scale block each pull it into a different XCD's L2. With gidx = (w % 8)·(G / 8) + w / 8 each XCD's workgroups take contiguous rows, as FlyDSL's XCD tile order does ([bmm_a8w8_mxscale_gfx950.py#L413-L432](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L413-L432)); the final kernel reads 6.19 MB per call.

### `aligned-slices`

5 rows × 2 slices (10 of 16 MFMA rows, 20 steps): each weight load covers whole 128-byte lines per row and there is no partial last step. −0.15 / −0.12 on top of `xcd-grouping` (−0.06 before it).

## Validation

Every kernel in the tables: strict probe check (elementwise `|error| ≤ 2⁻⁷|ref| + 2⁻¹⁰ RMS(ref)`, rel L2 < 5e-3) on every one of the 72 rotating weight slots, 20-launch bitwise determinism, weight scales rotated by one byte fail (rel L2 0.85), weight rows rotated by one row in slots 0, 18 and 71 fail (rel L2 1.4–1.5) while the next slot passes, the 72 weight slots are distinct, non-overlapping allocations ([chain-n1-r1.json](results/chain-n1-r1.json) `checks`). FlyDSL configs called by name pass the same strict, determinism and wrong-scale checks.

Beyond-L2 read bytes per call (rocprofv3 `TCC_EA0_RDREQ` 128B/64B, medians of 77–79 dispatches cycling the 72 slots; all requests counted as DRAM): M=1152 N=1 final 6.19 MB, FlyDSL 6.28, prod 6.27; N=4 final 6.32, FlyDSL 6.41; M=4096 N=1 final 5.44, FlyDSL 5.33; N=4 final 5.47, FlyDSL 5.36 (weights 5.90 / 5.24 MB plus 0.18 / 0.16 MB of weight scales). So every call reads the full weights from beyond L2; the timing is not helped by caching across slots.

## Remaining time (thread trace, M=1152 N=1)

Per wave (32 traced, one per SE): wave start → first activation load 208 ns, → first MFMA 1208 ns, MFMA span 382, after the last MFMA 236; last wave ends 2485 ns after the first wave starts (FlyDSL 3807, shipped kernel 4742). The wave is busy issuing: 60 VMEM (640 stall cycles), 64 LDS (938), 110 SALU, 108 VALU instructions; it waits on `vmcnt` only 147 cycles. Diagnostics with wrong results (x1–x3-n1-r1): no `ds_read`s 3.044, no `ds_read`s or MFMAs 3.036 (compute is off the critical path), no weight-scale loads 2.935, no activation/scale LDS loads 2.967, weights only 2.906, a near-empty kernel (two weight loads, one store) 2.411. So 2.41 µs is launch, one DRAM round trip and the store, the 5.9 MB weight stream adds 0.49, the scale and activation loads 0.14. At M=4096 K=1280: near-empty 2.257, weights only 2.726, final 2.778.

## Tried without gain

| Idea | Δ µs | Reason |
|---|---:|---|
| Weight-scale panel by LDS-DMA (4 loads instead of 20 per-step dword loads, then `ds_read`) | +0.15 (N=1), −0.01 (N=4) | the extra LDS-DMA loads delay the activation data that gates the first MFMA |
| K split over 2 or 4 waves of the workgroup, LDS reduction | +0.07 / +0.11 (N=1), +0.12 / +0.13 (N=4) | not issue-bound in the way that helps: more waves share the CU's memory path |
| Activation `ds_read`s pipelined 2–4 steps ahead, or masked to the token lanes | ±0.00 | LDS reads are off the critical path |
| Extra idle waves per workgroup (dispatch) | +0.01 | |
| `sc0` / `sc1` on the weight loads | ±0.00 | |

## Production notes

- A new custom kernel (or a replacement of `BM16_TN1`): custom.config with the reordered argument list (for preload), `numWorkGroups` set to the CU count (256 on MI350X/MI355X) rather than `TilesXYBatch`, and predicates m ≥ 4·256 rows for the 4/5-row split, n ≤ 4, K multiple of 256, unit strides, beta 0, as the shipped kernel's. The prototype bakes K into the code (5120, 1280); a production kernel needs a K loop or K variants and the shard entries for the six DeepSeek pairs.
- The Equality shard is tuned on MI355X; on MI350X its existing VALU kernel would already tie FlyDSL at M=1152 N=1.

## Commit

Pushed as "mxfp8-proto: skinny" on `rkayaith/mxfp8-proto` (generators, harness, results; no `.s`).
