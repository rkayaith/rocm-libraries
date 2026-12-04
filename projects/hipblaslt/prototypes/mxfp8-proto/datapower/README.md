# datapower: does the test data change power-capped timings, and does our lead hold with realistic data?

hipBLASLt descriptor M/N/K throughout: PyTorch `Y[N,M] = X[N,K] @ W[M,K].T`, M = weight rows, N = tokens, K = reduction. MXFP8 E4M3 with UE8M0 scales (1×32 activation blocks, 32×32 weight blocks), BF16 output. "Ours" = the hand-written / hand-patched assembly finals listed below, launched with the captured hipBLASLt ABI; "hipbmm" = production `hipb_mm`; "FlyDSL best" = faster of the named best config and the tuned call within each paired run. All Δ are paired (same GPU, same input and weight buffers, same run), in µs.

## Answers

1. **Short timer windows at the power cap are biased by power history, by several µs.** The standard graph timer (30 samples × 5 replays) gives each variant 30–120 ms at M=25600 N=128/512 K=6144. The power controller lags, so a window measures faster when the window before it drew less power. Same kernel, same data, preceded by a zero-data window vs a uniform-data window of the same kernel: +4.70 µs (ours) and +4.28 µs (FlyDSL best) at N=128, +2.18 / +5.27 µs at N=512, +16.0 / +7.2 µs at N=2048 (10-sample windows). The bias falls below ~0.3 µs only with windows of ~0.25 s (N=128), ~0.4–1 s (N=512 ours / M=25600 N=2048) and is still +0.57 µs at 1.2 s for FlyDSL's 8-wave kernel at N=512, so the data study uses sustained 3 s windows per variant (mean of the last 2/3, forward and reverse order). Absolute values also rise with window length until steady state: short windows report pre-cap headroom.
2. **This one effect explains the two earlier order findings.** The hazsweep "variant after production is ~0.4–0.5 µs fast" artifact: −0.60 µs at M=1152 N=2048 K=5120 and −0.39 µs at M=25600 N=32 K=6144 with standard windows, +0.26 / +0.12 (control noise) with 5× longer windows. Production draws less power (867 W and 948 W vs 986–998 W for our kernels). The rotgap finding "FlyDSL is 2.8–3.1 µs faster with full activation rotation at M=25600 N=128/512": with sustained windows and both bindings in the same run, full − shared is +0.17/+0.20 µs (FlyDSL best/tuned) at N=128 and −0.04/+0.01 at N=512; ours +0.19 at both. There is no cache-placement or data effect of rotation at these shapes. The earlier differences came from short-window timing.
3. **Realistic data changes capped timings by ≤ 2 % (≤ 1 % for real DeepSeek weights), and the ranking and margins hold.** With sustained windows, realistic recipes change every kernel's time by −0.20 to +2.05 µs at M ≤ 8192 shapes and up to +18 µs at M=25600 N=8192 K=6144 (1113 µs), i.e. at most ~2 %. The margin of ours over FlyDSL best moves by at most ±1.0 µs at N ≤ 512 shapes and ±3 µs at N=2048 (within run-to-run range), and by ≤ 4 µs at M=25600 N=8192 (−136 to −141 µs). Random uniform FP8 codes cost +1–4 % for everybody; all-zero data drops below the cap and is 13–29 % faster (the extreme bound). Uncapped shapes (M=1152 N=32 K=5120, M=4096 N=128 K=1280) are data independent (±0.04 µs).
4. **Standard recipe.** The current harness recipe (`probe`) is representative for kernel ranking and margins: realistic recipes are within ~1 % of it, and the recipe closest to deployment (`dsw`: DeepSeek-V3 FP8 weights requantized to MXFP8 + LLM-like activations) is within 0.5 % of `probe` for every kernel. Keep `probe` (it is also the strict-check recipe). What must change is the timing method at capped shapes: re-time capped rows with ≥ 1 s windows or sustained replay. Our steady-state margins at the cap are mostly larger than the short-window ones (M=25600 N=512 K=6144: −9.00 vs −6.19; N=128: −3.52 vs −3.19), and absolute capped times are higher (e.g. ours 89.64 vs 85.64 µs at N=512).

## Headline: sustained paired Δ ours − FlyDSL best per data recipe (µs, median of 3 runs)

| M | N | K | Ours / FlyDSL best, probe | probe | llm | swiglu | dsw | uniform | zero |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1152 | 16384 | 5120 | 105.10 / 130.01 | −24.91 | −24.84 | −25.53 | −25.41 | −25.57 | −8.50 |
| 5120 | 16384 | 2048 | 168.70 / 200.86 | −32.69 | −31.69 | −33.80 | −33.42 | −32.39 | −30.83 |
| 8192 | 8192 | 1280 | 94.49 / 118.47 | −23.99 | −23.36 | −23.79 | −24.57 | −22.15 | −21.13 |
| 25600 | 128 | 6144 | 41.01 / 44.41 | −3.52 | −3.48 | −3.68 | −3.62 | −3.53 | −0.88 |
| 25600 | 512 | 6144 | 89.64 / 98.05 | −9.00 | −8.38 | −9.09 | −8.86 | −8.64 | −12.36 |
| 25600 | 2048 | 6144 | 330.00 / 356.52 | −27.84 | −26.41 | −30.48 | −28.75 | −26.62 | −32.46 |
| 25600 | 8192 | 6144 | 1113.05 / 1249.94 | −139.88 | −136.02 | −136.38 | −141.02 | −125.71 | −99.37 |

