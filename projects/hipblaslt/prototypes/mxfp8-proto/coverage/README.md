# coverage: existing round-8 generators applied to all 48 DeepSeek epic shapes (GEMM-only, MI350X)

PyTorch `Y[T,H2] = X[T,H1] @ W[H2,H1].T`, MXFP8 E4M3 with UE8M0 scales (1x32 activation, 32x32 weight blocks), BF16 output. hipBLASLt problem dimensions: **M = H2** (weight rows, A), **N = T** (tokens, B), **K = H1**. The 48 shapes are T in {1, 4, 32, 128, 512, 2048, 8192, 16384} x (H1, H2) in {(5120, 1152), (5120, 1792), (1280, 4096), (2048, 5120), (1280, 8192), (6144, 25600)} (round7/epicbench).

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950, 256 CUs, 1000 W cap). Timing on physical GPU 4 (PCI `0000:88:00.0`), development and checks on shared GPU 7 (`0000:f9:00.0`). Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-coverage` (round7/env image `df83b293…`): hipBLASLt develop `e20e1a01` TheRock CI artifacts (`libhipblaslt.so.1.5` `5a87cb01…`), AITER `78f41670`, vLLM `ef674770`, FlyDSL 0.4.0, PyTorch `2.13.0+git733fca1`, asmlab `62827327` with the round-7 shape fixture.

Prototype commit: [`5dc9629fa93`](https://github.com/rkayaith/rocm-libraries/commit/5dc9629fa93) "mxfp8-proto: coverage" on `rkayaith/mxfp8-proto` (`projects/hipblaslt/prototypes/mxfp8-proto/coverage/`: harness, generator copies, build scripts, specs, results; no `.s`).

## Answer

- Existing round-8 generators and case-study finals, with parameter-only changes, give a validated kernel for **all 48 shapes**. In three gated paired runs per shape, ours is faster than FlyDSL's best measured config on **38 shapes** (by more than 0.05 µs), within ±0.05 µs on **3** (M=8192 N=4 K=1280 +0.01, M=5120 N=4 K=2048 −0.02, M=5120 N=32 K=2048 −0.04) and slower on **7**. Ours is faster than hipbmm default on 46 shapes. Geometric means over the 48 shapes: hipbmm default 28.64 µs, FlyDSL tuned 21.54 µs, FlyDSL best 21.37 µs, ours 19.66 µs.
- Largest wins are the large-N, power-capped shapes, all from big8k's persistent MT256x256 generator (`emit8.py`, plain weight loads): M=25600 N=16384 K=6144 −239.0 µs, M=25600 N=8192 K=6144 −92.1 µs (non-persistent grid 3200), M=5120 N=16384 K=2048 −30.9 µs, M=25600 N=2048 K=6144 −23.3 µs, M=8192 N=16384 K=1280 −21.3 µs. At small N the case-study kernels carry over: decode (skinny `gen3.py`) −0.12 to −2.03 µs except M=25600, N=32 −0.04 to −0.96, N=128 −0.43 to −2.44 except M=1792, N=512 −0.58 to −8.24 except M=4096.
- The seven losses: M=1152 N=8192 / N=16384 K=5120 (+18.4 / +26.4; no M % 256 tile generator; hipbmm default is the fastest kernel there), M=1792 N=128 K=5120 (+4.8; nothing but gen64's 64x64 tile at 56 workgroups applies), M=25600 N=4 / N=1 K=6144 (+4.7 / +1.1; the skinny design needs 5120–6400 one-wave workgroups at this M), M=4096 N=2048 K=1280 (+0.58) and M=4096 N=512 K=1280 (+0.48) (tile counts below or just at the CU count). Details below.
- New for coverage: the generators were given M/N/K parameters (gen64, l128 `gen.py` with token tiles, emit8, fast128, the s4096b emitter), and two latent generator bugs surfaced and were fixed: gen64's scale-panel copy only worked at K=5120, and gen128 needed a 1 KB panel pitch for K % 1024 != 0. Every kernel was hazard-padded (`hazfix.py`) before validation and timing; the shipped hipBLASLt code object also has the unpadded M0 → LDS-DMA pattern (25,785 sites in one captured code object).
- Activation rotation (X per slot) costs the earlier finals some of their lead against FlyDSL compared with their case studies' shared-X binding, e.g. M=1152 N=512 K=5120 −0.58 here (n512c/align512: −1.87 with a shared X), M=1792 N=512 K=5120 −2.78 (m1792n512: −3.65).

## Method

- **Binding (every row of a shape is one paired run).** asmlab graph replay through [rt.py](patches/rt.py) (round8/big16k runner, shape from `ASMLAB_T/H1/H2`). Every slot has its own activation, activation-scale, weight and weight-scale copy (`RT_XROT`, the big16k lesson), and the slot count is chosen per shape so that every variant rotates at least 400 MiB (4 to 96 slots; e.g. 69 slots = 402 MiB at M=1152 N=1 K=5120, 4 slots = 1015 MiB at M=25600 N=16384 K=6144), always more than the 256 MB MALL. `slot_check` in every JSON records the distinct X / W / SW pointers per variant. The hipBLASLt-side kernels and FlyDSL read the same activation bytes and the same preshuffled weight slots (byte equality asserted); FlyDSL reads its own compact 32x32 weight-scale tensors, which are also the scales of the hipBLASLt-side kernels that read the compact layout (`pc`). hipbmm default replays a fresh production `hipb_mm` capture of the shape with the original row-major weights.
- **Timer.** 30 samples x 5 replays, 4 forward/reverse passes, median of pass medians. Three repeated paired runs per shape (T=1/4: `t1..t3`, T >= 32: `u1..u3`), all gated (GPU 4 at 0 % and baseline VRAM before and after, amd-smi sampling every 2 s: no foreign VRAM or GFX activity; foreign idle KFD contexts allowed per the coordinator's relaxed gate). µs = median over the three runs; Δ = median (range) of the three per-run paired differences. Power: small shapes 500–990 W, every shape from M=25600 N=32 and from N=2048 (most shapes) at the 1000 W cap (clock 1.4–1.8 GHz); per-run telemetry is in each JSON.
- **FlyDSL.** Tuned = the production AITER call (`rocm_block32_gemm._aiter_gemm`, gfx950 CSV row). Best = fastest validated FlyDSL row of each run among the tuned call and a small sweep from [flysweep.py](patches/flysweep.py): the tuned config's neighbours (bmm family: `nb` −1/+1/+2, `xcd` / `nt` / `sps` toggled, `sk` ±1, `bd` ±1; 8w family: the other wave splits and `x0/x4/x8`; mxpsh: `w0/w2` x `x0/x4/x8`), plus the best configs found by the case studies (specs/*.fly). Configs FlyDSL rejects (bad tile, LDS overflow, `b_ahead`) are dropped.
- **Ours.** For each shape the applicable existing generators/finals were built with at most parameter changes and the fastest validated one per shape is reported (all candidates are in [summary.json](results/summary.json), `ours_all`). Kinds: hand-written assembly (whole kernel emitted by a generator) or hand-patched assembly (fast path inserted into a generated TensileLite kernel); none is a shipped hipBLASLt kernel.
- **Validation** (table below): strict probe (relative L2 < 5e-3 and the per-element bound) on every slot, 20-run determinism, bitwise comparison with the production output, 300 launches cycling over the slots compared bitwise with the production output (or with the kernel's own first output where the K split order differs), negative control (weight scales rolled by one byte: must fail) and the same strict/determinism check inside each timing run.
- **gfx950 hazards** (coordinator, found by big8k): [hazfix.py](patches/hazfix.py) inserts the wait states llc would insert for M0 write → LDS-DMA load (1), VALU SGPR write → VMEM read (5) and VALU VGPR write → `v_readlane`/`v_readfirstlane` (1) into every kernel used here (counts per kernel in the build logs; the gen64, gen3, gen128 and emit8 kernels already had the M0 `s_nop 0`, the hand-patched kernels on generated TensileLite bases had 4–220 unpadded pairs, mostly in the generated code). The shipped library itself carries the M0 pattern: the production code object captured at M=1152 N=32 K=5120 has 25,785 `s_add_u32 m0, …` immediately followed by `buffer_load_dwordx4 … lds` (TensileLite DirectToLds emits them back to back).

## Results

| M | N | K | hipbmm default | FlyDSL tuned | FlyDSL best (config) | Ours | Ours − FlyDSL best (range) | Ours − hipbmm | Generator (kind) |
|---:|---:|---:|---:|---:|---|---:|---:|---:|---|
| 1152 | 1 | 5120 | 5.12 | 4.66 | 4.63 (`t16x32x128_w1x2_nb11_sk4_nt_xcd_sps`) | **3.05** | -1.58 (-1.59 to -1.58) | -2.07 | skinny `gen3.py` (R, S, grid per M, K) (hand-written) |
| 1792 | 1 | 5120 | 5.23 | 5.60 | 5.54 (`t16x32x128_w1x2_nb11_sk4_nt_sps`) | **3.51** | -2.03 (-2.06 to -2.02) | -1.72 | skinny `gen3.py` (R, S, grid per M, K) (hand-written) |
| 4096 | 1 | 1280 | 4.00 | 2.90 | 2.90 (`tuned`) | **2.78** | -0.12 (-0.12 to -0.11) | -1.22 | skinny `gen3.py` (R, S, grid per M, K) (hand-written) |
| 5120 | 1 | 2048 | 4.87 | 3.92 | 3.92 (`tuned`) | **3.73** | -0.19 (-0.19 to -0.18) | -1.14 | skinny `gen3.py` (8 rows x 2 slices) (hand-written) |
| 8192 | 1 | 1280 | 4.63 | 3.70 | 3.69 (`t16x32x128_w1x2_nb11_sk1_nt_sps`) | **3.59** | -0.11 (-0.11 to -0.10) | -1.04 | skinny `gen3.py` (8 rows x 2 slices) (hand-written) |
| 25600 | 1 | 6144 | 31.64 | 26.34 | 26.24 (`t16x128x512_w1x4_nb7_sk1_bd4_nt_xcd_sps`) | **27.31** | +1.15 (+0.51 to +1.25) | -4.33 | skinny `gen3.py` (4 rows x 4 slices, 6400 WGs) (hand-written) |
| 1152 | 4 | 5120 | 5.38 | 4.91 | 4.89 (`t16x32x128_w1x2_nb10_sk4_nt_sps`) | **3.43** | -1.46 (-1.46 to -1.45) | -1.95 | skinny `gen3.py` (R, S, grid per M, K) (hand-written) |
| 1792 | 4 | 5120 | 5.48 | 4.44 | 4.43 (`t16x16x512_w1x1_nb8_sk1_bd3_nt_sps`) | **3.93** | -0.49 (-0.49 to -0.49) | -1.54 | skinny `gen3.py` (R, S, grid per M, K) (hand-written) |
| 4096 | 4 | 1280 | 4.04 | 3.11 | 3.06 (`t16x16x256_w1x1_nb6_sk1_nt_xcd_sps`) | **2.85** | -0.21 (-0.21 to -0.20) | -1.19 | skinny `gen3.py` (R, S, grid per M, K) (hand-written) |
| 5120 | 4 | 2048 | 5.01 | 3.93 | 3.91 (`t16x32x128_w1x2_nb9_sk1_nt_sps`) | **3.88** | -0.02 (-0.03 to -0.02) | -1.13 | skinny `gen3.py` (8 rows x 2 slices) (hand-written) |
| 8192 | 4 | 1280 | 4.77 | 3.72 | 3.70 (`t16x32x128_w1x2_nb8_sk1_nt_sps`) | **3.71** | +0.01 (-0.05 to +0.01) | -1.06 | skinny `gen3.py` (8 rows x 2 slices) (hand-written) |
| 25600 | 4 | 6144 | 32.19 | 26.44 | 26.42 (`tuned`) | **31.09** | +4.69 (+4.54 to +4.71) | -1.00 | skinny `gen3.py` (4 rows x 4 slices, 6400 WGs) (hand-written) |
| 1152 | 32 | 5120 | 16.64 | 5.64 | 5.51 (`t32x32x256_w2x2_nb4_sk5_nt_xcd`) | **4.65** | -0.87 (-0.87 to -0.86) | -12.01 | m32b final (`spec.py`, 5-way split) (hand-patched) |
| 1792 | 32 | 5120 | 16.64 | 6.15 | 6.07 (`t32x32x256_w2x2_nb4_sk4_nt_xcd_sps`) | **5.12** | -0.96 (-0.96 to -0.94) | -11.52 | m32b final (`spec.py`) (hand-patched) |
| 4096 | 32 | 1280 | 9.15 | 3.66 | 3.61 (`t32x16x256_w1x1_nb6_sk1_bd3_nt_sps`) | **3.33** | -0.28 (-0.28 to -0.28) | -5.81 | s4096b emitter (`fast4k.py`, 1-wave) (hand-patched) |
| 5120 | 32 | 2048 | 12.03 | 4.67 | 4.63 (`t32x32x512_w1x2_nb4_sk1_bd2_nt_sps`) | **4.60** | -0.04 (-0.04 to -0.03) | -7.43 | s5120 `fast.py` final (hand-patched) |
| 8192 | 32 | 1280 | 9.23 | 4.34 | 4.34 (`tuned`) | **4.28** | -0.06 (-0.07 to -0.06) | -4.96 | s4096b emitter (`fast4k.py`, M parameter, 2-wave) (hand-patched) |
| 25600 | 32 | 6144 | 40.03 | 27.60 | 27.60 (`tuned`) | **26.95** | -0.61 (-0.67 to -0.61) | -13.08 | s25600b final (hand-patched) |
| 1152 | 128 | 5120 | 18.70 | 8.08 | 7.83 (`t64x64x256_w2x2_nb4_sk4_nt`) | **5.67** | -2.16 (-2.17 to -2.14) | -13.04 | m128c final (`spec128.py`) (hand-patched) |
| 1792 | 128 | 5120 | 19.03 | 8.98 | 8.55 (`t64x64x256_w2x2_nb4_sk4_nt`) | **13.39** | +4.84 (+4.81 to +4.87) | -5.64 | m1792n512 `gen64.py` (M, N, K; per-XCD 2-D block) (hand-written) |
| 4096 | 128 | 1280 | 10.15 | 5.12 | 5.10 (`t64x32x128_w2x2_nb6_sk1`) | **4.28** | -0.82 (-0.82 to -0.81) | -5.87 | m4096n128 `fast128.py` (M, K parameters) (hand-patched) |
| 5120 | 128 | 2048 | 12.93 | 7.36 | 7.35 (`tuned`) | **6.92** | -0.43 (-0.44 to -0.42) | -6.01 | m1792n512 `gen64.py` (M, N, K; per-XCD 2-D block) (hand-written) |
| 8192 | 128 | 1280 | 10.38 | 6.70 | 6.66 (`t64x64x128_w4x1_nb6_sk1`) | **5.71** | -0.95 (-0.95 to -0.93) | -4.66 | m1792n512 `gen64.py` (M, N, K; per-XCD 2-D block) (hand-written) |
| 25600 | 128 | 6144 | 47.68 | 42.67 | 42.67 (`tuned`) | **40.32** | -2.44 (-2.69 to -2.19) | -7.35 | l128 `gen.py` final (hand-written) |
| 1152 | 512 | 5120 | 25.82 | 12.48 | 12.42 (`t48x64x256_w1x4_nb9_sk1_bd2_xcd`) | **11.83** | -0.58 (-0.62 to -0.57) | -14.00 | n512c/align512 final (hand-patched) |
| 1792 | 512 | 5120 | 26.08 | 15.99 | 15.88 (`t64x64x256_w1x4_nb5_sk1_bd2`) | **13.10** | -2.78 (-2.81 to -2.75) | -12.99 | m1792n512 `gen64.py` (M, N, K; per-XCD 2-D block) (hand-written) |
| 4096 | 512 | 1280 | 12.28 | 8.38 | 8.38 (`tuned`) | **8.87** | +0.48 (+0.47 to +0.62) | -3.42 | g128xb (hand-written) |
| 5120 | 512 | 2048 | 17.27 | 13.40 | 13.40 (`t128x128x128_w2x4_nb4_sk1`) | **11.26** | -2.13 (-2.17 to -2.10) | -6.01 | g128xb (hand-written) |
| 8192 | 512 | 1280 | 15.60 | 12.82 | 12.49 (`t128x128x128_w4x2_nb4_sk1`) | **10.21** | -2.30 (-2.45 to -2.24) | -5.39 | g128xb (hand-written) |
| 25600 | 512 | 6144 | 99.37 | 94.25 | 94.00 (`8w 2x4`) | **85.93** | -8.24 (-8.59 to -8.05) | -13.61 | l512 `emit_l.py` final (hand-written) |
| 1152 | 2048 | 5120 | 33.10 | 24.90 | 24.90 (`tuned`) | **22.38** | -2.51 (-2.72 to -2.04) | -10.70 | n2048b final (hand-patched) |
| 1792 | 2048 | 5120 | 38.03 | 32.79 | 32.79 (`tuned`) | **31.80** | -0.99 (-1.09 to -0.91) | -6.26 | g128xb (hand-written) |
| 4096 | 2048 | 1280 | 21.58 | 19.55 | 19.21 (`t128x256x128_w1x4_nb3_sk1_bd2`) | **19.80** | +0.58 (+0.55 to +0.68) | -1.78 | big8k `emit8.py` persistent (M, N, K; nt weights) (hand-written) |
| 5120 | 2048 | 2048 | 32.04 | 33.97 | 33.54 (`t96x256x128_w1x4_nb3_sk1_bd1_xcd`) | **27.89** | -5.64 (-5.73 to -5.49) | -4.13 | big8k `emit8.py` persistent (M, N, K; nt weights) (hand-written) |
| 8192 | 2048 | 1280 | 33.24 | 30.98 | 30.89 (`8w 4x4`) | **26.52** | -4.39 (-4.54 to -4.37) | -6.72 | big8k `emit8.py` persistent (M, N, K; nt weights) (hand-written) |
| 25600 | 2048 | 6144 | 380.03 | 366.42 | 353.42 (`8w 3x4`) | **330.09** | -23.33 (-24.11 to -23.00) | -50.52 | big8k `emit8.py` persistent (M, N, K; plain weights) (hand-written) |
| 1152 | 8192 | 5120 | 64.53 | 67.42 | 67.23 (`8w 2x4`) | **85.59** | +18.35 (+17.58 to +18.64) | +21.08 | g128xb (hand-written) |
| 1792 | 8192 | 5120 | 83.63 | 81.67 | 81.57 (`8w 1x4`) | **74.79** | -6.76 (-6.78 to -6.58) | -8.81 | big8k `emit8.py` persistent (M, N, K; plain weights) (hand-written) |
| 4096 | 8192 | 1280 | 62.50 | 61.33 | 61.26 (`mxpsh w2_x0_sk1`) | **50.23** | -11.03 (-11.12 to -10.96) | -12.25 | big8k `emit8.py` persistent (M, N, K; plain weights) (hand-written) |
| 5120 | 8192 | 2048 | 108.69 | 107.85 | 105.96 (`mxpsh w2_x4_sk1`) | **101.79** | -4.56 (-6.30 to -4.10) | -7.28 | big8k `emit8.py` persistent (M, N, K; plain weights) (hand-written) |
| 8192 | 8192 | 1280 | 122.62 | 118.75 | 116.62 (`mxpsh w0_x8_sk1`) | **98.82** | -17.79 (-17.83 to -17.58) | -23.55 | big8k `emit8.py` persistent (M, N, K; plain weights) (hand-written) |
| 25600 | 8192 | 6144 | 1301.11 | 1267.87 | 1267.87 (`tuned`) | **1175.88** | -92.09 (-92.20 to -91.98) | -127.78 | e8g3200 (hand-written) |
| 1152 | 16384 | 5120 | 126.68 | 124.38 | 122.97 (`t128x192x128_w1x4_nb2_sk1_bd1_xcd`) | **149.55** | +26.44 (+26.25 to +26.58) | +22.74 | g128xb (hand-written) |
| 1792 | 16384 | 5120 | 163.65 | 159.51 | 159.25 (`8w 2x4`) | **146.54** | -12.53 (-13.28 to -12.24) | -17.04 | big8k `emit8.py` persistent (M, N, K; plain weights) (hand-written) |
| 4096 | 16384 | 1280 | 122.55 | 118.56 | 118.18 (`mxpsh w2_x8_sk1`) | **103.89** | -14.15 (-14.29 to -13.80) | -18.61 | big8k `emit8.py` persistent (M, N, K; plain weights) (hand-written) |
| 5120 | 16384 | 2048 | 207.98 | 198.79 | 198.53 (`8w 3x4`) | **167.52** | -30.90 (-31.37 to -30.72) | -40.69 | big16k `emitp.py` p2 (persistent) (hand-written) |
| 8192 | 16384 | 1280 | 244.18 | 227.28 | 225.80 (`mxpsh w0_x8_sk1`) | **204.29** | -21.30 (-21.59 to -21.28) | -39.83 | big8k `emit8.py` persistent (M, N, K; plain weights) (hand-written) |
| 25600 | 16384 | 6144 | 2560.46 | 2449.69 | 2449.44 (`tuned`) | **2210.43** | -239.01 (-239.74 to -237.58) | -350.03 | big8k `emit8.py` persistent (M, N, K; plain weights) (hand-written) |

Δ columns: negative = ours faster. FlyDSL best config: the config that was fastest in most of the three runs (bmm names without the `flydsl_bmm_mxfp8_mfma_` prefix; `8w AxB` = `flydsl_mxfp8_8w_256x256x128_F8_F8_B16_AxB`; `mxpsh` = `flydsl_mxpsh_128x256x128_F8_F8_B16_…`; `tuned` = the production call).

Per N (shapes where ours − FlyDSL best < −0.05 µs / within ±0.05 / > +0.05): N=1 5/0/1, N=4 3/2/1, N=32 5/1/0, N=128 5/0/1, N=512 5/0/1, N=2048 5/0/1, N=8192 5/0/1, N=16384 5/0/1.

## Where the existing generators do not apply or lose, and why

| M | N | K | Ours − FlyDSL best | Why |
|---:|---:|---:|---:|---|
| 1152 | 8192 | 5120 | +18.35 | No generator for a large tile with M=1152: emit8 (MT256x256) needs M % 256 == 0 (1152 = 4.5 x 256); the l128 128x128 tile (576 workgroups) and gen64's 64x64 tile are too small at this N (activation re-reads). FlyDSL uses its 8w 256x256 tile (padded M), hipbmm default MT128x320 is the fastest kernel (64.53). Needs an M-tail in emit8 (masked last weight tile). |
| 1152 | 16384 | 5120 | +26.44 | Same as above (hipbmm default 126.68 is fastest). |
| 1792 | 128 | 5120 | +4.84 | Only gen64 applies: 28 x 2 = 56 workgroups of 64x64 on 256 CUs, whole K per workgroup. The N=128 split-K designs that win at M=1152 (m128c `spec128.py`: 36-tile map, guards, split counts and data-flag region hard-coded for M=1152) and fast128 (whole K in LDS and registers, K <= 2048) do not generalize by parameters. FlyDSL uses a 4-way split (`t64x64x256_w2x2_nb4_sk4`). |
| 25600 | 4 | 6144 | +4.69 | skinny `gen3.py` issues the whole K of a row slice at wave start into AGPRs and runs one wave per workgroup over the whole K: at M=25600 that is 6400 (4 rows x 4 slices; K=6144 needs >= 3 slices to fit the registers) one-wave workgroups, 25 per CU in sequence, each with its full weight burst. FlyDSL streams 128 rows per workgroup with a 7-stage ring (`t16x128x512_w1x4_nb5`). Needs a row loop with a ring in gen3 (new design). |
| 25600 | 1 | 6144 | +1.15 | Same as N=4 (less B traffic, so the loss is smaller). |
| 4096 | 2048 | 1280 | +0.58 | emit8: 128 MT256x256 tiles on 256 CUs (half the CUs idle, 10 K tiles per tile); g128xb (512 workgroups of 128x128) is +0.66. FlyDSL `t128x256x128_w1x4_nb3_bd2_sps` (256 workgroups). A 128x256 tile in emit8 would fill the GPU. |
| 4096 | 512 | 1280 | +0.48 | g128xb: 128 workgroups of 128x128 (half the CUs), K=1280; gen64xb at 512 workgroups is +1.04. FlyDSL `t128x64x128_w1x4_nb5_bd3` (256 workgroups of 64 rows x 128 tokens). gen128 with 64-row tiles (RW=16) would match FlyDSL's decomposition; not in the generator. |

Near-ties (within ±0.05 µs): M=8192 N=4 K=1280 (skinny, +0.01), M=5120 N=4 K=2048 (skinny, −0.02), M=5120 N=32 K=2048 (s5120 final, −0.04; the s5120 case study measured −0.06 with a shared X).

Other limits seen: emit8 has no folded loop (instruction-cache-fit, l512's `FOLD`): at K=6144 its tile body is ~8.5k instructions (~68 KB), yet it still wins at M=25600 N >= 2048; l512's folded `emit_l.py` final is 1.53 µs faster than emit8 at M=25600 N=512 (paired, 1.49 to 1.66; 85.93 vs 87.60). At M=25600 N=8192 the 3200 tiles do not divide a persistent grid <= 256 (grid 200 left 56 CUs idle: +19.86 vs FlyDSL best, +17.2 to +21.7); the non-persistent grid 3200 is −92.1.

## Generators and the parameter changes made

| Generator (case study) | Kind | Shapes used | Change for coverage |
|---|---|---|---|
| `gen3.py` (round8/skinny) | hand-written | N=1, N=4, all M | none (rows per workgroup R, contiguous rows RC, K slices S, grid M/RC chosen per M, K: S >= 3 at K=6144 for the register budget) |
| `spec.py` finals `s5ds`, `prsL` (round8/m32b) | hand-patched | M=1152 / 1792 N=32 K=5120 | none (launched through `launch_bridge` with the StreamK fields of the m32b manifests) |
| s4096b emitter (round8/s4096b `fast.py` → [fast4k.py](patches/fast4k.py)) | hand-patched | M=4096 / 8192 N=32 K=1280 | M made a parameter (output row pitch, guards); `strict=1`; M=4096 output is the s4096b final |
| `fast.py` (round8/s5120) | hand-patched | M=5120 N=32 K=2048 | none (it requires K % 1024 == 0, so not K=1280) |
| s25600b final `r8y` | hand-patched | M=25600 N=32 K=6144 | none (production launch kept as is) |
| `fast128.py` (round8/m4096n128 → [fast128.py](patches/fast128.py)) | hand-patched | M=4096 / 8192 N=128 K=1280 | M, K parameters, grid M/32 x 2, XCD map NWG/8 tiles per XCD |
| `spec128.py` final `pq` (round8/m128c) | hand-patched | M=1152 N=128 K=5120 | none |
| `gen64.py` (round8/m1792n512 → [gen64.py](patches/gen64.py)) | hand-written | N=128/512/2048 (and 1152 at large N) | M, N, K parameters; FlyDSL grid order for any power-of-two token-tile count; the x74 per-XCD 2-D block generalized (`TMAP=xb`, block chosen by [xb.py](patches/xb.py)); **scale-panel copy generalized**: it copied 10 x 1 KB chunks (K=5120 only), which at K=1280/2048 overwrote/missed panel bytes (wrong and nondeterministic output); now ceil(2K / 1 KB) chunks, 1 KB-aligned panels |
| l128 `gen.py` (round8/l128 → [gen128.py](patches/gen128.py)) | hand-written | M=25600 N=128 K=6144; N=512/2048/8192/16384 with M=1152..8192 | M, N, K parameters; N > 128 as N/128 token tiles (activation, token-scale and output bases offset; `TMAP=xb` block as gen64); scale-panel pitch rounded up to 1 KB for K % 1024 != 0 |
| n512c/align512 final `c6-asr` | hand-written loop on a generated kernel | M=1152 N=512 K=5120 | none |
| l512 `emit_l.py` final `c6` | hand-written | M=25600 N=512 K=6144 | none |
| n2048b final `e3ws` | hand-written loop on a generated kernel | M=1152 N=2048 K=5120 | none |
| `emit8.py` (round8/big8k, snapshot 2026-12-03 → [emit8.py](patches/emit8.py)) | hand-written | M % 256 == 0 with N >= 2048 (and M=25600 N=512) | M, N, K parameters; GRID per shape (persistent when the tile count is a multiple of a grid <= 256, otherwise non-persistent grids tried); nt and plain weight loads |
| big16k `emitp.py` `p2` | hand-written | M=5120 N=16384 K=2048 | none |

Every modified generator reproduces its original output byte for byte at the original shape and options (checked: gen64 → m1792n512 `c10-asr`, gen128 → l128 `c6-sp`, fast4k → s4096b `c8_fin` apart from `strict=1` and the option comment, fast128 → m4096n128 `c12_fin` apart from the option comment and the hazard pad). Build scripts: [build_skinny.sh](patches/build_skinny.sh), [build_n32.sh](patches/build_n32.sh), [build_big.sh](patches/build_big.sh) (kernels are not committed; `kernels/*/SHA256SUMS` on the host).

## Validation

| M | N | K | kernel | strict (rel. L2) | 20x det | bitwise = hipbmm | stress mismatches / launches | negative control | timing-run checks |
|---:|---:|---:|---|---|---|---|---|---|---|
| 1152 | 1 | 5120 | `sk` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.85) | 3/3 |
| 1792 | 1 | 5120 | `sk` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.82) | 3/3 |
| 4096 | 1 | 1280 | `sk` | PASS (1.65e-03) | yes | no | 0 / 300 (own slot-0 output) | fails (rel. L2 0.86) | 3/3 |
| 5120 | 1 | 2048 | `sk8` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.82) | 3/3 |
| 8192 | 1 | 1280 | `sk8` | PASS (1.66e-03) | yes | no | 0 / 300 (own slot-0 output) | fails (rel. L2 0.84) | 3/3 |
| 25600 | 1 | 6144 | `sk4` | PASS (1.65e-03) | yes | no | 0 / 300 (own slot-0 output) | fails (rel. L2 0.84) | 3/3 |
| 1152 | 4 | 5120 | `sk` | PASS (1.67e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.86) | 3/3 |
| 1792 | 4 | 5120 | `sk` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.81) | 3/3 |
| 4096 | 4 | 1280 | `sk` | PASS (1.67e-03) | yes | no | 0 / 300 (own slot-0 output) | fails (rel. L2 0.84) | 3/3 |
| 5120 | 4 | 2048 | `sk8` | PASS (1.65e-03) | yes | no | 0 / 300 (own slot-0 output) | fails (rel. L2 0.83) | 3/3 |
| 8192 | 4 | 1280 | `sk8` | PASS (1.65e-03) | yes | no | 0 / 300 (own slot-0 output) | fails (rel. L2 0.83) | 3/3 |
| 25600 | 4 | 6144 | `sk4` | PASS (1.65e-03) | yes | no | 0 / 300 (own slot-0 output) | fails (rel. L2 0.83) | 3/3 |
| 1152 | 32 | 5120 | `s5ds` | PASS (1.65e-03) | yes | no | 0 / 300 (own slot-0 output) | fails (rel. L2 1.06) | 3/3 |
| 1792 | 32 | 5120 | `prsL` | PASS (1.66e-03) | yes | no | 0 / 300 (own slot-0 output) | fails (rel. L2 0.82) | 3/3 |
| 4096 | 32 | 1280 | `q1` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 1.18) | 3/3 |
| 5120 | 32 | 2048 | `w2` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 1.17) | 3/3 |
| 8192 | 32 | 1280 | `q2` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 1.16) | 3/3 |
| 25600 | 32 | 6144 | `r8y` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 1.17) | 3/3 |
| 1152 | 128 | 5120 | `m128c` | PASS (1.66e-03) | yes | no | 0 / 300 (own slot-0 output) | fails (rel. L2 1.05) | 3/3 |
| 1792 | 128 | 5120 | `g64xb` | PASS (1.66e-03) | yes | no | 0 / 300 (own slot-0 output) | fails (rel. L2 0.83) | 3/3 |
| 4096 | 128 | 1280 | `x128` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 1.17) | 3/3 |
| 5120 | 128 | 2048 | `g64xb` | PASS (1.65e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 8192 | 128 | 1280 | `g64xb` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 25600 | 128 | 6144 | `l128` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 1152 | 512 | 5120 | `n512c` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 1.19) | 3/3 |
| 1792 | 512 | 5120 | `g64xb` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 4096 | 512 | 1280 | `g128xb` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.84) | 3/3 |
| 5120 | 512 | 2048 | `g128xb` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 8192 | 512 | 1280 | `g128xb` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 25600 | 512 | 6144 | `l512` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 1152 | 2048 | 5120 | `n2048b` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 1.22) | 3/3 |
| 1792 | 2048 | 5120 | `g128xb` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 4096 | 2048 | 1280 | `e8nt` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 5120 | 2048 | 2048 | `e8nt` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 8192 | 2048 | 1280 | `e8nt` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 25600 | 2048 | 6144 | `e8pl` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 1152 | 8192 | 5120 | `g128xb` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 1.29) | 3/3 |
| 1792 | 8192 | 5120 | `e8pl` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 4096 | 8192 | 1280 | `e8pl` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 5120 | 8192 | 2048 | `e8pl` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 8192 | 8192 | 1280 | `e8pl` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 25600 | 8192 | 6144 | `e8g3200` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 1152 | 16384 | 5120 | `g128xb` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 1.11) | 3/3 |
| 1792 | 16384 | 5120 | `e8pl` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.82) | 3/3 |
| 4096 | 16384 | 1280 | `e8pl` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 5120 | 16384 | 2048 | `big16k` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 8192 | 16384 | 1280 | `e8pl` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.83) | 3/3 |
| 25600 | 16384 | 6144 | `e8pl` | PASS (1.66e-03) | yes | yes | 0 / 300 (production) | fails (rel. L2 0.82) | 3/3 |

Every shape's FlyDSL tuned call and every validated sweep config passes the same strict probe and determinism check, and fails the negative control. hipbmm default passes strict, determinism and the 300-launch stress, and fails the negative control.

## Reproduce

On the host, with the task container running (`round7/env/start_container.sh coverage 4 7`): `bash patches/capall.sh` (in the container; production captures), the three build scripts (in the container), then `bash patches/batch.sh check chk SHAPES…`, `bash patches/batch.sh neg neg SHAPES…` and `for r in 1 2 3; do bash patches/batch.sh time u$r SHAPES…; done` on the host; `python3 patches/summarize.py results`, `report.py`, `val.py` produce the tables. Per-shape kernel launch specs: [specs/](specs).
