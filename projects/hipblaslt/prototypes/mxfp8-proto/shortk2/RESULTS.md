# shortk2: decode N=1/N=4 at five (M, K) and N=32 K=1280 at M=4096, 8192: every lead widened

PyTorch `Y[N, M] = X[N, K] @ W[M, K].T` with MXFP8 E4M3 operands, UE8M0 scales (1×32 activation blocks, 32×32 weight blocks) and BF16 output; all dimensions are hipBLASLt problem dimensions: M = H2 (weight rows, A), N = T (tokens, B), K = H1. Task (round8/shortk2.md): apply round8/shortk's steps (compact scales, register epilogue, activation lookahead, cross-tile LDS prefetch) to every gen3 decode shape and to the two N=32 K=1280 shapes, check each step per shape, look for shape-specific gains, and attribute what remains against a weights-only stream.

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs). Timing and every unvalidated or diagnostic kernel on physical GPU 6 (PCI `0000:e8:00.0`). Shared dev GPU 7 was used once, to dump the ISA of a validated FlyDSL config. Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk2` (round7 environment image `sha256:df83b293…`): hipBLASLt TheRock CI develop `e20e1a01` (`libhipblaslt.so.1.5` `5a87cb01…`), AITER `78f41670`, vLLM `ef674770`, FlyDSL 0.4.0, asmlab `62827327` ([results/environment-audit.json](results/environment-audit.json)).

## Result

| M | N | K | hipbmm default | Previous final (retime48 kernel) | **Final** | FlyDSL tuned | FlyDSL best per run | Final Δ vs FlyDSL best | Final Δ vs FlyDSL tuned |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1152 | 1 | 5120 | 5.116 | 3.056 | **2.923** | 4.641 | 4.185 | -1.261 (-1.264 to -1.259) | -1.720 |
| 1152 | 4 | 5120 | 5.385 | 3.437 | **3.163** | 4.903 | 4.251 | -1.087 (-1.088 to -1.087) | -1.740 |
| 1792 | 1 | 5120 | 5.202 | 3.478 | **3.220** | 5.491 | 4.379 | -1.157 (-1.159 to -1.151) | -2.268 |
| 1792 | 4 | 5120 | 5.467 | 3.933 | **3.560** | 4.442 | 4.427 | -0.867 (-0.916 to -0.805) | -0.882 |
| 4096 | 1 | 1280 | 4.006 | 2.781 | **2.690** | 2.897 | 2.880 | -0.186 (-0.191 to -0.182) | -0.207 |
| 4096 | 4 | 1280 | 4.042 | 2.855 | **2.775** | 3.112 | 3.017 | -0.241 (-0.262 to -0.232) | -0.337 |
| 5120 | 1 | 2048 | 4.786 | 3.696 | **3.569** | 3.894 | 3.823 | -0.255 (-0.258 to -0.245) | -0.329 |
| 5120 | 4 | 2048 | 4.925 | 3.842 | **3.677** | 3.908 | 3.873 | -0.194 (-0.196 to -0.192) | -0.224 |
| 8192 | 1 | 1280 | 4.619 | 3.624 | **3.511** | 3.658 | 3.646 | -0.143 (-0.198 to -0.122) | -0.149 |
| 8192 | 4 | 1280 | 4.700 | 3.659 | **3.481** | 3.656 | 3.653 | -0.173 (-0.199 to -0.162) | -0.173 |
| 4096 | 32 | 1280 | 9.162 | 3.341 | **3.297** | 3.672 | 3.581 | -0.283 (-0.286 to -0.279) | -0.378 |
| 8192 | 32 | 1280 | 9.238 | 4.292 | **4.092** | 4.353 | 4.330 | -0.238 (-0.255 to -0.228) | -0.264 |

µs, medians of three repeated paired runs in three different orders; Δ = median (min to max) of the per-run paired differences ([results/fin{1,2,3}-SHAPE.json](results), tables by [patches/fintab.py](patches/fintab.py), [patches/finsum.py](patches/finsum.py) → [results/finsum.md](results/finsum.md)). "FlyDSL best per run" is the fastest validated FlyDSL row of each run: the production (tuned) call plus 11–20 named configs per run on the same buffers. Those configs are the flysweep neighbourhood of the tuned config, the best configs of earlier rounds and a refinement neighbourhood around the two fastest configs of a wide FlyDSL sweep ([FlyDSL configs](#flydsl-configs)). "Previous final" is the retime48 kernel padded with all hazscan rules (row `base` in the chains), timed in the same runs.

The wide FlyDSL sweep found much faster FlyDSL configs than the tuned one at K=5120 (`t16x16x512_w1x1_nb8_sk1_bd3_nt_sps`: 4.19 vs tuned 4.64 at M=1152 N=1, 4.38 vs 5.49 at M=1792 N=1). Earlier tables (retime48: −1.57, −1.43, −1.94, −0.57 at M=1152 N=1/4, M=1792 N=1/4) compared against the weaker tuned neighbourhood. The leads above are against the new best.

Kinds: all decode rows are hand-written assembly ([patches/gen3.py](patches/gen3.py), the round8/skinny generator with this task's options). The N=32 rows are hand-patched assembly: [patches/fast4k.py](patches/fast4k.py), the s4096b emitter, on round 7's generated TensileLite MT32x32x256 kernel `d3.s`. Each replays on the production `hipb_mm` launch of its shape. [patches/build_final.sh](patches/build_final.sh) rebuilds every chain row, final and leave-one-out kernel (76 kernels, byte-identical to the timed ones; hashes in [kernels/fin/SHA256SUMS](kernels/fin/SHA256SUMS)). Every kernel is padded by coverage's `hazfix.py` and `hazscan.py fix`, and `hazscan.py scan` reports 0 sites.

Final specs (rt.py `--v` syntax, files under the task workspace `kernels/`; decode bind layout `plc` = row-major weights + compact weight scales, N=32 `pc` = preshuffled weights + compact scales):

| M | N | K | Kernel | Launch | Generator options |
|---:|---:|---:|---|---|---|
| 1152 | 1 | 5120 | `d/m1152_n1_3.s` (`45a5b58b`) | grid 256 | gen3 `K=5120 R=5 S=2 rows=c RC=4 nt=1 xcd=1 xpos=2 csa=1 repi=1 rpre=1` |
| 1152 | 4 | 5120 | `d/m1152_n4_x4r.s` (`cf34005f`) | grid 256 | same, `xpos=4 xreg=1` |
| 1792 | 1 | 5120 | `d/m1792_n1_x5.s` (`6c6ce0e6`) | grid 256 | `K=5120 R=7 S=2 rows=c RC=7 nt=1 xcd=1 xpos=5 csa=1 repi=1 rpre=1` |
| 1792 | 4 | 5120 | `d/m1792_n4_3r.s` (`9fd148e1`) | grid 256 | same, `xpos=2 xreg=1` |
| 4096 | 1 / 4 | 1280 | `d/m4096_n{1,4}_3.s` (`923c8aac` / `b95d83b2`) | grid 512 | `K=1280 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=1 csa=1 repi=1 rpre=1` |
| 5120 | 1 | 2048 | `d/m5120_n1_x1.s` (`b62089f4`) | grid 640 | `K=2048 R=8 S=2 rows=c RC=8 nt=1 xcd=1 xpos=1 csa=1 repi=1 rpre=1` |
| 5120 | 4 | 2048 | `d/m5120_n4_3.s` (`1be979a7`) | grid 640 | same, `xpos=2` |
| 8192 | 1 / 4 | 1280 | `d/m8192_n{1,4}_3.s` (same code as M=4096) | grid 1024 | as M=4096 |
| 4096 | 32 | 1280 | `n32/m4096_p2d.s` (`0f66b1fc`) | `256:0x40010001:block=64,sk=4096/32/1280/16/32/256/0` | fast4k `m=4096 waves=1 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=5 strict=1 aw=post pre=2 ord=P+B0+B1+A2+A3+B2+A4 lb=3 lrp=1` |
| 8192 | 32 | 1280 | `n32/m8192_p2c.s` (`9e03d292`) | `256:0x40010001:block=128,sk=8192/32/1280/32/32/256/0` | same with `m=8192 waves=2 ord=P+B0+A2+B1+A3+B2+A4` |

Decode launch spec: `plc:kernels/d/FILE.s:GRID:0:relayout=2,block=64,p32=40/GRID`.

## Chains

Rows are applied on top of the previous row of the same column; cell = median µs (paired Δ vs the previous row of that column, median, min to max). The reference row (shortk's register-epilogue form) is not part of any chain.

#### Decode, K=5120

| Step | M=1152 N=1 K=5120 | M=1152 N=4 K=5120 | M=1792 N=1 K=5120 | M=1792 N=4 K=5120 |
|---|---:|---:|---:|---:|
| hipbmm default (shipped skinny kernel) | 5.116 | 5.385 | 5.202 | 5.467 |
| Base: retime48 kernel (coverage sk/sk8, gen3), all hazscan rules | 3.056 (-2.061, -2.064 to -2.058) | 3.437 (-1.944, -1.959 to -1.943) | 3.478 (-1.716, -1.736 to -1.715) | 3.933 (-1.533, -1.592 to -1.492) |
| + AIHPBLAS-5999-compact-scales (generalized panel slots) | 2.990 (-0.065, -0.066 to -0.062) | 3.311 (-0.126, -0.127 to -0.124) | 3.410 (-0.068, -0.070 to -0.063) | 3.799 (-0.137, -0.180 to -0.071) |
| + register-epilogue, store setup before the MFMA loop | 2.923 (-0.069, -0.070 to -0.067) | 3.241 (-0.071, -0.071 to -0.068) | 3.334 (-0.077, -0.080 to -0.072) | 3.738 (-0.063, -0.066 to -0.057) |
| + activation-registers (new) | – | 3.202 (-0.041, -0.041 to -0.039) | – | 3.560 (-0.179, -0.227 to -0.115) |
| + load-order (re-tuned weight steps ahead of the activation loads) | – | 3.163 (-0.038, -0.039 to -0.036) | 3.220 (-0.114, -0.115 to -0.113) | – |
| reference: register-epilogue with the setup after the MFMAs (shortk form; Δ vs compact scales) | 3.034 (+0.043, +0.042 to +0.044) | – | – | – |
| FlyDSL best per run / final Δ | 4.185 / -1.261 (-1.264 to -1.259) | 4.251 / -1.087 (-1.088 to -1.087) | 4.379 / -1.157 (-1.159 to -1.151) | 4.427 / -0.867 (-0.916 to -0.805) |

#### Decode, K=1280 and K=2048

| Step | M=4096 N=1 K=1280 | M=4096 N=4 K=1280 | M=5120 N=1 K=2048 | M=5120 N=4 K=2048 | M=8192 N=1 K=1280 | M=8192 N=4 K=1280 |
|---|---:|---:|---:|---:|---:|---:|
| hipbmm default (shipped skinny kernel) | 4.006 | 4.042 | 4.786 | 4.925 | 4.619 | 4.700 |
| Base: retime48 kernel (coverage sk/sk8, gen3), all hazscan rules | 2.781 (-1.222, -1.226 to -1.221) | 2.855 (-1.183, -1.187 to -1.181) | 3.696 (-1.094, -1.100 to -1.087) | 3.842 (-1.076, -1.093 to -1.075) | 3.624 (-0.984, -1.082 to -0.977) | 3.659 (-1.059, -1.081 to -0.974) |
| + AIHPBLAS-5999-compact-scales (generalized panel slots) | 2.774 (-0.009, -0.009 to -0.007) | 2.839 (-0.016, -0.016 to -0.015) | 3.682 (-0.015, -0.016 to -0.012) | 3.763 (-0.087, -0.089 to -0.079) | 3.599 (-0.026, -0.032 to -0.022) | 3.556 (-0.080, -0.142 to -0.072) |
| + register-epilogue, store setup before the MFMA loop | 2.690 (-0.079, -0.085 to -0.078) | 2.775 (-0.064, -0.068 to -0.064) | 3.599 (-0.085, -0.087 to -0.081) | 3.677 (-0.079, -0.087 to -0.074) | 3.511 (-0.086, -0.152 to -0.011) | 3.481 (-0.076, -0.094 to -0.075) |
| + activation-registers (new) | – | – | – | – | – | – |
| + load-order (re-tuned weight steps ahead of the activation loads) | – | – | 3.569 (-0.030, -0.039 to -0.027) | – | – | – |
| reference: register-epilogue with the setup after the MFMAs (shortk form; Δ vs compact scales) | 2.742 (-0.032, -0.034 to -0.028) | 2.822 (-0.017, -0.018 to -0.017) | – | 3.733 (-0.029, -0.031 to -0.026) | 3.563 (-0.032, -0.036 to +0.039) | 3.537 (-0.024, -0.042 to +0.006) |
| FlyDSL best per run / final Δ | 2.880 / -0.186 (-0.191 to -0.182) | 3.017 / -0.241 (-0.262 to -0.232) | 3.823 / -0.255 (-0.258 to -0.245) | 3.873 / -0.194 (-0.196 to -0.192) | 3.646 / -0.143 (-0.198 to -0.122) | 3.653 / -0.173 (-0.199 to -0.162) |

#### N=32

| Step | M=4096 N=32 K=1280 | M=8192 N=32 K=1280 |
|---|---:|---:|
| hipbmm default (TensileLite StreamK) | 9.162 | 9.238 |
| Base: retime48 kernel (coverage q1 / q2, s4096b emitter), all hazscan rules | 3.341 (-5.821, -5.822 to -5.821) | 4.292 (-4.945, -4.957 to -4.940) |
| + activation-lookahead (lb=3) | 3.380 (+0.039, +0.035 to +0.040) | 4.396 (+0.103, +0.102 to +0.105) |
| + cross-tile-lds-prefetch | 3.318 (-0.060, -0.063 to -0.059) | 4.208 (-0.188, -0.188 to -0.187) |
| + load-order (prologue issue order) | 3.297 (-0.023, -0.025 to -0.019) | 4.092 (-0.117, -0.118 to -0.114) |
| FlyDSL best per run / final Δ | 3.581 / -0.283 (-0.286 to -0.279) | 4.330 / -0.238 (-0.255 to -0.228) |

Leave-one-out at the finals (same runs; Δ = final without the step − final, median (min to max)):

| Shape | without compact scales | without register-epilogue | without activation-registers | without load-order retune |
|---|---:|---:|---:|---:|
| M=1152 N=1 K=5120 | +0.063 (+0.063 to +0.063) | +0.069 (+0.067 to +0.070) | – | – |
| M=1152 N=4 K=5120 | +0.186 (+0.184 to +0.186) | +0.066 (+0.065 to +0.068) | (chain −0.041) | +0.038 (+0.036 to +0.039) |
| M=1792 N=1 K=5120 | +0.116 (+0.115 to +0.120) | +0.079 (+0.067 to +0.087) | – | +0.114 (+0.113 to +0.115) |
| M=1792 N=4 K=5120 | +0.072 (+0.036 to +0.105) | +0.036 (+0.017 to +0.056) | +0.179 (+0.115 to +0.227); load-order xpos 4 instead: +0.133 (+0.087 to +0.161) | – |
| M=4096 N=1 K=1280 | +0.013 (+0.010 to +0.017) | +0.079 (+0.078 to +0.085) | – | – |
| M=4096 N=4 K=1280 | +0.013 (+0.010 to +0.015) | +0.064 (+0.064 to +0.068) | – | – |
| M=5120 N=1 K=2048 | +0.051 (+0.050 to +0.051) | +0.092 (+0.079 to +0.094) | – | +0.030 (+0.027 to +0.039) |
| M=5120 N=4 K=2048 | +0.092 (+0.092 to +0.102) | +0.079 (+0.074 to +0.087) | – | – |
| M=8192 N=1 K=1280 | +0.025 (+0.019 to +0.026) | +0.086 (+0.011 to +0.152) | – | – |
| M=8192 N=4 K=1280 | +0.068 (+0.061 to +0.171) | +0.076 (+0.075 to +0.094) | – | – |

| Shape | without activation-lookahead | without cross-tile-lds-prefetch | without load-order (prologue order) |
|---|---:|---:|---:|
| M=4096 N=32 K=1280 | +0.007 (+0.005 to +0.008) | +0.084 (+0.082 to +0.084) | +0.023 (+0.019 to +0.025) |
| M=8192 N=32 K=1280 | +0.057 (+0.052 to +0.058) | +0.169 (+0.168 to +0.180) | +0.117 (+0.114 to +0.118) |

At N=32 activation-lookahead alone is slower (chain row +0.04 / +0.10). It pays only together with cross-tile-lds-prefetch, and leave-one-out at the final keeps it positive (+0.007 / +0.057). The register-epilogue row of the reference form (store setup after the MFMAs, as in shortk) is +0.043 at M=1152 N=1 and −0.017 to −0.032 at K ≤ 2048. Hoisting the setup is worth −0.05 to −0.11 on top.

M=8192 shows shortk's run-stable per-instance timing bands (identical code, different instances, ±0.05–0.08): the nine final instances per shape (final + two sacrificial copies × three runs) are 3.441–3.524 (N=1) and 3.453–3.562 (N=4), and every one beats the FlyDSL best of its run (Δ −0.133 (−0.203 to −0.122) and −0.171 (−0.199 to −0.092)). The xreg kernel at M=1792 N=4 has the same kind of spread (3.494–3.621, every instance below FlyDSL's 4.43). At all other shapes the nine instances agree within 0.005–0.019 µs.

## Steps

### `AIHPBLAS-5999-compact-scales`

As in round8/shortk (FlyDSL's weight-scale format: the compact `SW[M/32, K/32]` tensor, one byte per 32×32 block): the workgroup's block row is LDS-DMA'd once with the activation loads into a 256-byte panel, and each MFMA step reads the lane's byte with `ds_read_u8` (FlyDSL reads the same tensor with `ds_read_u8`, round8/s5120 FlyDSL ISA lines 304–306). shortk required all rows of a workgroup to share one 32-row block (R ≤ RC, 32 % RC == 0). Generalized here (gen3 `csa`): up to three panel slots, the block of the first contiguous row, the next block when RC does not divide 32 (7 contiguous rows can straddle a block boundary at M=1792), and the block of the extra row r = RC at M=1152 (rows 4·w..4·w+3 plus row 1024 + w). Each lane selects its slot from its own row (`(row >> 5) − first block`, clamped; extra row slot 2). Single-slot builds are byte-identical to shortk's kernels. N=32 kernels already had it (s4096b `cs=1`).

### `register-epilogue`

Name from round8/dec25600; shortk applied it to gen3 (diagonal sums of the row-slice MFMA by two DPP adds, one dword store per lane instead of the LDS round trip). Two changes here. (1) Generalized to odd R, the extra row and odd row bases (M=1152 R=5 RC=4, M=1792 R=7): rows 2g and 2g+1 are stored as two 16-bit stores (`buffer_store_short` / `_d16_hi`) unless both are contiguous rows at an even index (one dword, shortk's form). (2) The store addresses and exec masks are computed before the MFMA loop (`rpre`), as the LDS epilogue it replaces already did; shortk's form computed them after the last MFMA. Measured against compact scales: with the hoisted setup −0.063 to −0.077 at K=5120 and −0.064 to −0.086 at K ≤ 2048; shortk's form +0.043 at M=1152 N=1 and −0.017 to −0.032 at K ≤ 2048. Beyond FlyDSL (FlyDSL's 16-token decode tile has no diagonal reduction).

### `activation-registers` (new, beyond FlyDSL)

Goal: take the activations of an N=4 decode workgroup off the LDS-DMA path. Each MFMA step's activation slice is loaded straight into the B registers of that step's MFMA (two `buffer_load_dwordx4` per step, lane address t·K + the lane's K offset; token lanes t ≥ n read out of bounds and get 0), interleaved with the step's weight loads, instead of 21 × 1 KB LDS-DMA loads ahead of the loop plus two `ds_read_b128` per step. LDS per workgroup drops from 28 KB to 6.6 KB. FlyDSL's decode kernel (`t16x16x512_w1x1_nb8_bd3`, ISA dumped at M=1792 N=4: [results/flyasm](results/flyasm)) loads the activations by LDS-DMA, 8 × 1 KB per 512-K stage for its 16-token tile (lines 109–150), with dword LDS-DMA loads of both scale tensors (lines 155, 159). The step wins only at N=4 K=5120 (M=1152 −0.041, M=1792 −0.179 in the final runs); at N=1 and at K ≤ 2048 it is slower (+0.02 to +0.17 in one run each: per step two more vector-memory instructions for 128–512 useful bytes).

### `load-order` (re-tuned)

The base kernels already contain round8/skinny's `load-order` (weight steps issued before the activation and scale LDS loads: 2 at K ≥ 2048, 1 at K=1280). With the new epilogue and loads the best count changed at three shapes: M=1792 N=1 5 steps, M=5120 N=1 1 step, M=1152 N=4 (with activation-registers) 4 steps. Sweeps: [results/x1-*](results), [results/c1-*](results), [results/xr2-*](results). At N=32 the same goal (which weight tiles go out ahead of the activation tiles) is the prologue issue order of the s4096b emitter: weight K tile 2 moved from before the kernel-argument wait to after it, interleaved with activation tiles 0–2 (M=8192 `P+B0+A2+B1+A3+B2+A4`, M=4096 `P+B0+B1+A2+A3+B2+A4`). FlyDSL issues stage loads in K order, all weights of a stage then the activations (round8/s4096b FlyDSL ISA).

### `activation-lookahead` and `cross-tile-lds-prefetch` (N=32)

From round8/shortk (s5120 kernel), added to the s4096b emitter (`fast4k.py lb=`, `lrp=`). activation-lookahead: only activation K tiles 0–2 of 5 in the prologue, tile t+3 issued right after K tile t's `vmcnt` wait. FlyDSL issues all its activation stages before its first barrier, so this goes beyond FlyDSL. cross-tile-lds-prefetch: K tile t+1's `vmcnt` wait, barrier and LDS reads (into the other register buffer) before K tile t's MFMAs, with a partial `lgkmcnt` wait for tile t's 10 reads; FlyDSL does the same per stage (round8/s5120 FlyDSL ISA lines 382–385). lb sweep at the base: lb=2 +0.21/+0.22, lb=3 +0.04/+0.11, lb=4 ±0/−0.01 alone (M=4096/M=8192); only together with the prefetch is lb=3 best.
## What is left

Load- and compute-removal diagnostics (wrong output; one paired run each, same gate; [patches/bdg2.sh](patches/bdg2.sh), [patches/bdg.sh](patches/bdg.sh), [patches/diagtab.py](patches/diagtab.py)). Columns: `empty` = `s_endpgm` at entry (launch + graph gap); `one weight step` = all activation/scale loads but only weight step 0; `weights only` = weights + compact-scale panel, no activation or token-scale loads, no LDS reads, no MFMAs; `loads, no compute` = every load, no LDS reads / MFMAs; `no activation loads` = compute kept, activation and token-scale loads removed.

At the finals ([results/dfin-*](results); the M=8192 rows lie within its instance bands):

| M | N | K | kernel | empty | one weight step | weights only | loads, no compute | no activation loads | kernel | kernel − weights only |
|---:|---:|---:|---|---:|---:|---:|---:|---:|---:|---:|
| 1152 | 1 | 5120 | 3 | 1.837 | 2.758 | 2.803 | 2.905 | 2.855 | 2.917 | +0.114 |
| 1152 | 4 | 5120 | x4r | 1.839 | 2.719 | 2.803 | 3.149 | 2.881 | 3.163 | +0.359 |
| 1792 | 1 | 5120 | x5 | 1.880 | 2.759 | 3.157 | 3.190 | 3.177 | 3.205 | +0.048 |
| 1792 | 4 | 5120 | 3r | 1.877 | 2.876 | 3.224 | 3.479 | 3.244 | 3.533 | +0.310 |
| 4096 | 1 | 1280 | 3 | 1.855 | 2.339 | 2.593 | 2.611 | 2.671 | 2.695 | +0.102 |
| 4096 | 4 | 1280 | 3 | 1.861 | 2.421 | 2.625 | 2.692 | 2.712 | 2.780 | +0.156 |
| 5120 | 1 | 2048 | x1 | 1.894 | 2.579 | 3.465 | 3.506 | 3.536 | 3.543 | +0.078 |
| 5120 | 4 | 2048 | 3 | 1.923 | 2.882 | 3.533 | 3.596 | 3.646 | 3.652 | +0.119 |
| 8192 | 1 | 1280 | 3 | 1.916 | 2.655 | 3.341 | 3.347 | 3.486 | 3.419 | +0.077 |
| 8192 | 4 | 1280 | 3 | 1.915 | 2.800 | 3.354 | 3.361 | 3.452 | 3.518 | +0.164 |

Reading:

- N=1 at K=5120: the finals are 0.05 (M=1792) and 0.11 (M=1152) µs above the weights-only stream. At M=1152 the stream is latency-bound: with only one weight step (activations kept) the kernel takes 2.758, with all 5.9 MB of weights and no activations 2.803. At M=1792 the 9.2 MB take 1.28 µs above the empty kernel (7.2 TB/s including the first DRAM latency).
- N=4 at K=5120: 0.31 (M=1792) / 0.36 (M=1152) remain, all in the activation loads. With every load issued and no compute the kernel already takes 3.479 / 3.149, while removing only the activation and token-scale loads gives 3.244 / 2.881, i.e. weights only + 0.02 / 0.08. Per workgroup the activations are 20 KB (4 tokens × 5120 B) against 36 KB / 23 KB of weights; every one of the 256 workgroups reads the same 20 KB. Neither fewer bytes (token-scale gather: ±0.01) nor dropping the LDS path (activation-registers: −0.04 / −0.18, included) removes this. What is left is the cost of 40 more vector-memory instructions per wave. Issuing the activation-register loads only for the real-token lanes (`xmask`) changes nothing (+0.00 to +0.02), so it is not TA lane work either.
- K ≤ 2048: 0.08–0.16 above weights only. The activation loads account for 0.01–0.09 (`no activation loads` vs `kernel`), the LDS reads, MFMAs and epilogue for 0.04–0.09 (`loads, no compute` vs `kernel`); M=8192 values lie within its instance bands. Halving the dependent MFMA chain (split-accumulator, below) did not reduce the compute part. The weights-only streams move 5.2–10.5 MB at 6.5–7.4 TB/s measured above the empty kernel (M=4096: 5.2 MB in 0.74 µs; M=8192: 10.5 MB in 1.43 µs; M=5120: 10.5 MB in 1.57–1.61 µs).
- N=32 (diagnostics at the finals, [results/dfin-32_*](results), fast4k `dno=`/`empty=1`): M=8192 empty 1.887, no loads 2.380, activations only 2.729, weights only 3.746, final 4.079. M=4096: empty 1.833, no loads 2.160, activations only 2.793, weights only 2.896, final 3.296. Over the weights alone the activations still add 0.33 (M=8192) / 0.40 (M=4096); load-order and the prefetch took 0.12 / 0.03 of that since retime48. Per CU the M=8192 kernel moves 40 KB of weights and 40 KB of activations, and shortk's thread trace of the same kernel family showed the waves stalled issuing LDS-DMA loads; fewer bytes per CU would need a split-K exchange (shortk: no net gain at M=5120 N=32).

Thread trace (rocprofv3 ATT, one dispatch under full rotation, per-wave medians; tracing staggers the wave starts over ~15k cycles, so only the instruction-class split is used; [patches/batch9.sh](patches/batch9.sh), [results/att](results/att)):

| Kernel | wave ns | issuing vector-memory loads (stall cycles) | issuing LDS-DMA loads (stall cycles) | waiting for data (`vmcnt`) | waiting for LDS (`lgkmcnt`) | SALU | LDS | MFMA |
|---|---:|---:|---:|---:|---:|---:|---:|---:|
| ours, M=1792 N=4 final (activation-registers) | 2140 | 34% (1134) | 1% | 16% | 0% | 23% | 4% | 3% |
| ours, same without activation-registers | 2420 | 23% (989) | 4% | 20% | – | 20% | 14% | 3% |
| FlyDSL `t16x16x512_w1x1_nb8_bd3`, M=1792 N=4 | 3728 | 5% | 18% (1035) | 14% | 9% | 18% | 11% | 6% |
| ours, M=8192 N=32 final | 2990 | 13% (768) | 18% (997) | 26% | 4% | 11% | 4% | 8% |
| FlyDSL `t32x32x128_w1x2_nb9`, M=8192 N=32 | 2704 | – | 29% (1442) | 15% | 12% | 13% | 8% | 4% |

At both shapes what is left is load issue: a wave can add a load only as earlier ones drain, and our kernels already issue all of a workgroup's bytes with the widest per-lane loads (16 B). The SALU share at M=1792 N=4 (142 instructions per wave: exec switches around the activation loads, hazard padding, address setup) is mostly hidden behind those stalls (492 stall cycles). Fewer issue cycles per CU would need fewer bytes per CU, i.e. a split-K exchange, which round8/shortk measured as no net gain at N=32 M=5120. The activation-register loads already skip the LDS write and read; restricting them to real-token lanes (`xmask`) changed nothing. Remaining ideas (grouping the activation loads of two steps to halve the exec switches, split-K at N=4) are each bounded by the SALU or exchange cost and judged low value against leads of 0.87–1.26 µs (K=5120) and 0.14–0.28 µs elsewhere.

## FlyDSL configs

Every run times the FlyDSL production call (tuned) and, on the same buffers, the flysweep neighbourhood of the tuned config ([patches/flysweep.py](patches/flysweep.py)), the best named configs of earlier rounds ([patches/flyx.txt](patches/flyx.txt)) and a refinement neighbourhood ([patches/flyref.py](patches/flyref.py) → [patches/flyref.txt](patches/flyref.txt): nb ±1/±2, bd 2/3/4, sk 1/2/4, xcd toggled) of the two fastest configs of a wide sweep ([patches/flywide.py](patches/flywide.py): tile families t{16,32}x{16,32}x{128,256,512}, w1x1/w1x2, nb 4/7/10, sk 1/2/4 at K=5120, bd none/3; 18–74 configs per shape, one run each, [results/w1-*](results)). Fastest configs in the final runs (µs, run 1):

| Shape | Tuned (production) | Fastest | 2nd | 3rd |
|---|---|---|---|---|
| M=1152 N=1 K=5120 | `t16x32x128_w1x2_nb9_sk4_nt_xcd_sps` 4.638 | `t16x16x512_w1x1_nb8_sk1_bd3_nt_sps` 4.182 | `…_nb7_…` 4.208 | `…_nb9_…` 4.239 |
| M=1152 N=4 K=5120 | `t16x32x128_w1x2_nb9_sk4_nt_sps` 4.912 | `t16x16x512_w1x1_nb8_sk1_bd3_nt_sps` 4.250 | `…_nb7_…` 4.269 | `…_nb6_…` 4.323 |
| M=1792 N=1 K=5120 | `t16x32x128_w1x2_nb9_sk4_nt_sps` 5.571 | `t16x16x512_w1x1_nb8_sk1_bd3_nt_sps` 4.379 | `…_nb7_…` 4.388 | `…_nb6_…` 4.427 |
| M=1792 N=4 K=5120 | `t16x16x512_w1x1_nb7_sk1_bd3_nt_sps` 4.443 | `…_nb8_…` 4.427 | `…_nb7_…` (named) 4.442 | tuned 4.443 |
| M=4096 N=1 K=1280 | `t16x16x256_w1x1_nb6_sk1_nt_sps` 2.897 | `t16x16x128_w1x1_nb11_sk1_nt_sps` 2.876 | tuned 2.897 | `t16x16x256_…_nb6_…` (named) 2.898 |
| M=4096 N=4 K=1280 | `t16x16x256_w1x1_nb6_sk1_nt_sps` 3.119 | `t16x16x128_w1x1_nb11_sk1_nt_sps` 3.017 | `t16x16x256_…_nb6_…` (named) 3.052 | `…_nb6_…_xcd_sps` 3.063 |
| M=5120 N=1 K=2048 | `t16x32x256_w1x2_nb7_sk1_nt_sps` 3.888 | `t16x32x128_w1x2_nb9_sk1_nt_sps` 3.813 | `…_nb10_…` 3.817 | `…_nb11_…` 3.829 |
| M=5120 N=4 K=2048 | `t16x32x128_w1x2_nb8_sk1_nt_sps` 3.895 | `t16x32x128_w1x2_nb11_sk1_nt_sps` 3.873 | `…_nb12_…` 3.876 | `…_nb10_…` 3.879 |
| M=8192 N=1 K=1280 | `t16x32x128_w1x2_nb9_sk1_nt_sps` 3.650 | `…_nb8_…` 3.644 | tuned 3.650 | `…_nb10_…` 3.651 |
| M=8192 N=4 K=1280 | `t16x32x128_w1x2_nb9_sk1_nt_sps` 3.653 | tuned 3.653 | `…_nb8_…` 3.654 | `…_nb11_…` 3.663 |
| M=4096 N=32 K=1280 | `t32x32x256_w1x2_nb6_sk1_bd3_nt_sps` 3.672 | `t32x16x128_w1x1_nb11_sk1_nt_sps` 3.581 | `…_nb9_…` 3.586 | `…_nb8_…` 3.587 |
| M=8192 N=32 K=1280 | `t32x32x256_w1x2_nb6_sk1_bd3_nt_sps` 4.353 | `t32x32x128_w1x2_nb9_sk1_nt_sps` 4.330 | `…_nb10_…` 4.345 | tuned 4.353 |

The K=5120 decode shapes prefer FlyDSL's one-wave 16×16 tile with 512-K stages and no split-K over the tuned split-K-4 configs. Configs FlyDSL rejects for a shape (bad tile/stages) are dropped by rt.py and listed in each JSON (`dropped`).

## Tried, not kept

Paired, µs, Δ vs the kernel named; one exploratory run unless stated (results files in brackets).

| Idea | Shapes | Δ |
|---|---|---:|
| Geometry sweep at compact scales + register epilogue (gen3 R rows × S slices, RC contiguous rows, grid): M=1152 R/S/RC/grid 3/4/2/512, 3/2/2/512, 2/4/2/576, 2/2/2/576, 4/2/4/288, 4/4/4/288, 5/3/4/256; M=1792 4/4/4/448, 4/2/4/448, 8/2/8/224, 2/4/2/896, 4/2/3/448, 5/2/4/384, 2/2/2/896 [g1-*] | N=1 | M=1152 +0.14 to +0.92; M=1792 +0.006 (8 rows, 224 WGs) to +1.22 |
| Same, N=4 (only geometries with R ≥ N; see Notes) [g1-*] | N=4 | M=1152 +0.29, +0.66; M=1792 +0.08 to +0.85 |
| Token-scale gather (new; gen3 `sbg=1`): only the real tokens' bytes of the 32-token activation-scale panel (4·N of every 64), dword LDS-DMA, instead of the whole 5 KB / 2 KB panel [c1-*, c2-*, two runs] | all decode | −0.015 to +0.010 (M=8192 N=1 −0.08/−0.09 inside the instance bands; N=4 −0.03/+0.06) |
| Weights `nt sc1` (`nt=sc1`) [x1-*, c1/c2-*] | all decode | −0.087 to +0.019, M=8192 within bands, elsewhere ±0.02 |
| Load-order (xpos) alternatives at the final epilogue [x1-*, c1/c2-*, xr2-*] | | M=1152 N=1 x1 +0.033, x3 −0.006..−0.012, x4 +0.043, x6 +0.177; M=1792 N=1 x3 −0.05, x4 −0.09, x6 −0.095..−0.11; M=1792 N=4 (LDS activations) x4 −0.03..−0.04, x6 +0.02..+0.10; M=4096 x0 +0.11/+0.13, x2 ±0.01, x3 +0.06/+0.08; M=5120 N=4 x1 +0.08..+0.09, x3 +0.06, x4 +0.11; M=8192 x0 +0.04/+0.12, x2 −0.06..+0.10 (bands), x3 +0.03..+0.07; with activation-registers: M=1152 N=4 x1 +0.04, x6 −0.03 (vs x4 final −0.04), M=1792 N=4 x1 +0.02, x4 +0.04, x6 +0.08 |
| Activation-registers at N=1 and at K ≤ 2048 [xr1-*] | | M=1152 N=1 +0.17, M=1792 N=1 −0.01 (load-order −0.11 better), M=4096 +0.02/+0.03, M=5120 +0.03/+0.06, M=8192 +0.07/+0.07 |
| N=32 activation-lookahead depth without the prefetch: lb=2, 4 [e1..e3-32_*, three runs] | M=4096 / M=8192 | lb=2 +0.21/+0.22, lb=4 ±0.00/−0.01 vs base; with the prefetch lb=4 +0.011/+0.014 vs lb=3 |
| N=32 prologue issue orders (lb=3, lrp=1): `P+B0+A3+B1+A4+B2`, `A3+A4+P+B0+B1+B2`, `P+B0+A3+B1+B2+A4`, pre=1 `P+B0+A1+B1+A2+B2+A3+A4`, pre=4, the other M's final order [x1-32_*, c1/c2-32_*] | M=4096 / M=8192 | +0.002/−0.018, +0.089/+0.057, +0.011/−0.008, +0.18/−0.12 (= p2c at M=8192), +0.06/+0.06, p2c at M=4096 +0.035, p2d at M=8192 −0.05 (vs −0.116 for p2c) |
| N=32 weights `nt sc1` [x1-32_*] | | ±0.00 |
| Split-accumulator (new; gen3 `acc2=1`): odd MFMA steps into a second accumulator set (first with C = 0), summed after the loop, to halve the dependent MFMA chain at the end of the weight stream [a2-*, a3-*, two runs, vs the final] | all decode except M=1152 N=1 | +0.033 to +0.045 (M=8192 N=4 −0.043/−0.011, inside the bands) |
| Activation-registers with exec-masked loads (`xmask=1`, only token lanes t < N issue) [a2-*, a3-*] / both with split-accumulator | M=1152 / M=1792 N=4 | +0.003/+0.005, +0.020/+0.001 / +0.039 to +0.068 |

## Validation

On GPU 6 (unvalidated kernels run only there): every timed run re-checks all its rows. In addition, every chain row, final and leave-one-out kernel passes the strict FP32 probe on all slots (relative L2 0.00165–0.00167; every element within 2⁻⁷|ref| + 2⁻¹⁰·rms(ref)) and is bitwise deterministic over 20 launches ([results/v*-*.json](results)). Each final has 0 mismatches in a 300-launch bitwise stress over the rotation slots ([results/vs-*](results)). The stress reference is the production `hipb_mm` output where the final is bitwise equal to it (M=1152, M=1792, M=5120 N=1, both N=32 shapes), else the kernel's own slot-0 output. Each final fails with the weight scales rolled by one byte (relative L2 1.09–1.18, [results/vn-*](results)). Within a shape, all decode chain rows produce identical bits (same summation order). The N=32 rows are bitwise equal to production. The FlyDSL rows pass the same strict and determinism checks. The activation-registers kernels were also checked with the masked B lanes filled with FP8 NaN bytes (`xmask=1 diag=bnan`), which passes (see Notes).

## Timing method and gate

asmlab graph replay through the retime48/coverage `rt.py` ([patches/rt.py](patches/rt.py)) with full rotation (`RT_XROT=1`: every slot has its own activations, activation scales, weights and weight scales; 39–78 slots, ≥ 400 MiB per variant), two traversals, five warm-ups, 30 samples × 5 replays, 4 forward/reverse passes, median of pass medians. Every hipBLASLt-side variant and FlyDSL read the same activation and weight bytes; FlyDSL uses its compact weight scales, which the `plc`/`pc` rows also read. Timer rule (round8/hazsweep, retime48): sacrificial copies of the final (`sacL`, `sacR`) flank the production row in both pass directions. The three final runs use three orders ([patches/tx.py](patches/tx.py) ORDNO 1: prod, ours, FlyDSL; 2: ours reversed, FlyDSL, prod; 3: FlyDSL reversed, prod, ours reverse-sorted; [patches/fin.sh](patches/fin.sh), [patches/final.txt](patches/final.txt)). Gate ([patches/tm.py](patches/tm.py), relaxed gate of round8/COORDINATOR): GPU 6 at 0% busy and baseline VRAM before and after, `amd-smi process` sampled every 2 s, foreign VRAM 0 and foreign GFX-time growth 0 (idle foreign KFD contexts allowed), FlyDSL tuned within 2% of the previous accepted paired median of the shape. All 36 final runs passed on their first attempt. Power medians per run 486–672 W, maximum sample 701 W (1000 W cap not reached); shader clock medians 2160–2195 MHz.

## Notes

- gen3 stale-weight-lane bug (latent, no shipped final affected): the weight loads run under an exec mask of the valid A lanes (i < R·S, row < M). When R < N (rows per workgroup < tokens) the MFMA output columns j = S·t + q of real tokens coincide with unloaded A lanes, and their stale AGPRs corrupt those columns. Example: M=1792 N=4 R=2 S=2 on 896 workgroups gives tokens 2 and 3 wrong in every row. Loading all 16 A lanes (`amask=0`) fixes it except for rows past M in the last workgroup. Every final uses R ≥ 4, and N=1 is always safe. gen3 now refuses such geometries (`assert NT <= min(R, RC)` with a message naming the bug). The masked B lanes of activation-registers do not have this effect: filled with FP8 NaN bytes they leave the output bitwise unchanged (`diag=bnan`, M=1152 and M=1792 N=4), because only token columns ≥ N read them.
- FlyDSL's decode ISA (`t16x16x512_w1x1_nb8_sk1_bd3_nt_sps` at M=1792 N=4 K=5120, dumped with `FLYDSL_DUMP_IR` on shared GPU 7 from a validated config: [results/flyasm/t16x16x512_w1x1_nb8_bd3_m1792n4.s](results/flyasm/t16x16x512_w1x1_nb8_bd3_m1792n4.s)): weights straight to registers with `nt` (8 × `buffer_load_dwordx4` per 512-K stage, lines 48–85), activations by LDS-DMA (8 × 1 KB per stage for the 16-token tile, lines 109–150), both scale tensors by dword LDS-DMA (lines 155, 159).
- From 22:43Z: another user's job (`run_arm.sh … HIP_VISIBLE_DEVICES=6`) used GPU 6 in bursts (5–10 GB VRAM). The gate discarded the overlapping diagnostic runs; the final runs and validation had finished before. The discarded diagnostics were re-run later with the gate.
- The split-accumulator and `xmask` follow-ups (validated; split-accumulator outputs are bitwise equal to production at M=4096 / M=8192 N=1) were timed after the first commit and are rejected (Tried, not kept). They ran while GPU 6 was idle again. M=1152 N=1 has no split-accumulator Δ: both of its runs overlapped the other user's job and were discarded.

## Commit

[`1295c7ccf32`](https://github.com/rkayaith/rocm-libraries/commit/1295c7ccf32) "mxfp8-proto: shortk2" on `rkayaith/mxfp8-proto` (`projects/hipblaslt/prototypes/mxfp8-proto/shortk2/`: generators, harness, results, kernel hashes; no `.s` except the FlyDSL ISA dump), follow-up [`66052fcad18`](https://github.com/rkayaith/rocm-libraries/commit/66052fcad18) "mxfp8-proto: shortk2: follow-ups" (split-accumulator / xmask results, diagnostics at every final, thread traces).

## Files

- Generators: [patches/gen3.py](patches/gen3.py) (skinny generator; this task: `csa` panel slots, `repi` generalization, `rpre`, `xreg`, `xmask`, `sbg`, `acc2`, `amask`, the R ≥ N assert, `diag=bnan`), [patches/fast4k.py](patches/fast4k.py) (s4096b emitter; this task: `lb`, `lrp`), hazard tools [patches/hazfix.py](patches/hazfix.py), [patches/hazscan.py](patches/hazscan.py).
- Builds: [patches/build_final.sh](patches/build_final.sh) (all chain, final and leave-one-out kernels), exploration builds `bd1.sh`, `bsw.sh`, `bxp.sh`, `bf1.sh`, `bsb.sh`, `bxr.sh`, `bxr2.sh`, `bloo.sh`, `bacc.sh`, `bn1.sh`–`bn5.sh`, diagnostics `bdg.sh`, `bdg2.sh`, `bdbg.sh` (R < N isolation).
- Harness: [patches/rt.py](patches/rt.py), [patches/tm.py](patches/tm.py) (gated paired timing), [patches/tx.py](patches/tx.py) (variants by name, FlyDSL rows), [patches/fin.sh](patches/fin.sh) + [patches/final.txt](patches/final.txt), [patches/vb.sh](patches/vb.sh) / [patches/vn.sh](patches/vn.sh) (validation), batches `batch1.sh`–`batch8.sh`, [patches/waitidle.sh](patches/waitidle.sh), summaries [patches/summ2.py](patches/summ2.py), [patches/finsum.py](patches/finsum.py), [patches/fintab.py](patches/fintab.py), [patches/chaintab.py](patches/chaintab.py), [patches/diagtab.py](patches/diagtab.py), FlyDSL [patches/flysweep.py](patches/flysweep.py), [patches/flywide.py](patches/flywide.py), [patches/flyref.py](patches/flyref.py), [patches/fly_dump.py](patches/fly_dump.py).
- Results: `results/fin{1,2,3}-*` (final runs), `e*`, `g1`, `x1`, `c1`/`c2`, `r1`, `w1`, `xr1`/`xr2`, `r{1,2,3}` (exploration), `a2`/`a3` (split-accumulator, xmask), `d1-*`, `dfin-*` (diagnostics), `results/att/*/{summary,timeline,seg}.txt` (thread traces), `v*`, `vs-*`, `vn-*` (validation), `results/idle/*` (gate records), [results/finsum.md](results/finsum.md), [results/chaintab.md](results/chaintab.md).