Ranges per cell and every comparator are in the per-shape tables below. Every row ran at the 1000 W cap (power medians 999–1001 W) except the zero recipe (808–990 W).

## Data effect per kernel: time on recipe − time on probe (µs, sustained, paired within each run, median of 3 runs)

Cells: ours / FlyDSL best / hipbmm.

| M | N | K | llm | swiglu | dsw | uniform | zero |
|---:|---:|---:|---:|---:|---:|---:|---:|
| 1152 | 16384 | 5120 | +0.40 / +0.34 / +0.57 | +0.80 / +1.60 / +1.05 | −0.09 / +0.47 / +0.12 | +1.88 / +2.76 / +2.86 | −18.04 / −34.37 / −15.37 |
| 5120 | 16384 | 2048 | +1.33 / +0.63 / +1.60 | +2.05 / +2.99 / +2.41 | −0.20 / +0.53 / +0.47 | +5.20 / +4.40 / +6.68 | −46.82 / −48.19 / −52.25 |
| 8192 | 8192 | 1280 | +0.97 / +0.37 / +1.33 | +1.36 / +1.09 / +1.60 | −0.20 / +0.38 / +0.15 | +3.02 / +1.44 / +5.05 | −19.16 / −21.47 / −13.27 |
| 25600 | 128 | 6144 | +0.24 / +0.23 / +0.11 | +0.37 / +0.58 / +0.21 | +0.15 / +0.25 / +0.02 | +1.05 / +0.98 / +0.63 | −5.50 / −8.13 / −5.47 |
| 25600 | 512 | 6144 | +0.81 / +0.46 / +1.00 | +1.00 / +1.57 / +1.28 | −0.16 / +0.41 / −0.01 | +3.21 / +2.66 / +3.48 | −25.27 / −21.33 / −22.13 |
| 25600 | 2048 | 6144 | +3.18 / +2.15 / +2.59 | +4.49 / +7.16 / +6.73 | +0.74 / +1.96 / +2.88 | +12.03 / +10.82 / +14.90 | −95.16 / −89.79 / −83.85 |
| 25600 | 8192 | 6144 | +9.54 / +0.67 / +4.21 | +18.03 / +19.82 / +9.02 | +1.45 / −3.99 / −6.06 | +46.83 / +28.05 / +37.02 | −301.09 / −341.76 / −238.19 |

At the cap time ≈ energy per call / 1000 W, so these are energy differences: µs × 1 kW = µJ per call. Each kernel spends its extra energy on the same data in nearly the same proportion; ours responds slightly more than FlyDSL to llm activations (+0.8–1.0 % vs +0.3–0.6 %) and slightly less to swiglu. With zero data no kernel is power-bound and the GPU clock rises to 2.0–2.2 GHz. FlyDSL gains more than ours at M=1152 N=16384 and M=25600 N=128, which is why the margin shrinks there; that is the latency-bound limit, not a realistic case.

## Power-history artifact of the short-window timer

### Window length (hist.sh): same kernel and probe data, window preceded by a zero-data vs a uniform-data window of the same kernel (4 passes)

`num` = timer samples (× 5 graph replays) per window; the timed window length is given; 5 warm-up replays precede it. Diff = time after the uniform-data window − time after the zero-data window, µs. All values from one process per kernel and shape.

| Shape (M N K) | Kernel | num 10 | num 30 (standard) | num 60 | num 100 | num 150 | num 300 |
|---|---|---:|---:|---:|---:|---:|---:|
| 25600 128 6144 | ours (l128) | | +4.70 (46 ms) | +0.88 (99 ms) | +0.71 (163 ms) | +0.29 (246 ms) | +0.09 (491 ms) |
| 25600 128 6144 | FlyDSL best | | +4.28 (52 ms) | +0.79 (104 ms) | −0.09 (175 ms) | +0.00 (263 ms) | −0.00 (529 ms) |
| 25600 512 6144 | ours (l512) | | +2.18 (103 ms) | +0.33 (210 ms) | +0.16 (351 ms) | +0.10 (527 ms) | +0.20 (1053 ms) |
| 25600 512 6144 | FlyDSL best (8w 2x4) | | +5.27 (116 ms) | +2.76 (230 ms) | +1.67 (392 ms) | +0.70 (586 ms) | +0.57 (1189 ms) |
| 25600 2048 6144 | ours (bigload x_new) | +16.02 (125 ms) | +3.46 (383 ms) | +0.27 (759 ms) | | | |
| 25600 2048 6144 | FlyDSL best (8w 3x4) | +7.21 (137 ms) | +1.16 (419 ms) | +0.21 (843 ms) | | | |

The zero ↔ uniform predecessor pair is the worst case (the largest power difference between data recipes); neighbours in ordinary paired runs differ less, but production and FlyDSL draw measurably different power from our kernels (below), so short-window rows still carry part of this bias. At num 30 the probe time itself is also lower than the sustained one (e.g. N=512 FlyDSL 90–95 vs 98 µs sustained). The same comparison in the graph-timer study (t1, variant-major order with the zero and const recipes adjacent to other windows) produced an apparent loss of our N=128 margin with llm data (−3.19 → −0.54 µs; [summary-t1.md](results/summary-t1.md)) that the sustained runs do not show (−3.52 → −3.48).

### "Variant after production" (hp.sh): order prod, a, b, c (three copies of our kernel, probe data, 4 passes)

| Shape (M N K) | Window | a after prod | a after b | control b (fwd / rev) | Artifact | Power prod / ours |
|---|---|---:|---:|---:|---:|---:|
| 1152 2048 5120 (n2048b) | num 30, 173 ms | 22.686 | 23.295 | 23.289 / 23.300 | −0.597 | 867 / 989 W |
| 1152 2048 5120 (n2048b) | num 150, 878 ms | 23.391 | 23.397 | 23.413 / 23.680 | +0.261 | 866 / 999 W |
| 25600 32 6144 (s25600b) | num 30, 33 ms | 26.795 | 27.823 | 27.005 / 27.648 | −0.385 | 948 / 986 W |
| 25600 32 6144 (s25600b) | num 150, 168 ms | 27.778 | 27.697 | 27.680 / 27.723 | +0.124 | 961 / 997 W |

Artifact = (a after prod − a after b) − (b forward − b reverse).

### Full rotation vs shared activations, sustained (3 runs, both bindings of every kernel in each run, probe data)

| M N K | Kernel | Full rotation µs | Shared X µs | Full − shared, median (range) | MHz full / shared | kcycles per call full / shared |
|---|---|---:|---:|---:|---:|---:|
| 25600 128 6144 | hipbmm | 49.44 | 49.37 | +0.04 (−0.13 to +0.07) | 1724 / 1726 | 85.2 / 85.2 |
| 25600 128 6144 | ours | 40.92 | 40.73 | +0.19 (+0.14 to +0.23) | 1396 / 1408 | 57.1 / 57.3 |
| 25600 128 6144 | FlyDSL named best | 44.27 | 44.09 | +0.17 (+0.15 to +0.21) | 1559 / 1566 | 69.0 / 69.1 |
| 25600 128 6144 | FlyDSL tuned | 44.65 | 44.52 | +0.20 (+0.12 to +0.20) | 1571 / 1581 | 70.1 / 70.4 |
| 25600 512 6144 | hipbmm | 103.29 | 103.59 | −0.18 (−0.40 to +0.30) | 1603 / 1608 | 165.8 / 166.1 |
| 25600 512 6144 | ours | 88.78 | 88.59 | +0.19 (+0.07 to +0.22) | 1418 / 1422 | 126.0 / 126.2 |
| 25600 512 6144 | FlyDSL named best | 97.93 | 97.97 | −0.04 (−0.90 to +0.11) | 1483 / 1482 | 144.5 / 145.2 |
| 25600 512 6144 | FlyDSL tuned | 98.08 | 98.07 | +0.01 (+0.01 to +0.07) | 1485 / 1479 | 145.6 / 145.1 |

All at 1000 W. rotgap compared full and shared bindings across separate paired runs with standard windows; with that design the window history differs between the two bindings, which produced its 2.8–3.1 µs FlyDSL and 1.0–1.7 µs "ours" gains.

## Data recipes

All recipes go through the production quantizer for X (FlyDSL and hipBLASLt read the same X bytes, asserted) and 32×32-block UE8M0 weight scales (hipBLASLt reads them expanded per row; kernels reading FlyDSL's compact layout use FlyDSL's tensors).

| Recipe | Activations (BF16 before quantization) | Weights |
|---|---|---|
| probe | current harness: randn × 0.5, each 1×32 block × 2^U[−4,4] | randn × 0.05, each 32×32 block × 2^U[−4,4] |
| llm | randn × per-token gain (lognormal σ 0.3) × per-channel gain (lognormal σ 0.5), 0.5 % outlier channels × 20–100 | randn × 0.02 × per-row gain (lognormal σ 0.25) × per-input-channel gain (lognormal σ 0.3), 0.2 % outlier input channels × 4–8 |
| swiglu | silu(a) × b (a, b ~ randn) with the llm gains (down-projection input) | llm weights |
| dsw | llm activations | DeepSeek-V3 layer-0 dense MLP gate_proj and up_proj (FP8 E4M3, 128×128 block scales), dequantized, rows gate then up (36864 × 7168), cropped to [M, K], requantized to MXFP8 |
| uniform | uniform over all 254 non-NaN E4M3 codes, every 1×32 block carries one ±448 code (so the quantizer keeps the codes) | uniform non-NaN codes, scales 2^0 |
| const | 1.0 everywhere | 1.0 everywhere (graph timer only; same as zero within 1 µs) |
| zero | 0 | 0 (output must be exactly 0) |

FP8 code statistics at M=25600 N=512 K=6144 (X / W): `zero` and `subnormal` in % of codes, mean exponent field, mean bits toggled between K-adjacent bytes, weight scale exponent range (distinct values).

| Recipe | Zero codes % | Subnormal % | Exponent field | K-adjacent toggles | Weight scale exponents |
|---|---:|---:|---:|---:|---:|
| probe | 0.00 / 0.00 | 0.01 / 0.01 | 12.69 / 12.29 | 3.29 / 3.35 | −15..−6 (10) |
| llm | 0.00 / 0.00 | 0.05 / 0.02 | 11.63 / 11.32 | 3.47 / 3.49 | −12..−8 (5) |
| swiglu | 0.03 / 0.00 | 0.26 / 0.02 | 10.34 / 11.35 | 3.68 / 3.49 | −12..−8 (5) |
| dsw | 0.00 / 0.02 | 0.05 / 0.11 | 11.63 / 10.01 | 3.47 / 3.53 | −18..−10 (9) |
| uniform | 0.76 / 0.79 | 5.34 / 5.52 | 7.68 / 7.44 | 4.00 / 4.00 | 0 (1) |
| const | 0 / 0 | 0 / 0 | 15 / 7 | 0 / 0 | 0 (1) |
| zero | 100 / 100 | 0 / 0 | 0 / 0 | 0 / 0 | 0 (1) |

Real model data: coordinator-approved HTTP range requests (safetensors header + tensor byte ranges, no shard download) against the public `deepseek-ai/DeepSeek-V3` checkpoint, shard `model-00001-of-000163.safetensors`: `model.layers.0.mlp.gate_proj.weight` (F8_E4M3 [18432, 7168], 132,120,576 B), `model.layers.0.mlp.gate_proj.weight_scale_inv` (F32 [144, 56], 32,256 B), `model.layers.0.mlp.up_proj.weight` (132,120,576 B), `model.layers.0.mlp.up_proj.weight_scale_inv` (32,256 B); 264,339,791 B including the header. Stored only under the remote task directory and deleted at the end of the task. Real activations would need a forward pass and were not used (coordinator).

## Validation

- Every recipe, 9 shapes, production, ours, FlyDSL best and tuned (dp.py check, 4 slots, full rotation): strict check on every slot, 20-launch determinism, bitwise-vs-production flag. Kernels that were bitwise equal to production on probe are bitwise equal on every recipe; b3 (M=8192 N=8192, reversed K order) and m32b s5ds (split-K) are not bitwise by design and pass the check.
- On llm/swiglu/dsw, the harness per-element bound (2^-7 |ref| + 2^-10 rms(ref)) fails by 1–240 elements (max error/bound 1.1–1.7) for **all** implementations including production, with outputs bitwise identical across them: outlier channels make an element's products much larger than its value and the MFMA accumulation error exceeds the rms-relative term. The check adds 2^-12 (|X| @ |W|.T) to the per-element bound (recorded next to the harness result; a first try with 2^-16 still failed 1–10 elements); max error/bound with it 0.45–0.49 (chk3 at M=25600 N=8192 K=6144 and M=5120 N=16384 K=2048; every other shape and recipe passes it in the check of every accepted timed run). The rel-L2 < 5e-3 limit is unchanged.
- Negative control (our kernel's weight-scale bytes rotated by one): fails on probe/llm/swiglu/dsw (rel L2 0.53–19) at M=25600 N=512 K=6144 and M=1152 N=32 K=5120; on uniform/const every scale is 2^0, so the rotation is a no-op there (passes, as expected).
- Every timed run re-checks all variants (strict + determinism) and graph outputs before timing.

## Per-shape sustained tables

3 sustained runs per shape: dp.py ptime, every variant replayed back to back for 3 s per window, forward then reverse order, the median of the last 2/3 of each window, mean of the two windows per run. Kernel order rotated by one position per run, recipe order rotated by two; a kernel's recipes are adjacent; production windows are each followed by a sacrificial copy of our kernel (sac@d, prod@d, sac@d', …, prod@dn, sacE@dn). "W" and "MHz" are hwmon socket power and GFX clock medians over the measured part of the window, sampled at 20 Hz. Values: [results/summary-s1.md](results/summary-s1.md), [results/summary-s1.json](results/summary-s1.json).


### M=1152 N=16384 K=5120 (3 sustained runs)

| Recipe | hipbmm | FlyDSL tuned | FlyDSL best | Ours | Δ ours − FlyDSL best | Ours vs its probe | FlyDSL best vs its probe | hipbmm vs its probe | W ours / Fly best / hipbmm | MHz ours / Fly best / hipbmm | mJ per call ours / Fly best |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| probe | 128.54 | 132.10 | 130.01 | 105.10 | −24.91 (−25.22 to −21.73) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | 1000 / 1000 / 1000 | 1587 / 1544 / 1694 | 105.10 / 130.08 |
| llm | 129.11 | 132.54 | 130.35 | 105.51 | −24.84 (−25.07 to −22.21) | +0.40 (+0.40 to +0.41) | +0.34 (+0.25 to +0.88) | +0.57 (+0.57 to +0.78) | 1000 / 1000 / 1000 | 1577 / 1536 / 1680 | 105.51 / 130.29 |
| swiglu | 129.63 | 133.95 | 131.44 | 105.91 | −25.53 (−26.37 to −22.74) | +0.80 (+0.45 to +0.99) | +1.60 (+1.43 to +2.00) | +1.05 (+1.01 to +1.09) | 1000 / 1001 / 1000 | 1566 / 1520 / 1667 | 105.91 / 131.54 |
| dsw | 128.66 | 132.88 | 130.49 | 105.08 | −25.41 (−26.23 to −23.69) | −0.09 (−0.54 to −0.02) | +0.47 (+0.46 to +1.87) | +0.12 (+0.02 to +0.22) | 1000 / 1000 / 1000 | 1592 / 1542 / 1695 | 105.08 / 130.52 |
| uniform | 131.41 | 135.09 | 132.67 | 107.09 | −25.57 (−26.34 to −23.26) | +1.88 (+1.65 to +1.99) | +2.76 (+2.65 to +3.40) | +2.86 (+2.68 to +3.13) | 1000 / 1000 / 1000 | 1540 / 1505 / 1616 | 107.09 / 132.74 |
| zero | 113.25 | 95.65 | 95.65 | 87.15 | −8.50 (−8.70 to −8.50) | −18.04 (−18.08 to −17.95) | −34.37 (−34.57 to −31.31) | −15.37 (−15.44 to −15.00) | 823 / 974 / 836 | 2058 / 2188 / 2192 | 71.75 / 93.11 |

### M=5120 N=16384 K=2048 (3 sustained runs)

| Recipe | hipbmm | FlyDSL tuned | FlyDSL best | Ours | Δ ours − FlyDSL best | Ours vs its probe | FlyDSL best vs its probe | hipbmm vs its probe | W ours / Fly best / hipbmm | MHz ours / Fly best / hipbmm | mJ per call ours / Fly best |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| probe | 211.24 | 201.22 | 200.86 | 168.70 | −32.69 (−33.11 to −31.96) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | 1000 / 1000 / 1000 | 1339 / 1460 / 1595 | 168.70 / 200.86 |
| llm | 212.86 | 201.97 | 201.51 | 170.09 | −31.69 (−32.41 to −31.42) | +1.33 (+1.28 to +1.60) | +0.63 (+0.61 to +0.74) | +1.60 (+1.18 to +2.43) | 1000 / 1000 / 1000 | 1320 / 1454 / 1588 | 170.09 / 201.51 |
| swiglu | 213.65 | 204.51 | 203.76 | 170.82 | −33.80 (−33.91 to −32.90) | +2.05 (+1.74 to +2.12) | +2.99 (+2.54 to +3.24) | +2.41 (+1.44 to +2.97) | 1000 / 1000 / 1000 | 1311 / 1436 / 1588 | 170.82 / 203.76 |
| dsw | 211.80 | 202.18 | 201.74 | 168.50 | −33.42 (−33.61 to −32.84) | −0.20 (−0.33 to +0.09) | +0.53 (+0.17 to +0.97) | +0.47 (−0.31 to +0.56) | 1000 / 1000 / 1000 | 1344 / 1458 / 1598 | 168.50 / 201.74 |
| uniform | 218.60 | 205.81 | 205.25 | 173.90 | −32.39 (−32.46 to −30.64) | +5.20 (+5.12 to +5.23) | +4.40 (+3.91 to +4.97) | +6.68 (+6.62 to +7.37) | 1000 / 1000 / 1000 | 1285 / 1421 / 1552 | 173.90 / 205.25 |
| zero | 158.99 | 152.86 | 152.67 | 121.84 | −30.83 (−31.16 to −29.27) | −46.82 (−47.19 to −45.90) | −48.19 (−50.24 to −47.99) | −52.25 (−53.41 to −51.90) | 929 / 902 / 912 | 1966 / 2030 / 2182 | 113.22 / 137.70 |

### M=8192 N=8192 K=1280 (3 sustained runs)

| Recipe | hipbmm | FlyDSL tuned | FlyDSL best | Ours | Δ ours − FlyDSL best | Ours vs its probe | FlyDSL best vs its probe | hipbmm vs its probe | W ours / Fly best / hipbmm | MHz ours / Fly best / hipbmm | mJ per call ours / Fly best |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| probe | 126.10 | 119.73 | 118.47 | 94.49 | −23.99 (−24.38 to −23.45) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | 1000 / 1000 / 1000 | 1393 / 1507 / 1744 | 94.49 / 118.47 |
| llm | 127.37 | 119.89 | 118.82 | 95.46 | −23.36 (−23.84 to −22.69) | +0.97 (+0.90 to +1.13) | +0.37 (+0.34 to +0.37) | +1.33 (+1.22 to +1.46) | 1000 / 1000 / 1000 | 1372 / 1497 / 1720 | 95.46 / 118.82 |
| swiglu | 127.69 | 121.46 | 119.63 | 95.71 | −23.79 (−24.54 to −23.14) | +1.36 (+0.71 to +1.41) | +1.09 (+0.88 to +1.15) | +1.60 (+1.55 to +2.04) | 1000 / 1000 / 1000 | 1365 / 1486 / 1714 | 95.71 / 119.63 |
| dsw | 126.25 | 120.85 | 118.86 | 94.22 | −24.57 (−24.92 to −23.95) | −0.20 (−0.44 to −0.09) | +0.38 (+0.10 to +0.41) | +0.15 (+0.11 to +0.48) | 1000 / 1000 / 1000 | 1394 / 1510 / 1746 | 94.22 / 118.86 |
| uniform | 130.95 | 121.75 | 119.65 | 97.37 | −22.15 (−23.17 to −22.12) | +3.02 (+2.65 to +3.07) | +1.44 (+1.18 to +1.74) | +5.05 (+4.80 to +5.27) | 1000 / 1000 / 1000 | 1342 / 1480 / 1664 | 97.37 / 119.65 |
| zero | 112.83 | 99.33 | 97.37 | 75.15 | −21.13 (−22.58 to −20.26) | −19.16 (−19.56 to −17.48) | −21.47 (−21.59 to −20.96) | −13.27 (−13.90 to −11.90) | 901 / 880 / 783 | 2002 / 2022 / 2035 | 67.85 / 85.38 |

### M=25600 N=128 K=6144 (3 sustained runs)

| Recipe | hipbmm | FlyDSL tuned | FlyDSL best | Ours | Δ ours − FlyDSL best | Ours vs its probe | FlyDSL best vs its probe | hipbmm vs its probe | W ours / Fly best / hipbmm | MHz ours / Fly best / hipbmm | mJ per call ours / Fly best |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| probe | 49.72 | 44.77 | 44.41 | 41.01 | −3.52 (−3.65 to −3.23) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | 1000 / 1000 / 1000 | 1407 / 1551 / 1716 | 41.01 / 44.41 |
| llm | 49.72 | 45.00 | 44.63 | 41.29 | −3.48 (−3.60 to −3.22) | +0.24 (+0.21 to +0.28) | +0.23 (+0.17 to +0.24) | +0.11 (−0.00 to +0.44) | 1000 / 1000 / 1000 | 1376 / 1544 / 1692 | 41.30 / 44.63 |
| swiglu | 49.77 | 45.37 | 44.98 | 41.34 | −3.68 (−3.91 to −3.42) | +0.37 (+0.33 to +0.42) | +0.58 (+0.56 to +0.60) | +0.21 (+0.05 to +0.78) | 1000 / 1000 / 1000 | 1368 / 1526 / 1683 | 41.34 / 44.98 |
| dsw | 49.68 | 45.01 | 44.69 | 41.17 | −3.62 (−3.74 to −3.36) | +0.15 (+0.11 to +0.16) | +0.25 (+0.20 to +0.28) | +0.02 (−0.04 to +0.58) | 1000 / 1000 / 1000 | 1391 / 1537 / 1704 | 41.17 / 44.69 |
| uniform | 50.17 | 45.71 | 45.46 | 41.98 | −3.53 (−3.66 to −2.82) | +1.05 (+0.97 to +1.22) | +0.98 (+0.80 to +1.06) | +0.63 (+0.45 to +1.19) | 1000 / 1000 / 1000 | 1328 / 1514 / 1676 | 41.98 / 45.46 |
| zero | 44.33 | 36.35 | 36.35 | 35.45 | −0.88 (−1.01 to −0.85) | −5.50 (−5.78 to −5.43) | −8.13 (−8.30 to −7.94) | −5.47 (−5.53 to −4.40) | 938 / 982 / 875 | 2192 / 2173 / 2136 | 33.29 / 35.74 |

### M=25600 N=512 K=6144 (3 sustained runs)

| Recipe | hipbmm | FlyDSL tuned | FlyDSL best | Ours | Δ ours − FlyDSL best | Ours vs its probe | FlyDSL best vs its probe | hipbmm vs its probe | W ours / Fly best / hipbmm | MHz ours / Fly best / hipbmm | mJ per call ours / Fly best |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| probe | 104.07 | 98.21 | 98.05 | 89.64 | −9.00 (−9.36 to −7.67) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | 1000 / 1000 / 1001 | 1409 / 1475 / 1601 | 89.64 / 98.05 |
| llm | 104.83 | 98.55 | 98.45 | 90.72 | −8.38 (−8.94 to −7.52) | +0.81 (+0.61 to +1.08) | +0.46 (+0.39 to +0.47) | +1.00 (+0.72 to +1.07) | 1000 / 1000 / 1000 | 1387 / 1472 / 1588 | 90.72 / 98.45 |
| swiglu | 105.22 | 99.67 | 99.59 | 91.18 | −9.09 (−9.90 to −8.27) | +1.00 (+0.97 to +1.57) | +1.57 (+1.54 to +1.67) | +1.28 (+1.11 to +2.42) | 1000 / 1000 / 1000 | 1372 / 1449 / 1592 | 91.18 / 99.59 |
| dsw | 103.88 | 98.46 | 98.29 | 90.05 | −8.86 (−9.81 to −8.24) | −0.16 (−0.22 to +0.55) | +0.41 (+0.23 to +0.42) | −0.01 (−0.19 to +0.22) | 1000 / 1000 / 999 | 1400 / 1476 / 1596 | 90.05 / 98.29 |
| uniform | 107.22 | 100.94 | 100.72 | 92.84 | −8.64 (−8.65 to −7.23) | +3.21 (+2.92 to +3.37) | +2.66 (+2.48 to +2.86) | +3.48 (+1.91 to +3.59) | 1000 / 1000 / 1001 | 1332 / 1424 / 1539 | 92.84 / 100.72 |
| zero | 81.50 | 76.87 | 76.87 | 64.38 | −12.36 (−12.51 to −12.35) | −25.27 (−25.65 to −24.32) | −21.33 (−21.76 to −20.96) | −22.13 (−22.84 to −20.41) | 956 / 933 / 914 | 1994 / 2135 / 2184 | 61.54 / 71.58 |

### M=25600 N=2048 K=6144 (3 sustained runs)

| Recipe | hipbmm | FlyDSL tuned | FlyDSL best | Ours | Δ ours − FlyDSL best | Ours vs its probe | FlyDSL best vs its probe | hipbmm vs its probe | W ours / Fly best / hipbmm | MHz ours / Fly best / hipbmm | mJ per call ours / Fly best |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| probe | 386.87 | 369.89 | 356.52 | 330.00 | −27.84 (−28.44 to −24.34) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | 1000 / 1000 / 1000 | 1540 / 1488 / 1571 | 329.84 / 356.52 |
| llm | 392.12 | 371.47 | 358.83 | 333.18 | −26.41 (−29.39 to −23.03) | +3.18 (+1.37 to +3.45) | +2.15 (+1.75 to +2.31) | +2.59 (+1.47 to +5.25) | 1000 / 1000 / 1000 | 1534 / 1478 / 1566 | 333.18 / 358.83 |
| swiglu | 395.41 | 375.39 | 363.68 | 334.50 | −30.48 (−32.87 to −26.71) | +4.49 (+2.73 to +5.53) | +7.16 (+7.13 to +7.90) | +6.73 (+5.60 to +8.53) | 1001 / 1000 / 1000 | 1524 / 1458 / 1556 | 334.50 / 363.68 |
| dsw | 390.07 | 370.33 | 358.48 | 330.75 | −28.75 (−32.71 to −24.75) | +0.74 (−2.30 to +1.96) | +1.96 (+1.66 to +2.37) | +2.88 (−0.31 to +3.19) | 1000 / 1000 / 1001 | 1544 / 1480 / 1576 | 330.66 / 358.30 |
| uniform | 401.78 | 380.67 | 367.46 | 342.04 | −26.62 (−31.47 to −22.12) | +12.03 (+7.91 to +12.15) | +10.82 (+9.93 to +10.94) | +14.90 (+11.88 to +17.58) | 1000 / 1000 / 1001 | 1477 / 1443 / 1529 | 342.21 / 367.46 |
| zero | 303.02 | 266.81 | 266.81 | 234.27 | −32.46 (−33.03 to −31.97) | −95.16 (−96.72 to −93.81) | −89.79 (−91.03 to −88.02) | −83.85 (−87.73 to −81.13) | 950 / 965 / 900 | 2190 / 2188 / 2192 | 222.99 / 257.54 |

### M=25600 N=8192 K=6144 (3 sustained runs)

| Recipe | hipbmm | FlyDSL tuned | FlyDSL best | Ours | Δ ours − FlyDSL best | Ours vs its probe | FlyDSL best vs its probe | hipbmm vs its probe | W ours / Fly best / hipbmm | MHz ours / Fly best / hipbmm | mJ per call ours / Fly best |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| probe | 1289.47 | 1252.26 | 1249.94 | 1113.05 | −139.88 (−146.48 to −136.89) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | +0.00 (+0.00 to +0.00) | 1000 / 1000 / 1000 | 1379 / 1438 / 1572 | 1113.05 / 1253.05 |
| llm | 1293.54 | 1257.11 | 1254.21 | 1122.00 | −136.02 (−138.28 to −120.92) | +9.54 (+8.87 to +13.63) | +0.67 (−2.35 to +5.69) | +4.21 (+4.07 to +12.80) | 1000 / 1001 / 1000 | 1364 / 1432 / 1576 | 1122.00 / 1255.16 |
| swiglu | 1298.48 | 1269.76 | 1268.70 | 1130.39 | −136.38 (−142.02 to −135.68) | +18.03 (+17.26 to +21.03) | +19.82 (+7.16 to +20.17) | +9.02 (+6.82 to +17.72) | 1000 / 1000 / 1000 | 1351 / 1400 / 1562 | 1130.39 / 1268.70 |
| dsw | 1282.18 | 1255.51 | 1252.10 | 1112.95 | −141.02 (−141.93 to −131.45) | +1.45 (−0.18 to +1.52) | −3.99 (−5.64 to +3.57) | −6.06 (−9.09 to +1.85) | 1000 / 1001 / 1000 | 1382 / 1430 / 1584 | 1112.95 / 1251.16 |
| uniform | 1328.46 | 1281.87 | 1281.19 | 1156.44 | −125.71 (−131.22 to −112.02) | +46.83 (+43.32 to +46.86) | +28.05 (+21.99 to +32.66) | +37.02 (+32.44 to +48.14) | 1000 / 999 / 1000 | 1306 / 1373 / 1520 | 1156.44 / 1281.19 |
| zero | 1051.27 | 911.41 | 911.41 | 808.38 | −99.37 (−107.31 to −98.39) | −301.09 (−305.82 to −300.27) | −341.76 (−348.20 to −335.41) | −238.19 (−253.19 to −227.68) | 880 / 866 / 808 | 1997 / 2030 / 2102 | 713.18 / 792.48 |

## Uncapped spot checks (standard graph timer, 3 paired runs, all 7 recipes in each run)

These shapes run below the cap (515–760 W, GFX ~2.19 GHz), so the timer windows are not power-limited.

| M | N | K | Ours / FlyDSL best, probe | Δ probe | Δ range over the other 6 recipes | Largest data effect on any kernel |
|---:|---:|---:|---:|---:|---:|---:|
| 1152 | 32 | 5120 | 4.60 / 5.52 | −0.93 | −0.93 to −0.89 | 0.06 |
| 4096 | 128 | 1280 | 4.29 / 5.10 | −0.82 | −0.85 to −0.82 | 0.04 |

Tables: [results/summary-t1-uncapped.md](results/summary-t1-uncapped.md).

## Kernels, machine and environment

| M N K | Ours (source) | Assembly SHA-256 (first 16) | FlyDSL named config | Slots |
|---|---|---|---|---:|
| 25600 128 6144 | coverage l128 (retime48 table) | 4ad8a63c908116fc | t128x128x128_w1x4_nb4_sk1_bd2_nt | 4 |
| 25600 512 6144 | coverage l512 (retime48 table) | 7c419e2c12d6b31c | 8w 2x4 | 4 |
| 25600 2048 6144 | bigload x_new | 1d9283b818fb2abf | 8w 3x4 | 4 |
| 25600 8192 6144 | xcdbal dp8 | fc71d71477805d70 | 8w 2x4 | 3 |
| 8192 8192 1280 | bigload b3 | ad01787000531531 | mxpsh 128x256x128 w2 x8 | 20 |
| 5120 16384 2048 | xcdbal o_st_16384_2048_5120 | 0b4e553a76a9621c | 8w 1x4 | 10 |
| 1152 16384 5120 | m1152big c16_q (retime48 table) | c6a0e628b848be0c | t128x192x128_w1x4_nb2_sk1_bd1_xcd | 5 |
| 1152 32 5120 | m32b s5ds (retime48 table) | 535bbf813b5127ae | t32x32x256_w2x2_nb4_sk5_nt_xcd | 67 |
| 4096 128 1280 | coverage x128 (retime48 table) | 024a83a8d054db31 | t64x32x128_w2x2_nb6_sk1 | 76 |
| 1152 2048 5120 (order test) | coverage n2048b | cd286fd8cf15b91e | – | 25 |
| 25600 32 6144 (order test) | coverage s25600b r8y | 19d65b28069fee07 | – | 4 |

Assembly files are byte-identical hard links of the retime48 / bigload / xcdbal finals (unchanged). Every slot has its own X/SX/W/SW copy (full rotation); slot counts as in retime48 / xcdbal.

Machine `cv350-tnndh2-b04-2`, MI350X gfx950, 256 CUs, physical timing GPU 4 (PCI 0000:88:00.0), 1000 W cap, no clock or power settings changed; shared dev GPU 7 not used. Container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-datapower` (round7 environment image `df83b29343f4…`, hipBLASLt develop `e20e1a01` TheRock CI build, mapped library SHA-256 `5a87cb01…`; AITER `78f41670`, vLLM `ef674770`, FlyDSL 0.4.0, as recorded in round7/SETUP.md; installation audit passed at container start). Harness asmlab from retime48 (unchanged).

Gate per run (relaxed, coordinator 2026-12-03): GPU 4 GFX busy 0 % and VRAM < 400 MB before and after, foreign KFD contexts with 0 VRAM and 0 GFX-time growth while sampling every 2 s, tuned FlyDSL on the probe recipe within 2 % of the previous paired median. Accepted: 21 sustained data-recipe runs (7 shapes × 3), 6 sustained rotation runs, 6 uncapped graph-timer runs. Discarded: t1 M=25600 N=128 K=6144 r2 order 4× by the FlyDSL drift gate (the power-history effect), sustained M=25600 N=2048 r1/r2 attempts whose after-snapshot showed 1 % busy right after the run (the runner now waits for 0 %). Gate files in [results/idle](results/idle).

## Method notes

- [patches/dp.py](patches/dp.py): runner (from retime48 rt.py): all recipes of a shape in one process; variant LABEL@recipe; modes check, time (graph timer; `DP_NUMS` several window lengths in one process), ptime (sustained), once; `DP_XMODE=both` adds shared-activation copies; `DP_NEG=1` negative control.
- [patches/bench.py](patches/bench.py): host-side gated runs with rotated orders and sacrificial flanks; `DP_MODE=ptime` for sustained runs. [patches/sumpt.py](patches/sumpt.py), [patches/summ.py](patches/summ.py), [patches/rotsum.py](patches/rotsum.py): tables. [patches/hist.sh](patches/hist.sh), [patches/hp.sh](patches/hp.sh), [patches/histsum.py](patches/histsum.py): order tests. [patches/checkall.sh](patches/checkall.sh): validation. [patches/fetch_ds.py](patches/fetch_ds.py): DeepSeek tensor range fetch. [patches/pt.sh](patches/pt.sh), [patches/ptsum.py](patches/ptsum.py): single sustained pilots ([results/summary-p1.txt](results/summary-p1.txt), with mixed recipes `mix-llm-probe` / `mix-probe-llm` at N=128/512: either operand alone gives the llm effect, both within 0.5 µs).
- Raw per-run JSON stays in the remote task workspace `round7/datapower/results/` (timing samples, telemetry at 20 Hz, checks, slot pointers, data statistics).

## Recommendations for the report

- Re-time capped-shape rows (power median ≥ ~990 W in retime48: all M=25600 K=6144 N ≥ 32, M=1152 N=2048 K=5120 and every N ≥ 2048 shape) with sustained per-variant windows (≥ 1 s; 3 s with the last 2/3 used here). State that capped-shape times are steady-state at the cap.
- Keep the probe recipe as the standard; mention that realistic (and real DeepSeek-V3 weight) data move capped times by ≤ 2 % for all kernels and do not change the ranking.
- Withdraw rotgap's "FlyDSL is faster with fresh activations at M=25600 N=128/512" and the "after production" timer explanation: both are the power-history effect.
