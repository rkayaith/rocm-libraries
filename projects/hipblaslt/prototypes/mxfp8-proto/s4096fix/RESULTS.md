# Scoped hazard corrections for the M=4096 N=32 K=1280 experimental claims

**All 12 audited conclusions survive the scoped corrections, with updated magnitudes and uncertainty ranges.** The clearest magnitude updates are VGPR accumulators (−0.007 → −0.012 µs) and non-temporal activation loads (+0.63 → +0.663 µs).

This task remeasures the 12 delta claims at 10 REPORT locations identified by [hazmap/AUDIT.md](../hazmap/AUDIT.md), using both original comparator kernels after the scoped corrections. All dimensions are hipBLASLt descriptor dimensions: M=4096 weight rows, N=32 tokens, K=1280 reduction elements; PyTorch Y[32,4096] = X[32,1280] @ W[4096,1280].T. These are hand-patched assembly results.

## Fix scope

The coordinator explicitly clarified that “zero sites” means zero sites in the two authorized classes; [hazmap/RESULTS.md](../hazmap/RESULTS.md) supplies the inherited and shipped-example dispositions.

- All 19 kernels receive one `s_nop 0` between the compact-scale panel's `s_add_u32 m0` and `buffer_load_dword … lds`. This single-dword opcode pair has no exact shipped hipBLASLt example.
- The 17 kernels with short executed MFMA→accumulator-read waits receive one `s_nop 2` before the first `v_accvgpr_read_b32`, changing the shortest scanner wait from 9 to 12. Inserting the three wait states once resolves the later reads too. The originally safe `f1p3csP` and `u_vacc` comparators need only the single-dword DMA fix.
- The complete scan retains 185 positives per kernel: 122 `m0-ldsdma` dwordx4 sites, 15 `valu-exec-rwlane`, 40 `valu-sgpr-valu`, 4 `valu-mfma-src`, and 4 `valu-permlane`. These are outside the authorized fix scope and retained under the inherited/shipped-example decision. Zero means zero in-scope positives, not zero complete-scan positives.
- [source-provenance.json](results/source-provenance.json) verifies every original SHA256 against its actual historical t8–t11 timing record and verifies that deleting only the added wait lines reproduces every original byte. [hazard-audit.json](results/hazard-audit.json) records exact original/fixed SHA256 values, scanner results and insertion counts; [patches/](patches/) contains the minimal diffs and reproducible preparation code.

## Validation and measurement

All 19 fixed kernels pass strict probe checks over four weight slots, 20-run determinism, direct bitwise comparison with the corresponding unfixed kernel over all four slots, and wrong-weight-scale negative controls. Both head and tail guards place each X/SX/W/SW tensor against unmapped reserved memory with zero padding. The fixed kernels pass both guards without faults. [address-bounds.json](results/address-bounds.json) exhaustively checks the emitted global address formulas before the guarded launches. The one-wave fast path traps on failed shape/launch guards, so the passing checks also establish execution of that path.

The timing harness preserves the historical binding and one-wave launch: block=64, grid=256, numWG=skGrid=skTiles=256, layout `pc` (preshuffled weights, compact weight scales), shared activations and 80 rotating weight slots (400 MiB FP8 weights), exactly the historical slot count. Each A/B pair uses the same input and weight buffers; FlyDSL consumes the same activation bytes, preshuffled weight slots and compact weight-scale slots. FlyDSL activation scales use its own layout. Quantization is outside timing. Three custom orders (original, reverse, and cyclic) each include forward/reverse timing passes; sacrificial copies flank production in both pass directions. Only fixed custom kernels are timed. Each reported delta is variant minus its historical comparator within the paired run; the summary is the median and range across the three orders.

Timing and validation run on explicitly assigned GPU 7, PCI 0000:f9:00.0, MI350X, on cv350-tnndh2-b04-2. The relaxed gate samples foreign process activity before, throughout and after each run. Foreign VRAM use or GFX counter growth rejects a run; before/after must be idle, and FlyDSL drift above 2% from the previous accepted paired median rejects a timing run. GPU utilization sampling is allowed to drain after the task workload exits while foreign processes remain sampled. Rejected observations are retained in the gate evidence and excluded from the tables. Root free space is checked before each batch with a 100 GiB minimum; no captures or original kernels are copied.

## Corrected claims

| REPORT location (audited line) | Claim | Old Δ µs | New median Δ µs | New Δ range across orders µs | Conclusion changes? |
|---|---|---:|---:|---:|---|
| M=4096 N=32 K=1280 Case Study (1294) | Cache-policy variants on weight loads | ±0.004 | -0.003 to 0.000 | -0.004 to +0.001 | No; hints remain negligible |
| M=4096 N=32 K=1280 Case Study (1296) | Activation loads at entry, 14-dword preload | +0.003 to +0.20 | +0.003 to +0.196 | +0.002 to +0.197 | No; no preload benefit in these variants |
| M=4096 N=32 K=1280 Case Study (1297) | FlyDSL LDS-staged output store | +0.04 | +0.037 | +0.033 to +0.037 | No; LDS store remains slower |
| kernarg-preload-loads (3926) | 14-dword preload / activation loads before wait, M=4096 N=32 K=1280 | +0.003 to +0.20 | +0.003 to +0.196 | +0.002 to +0.197 | No; no preload benefit in these variants |
| epilogue-trim (5047) | M=4096 N=32 K=1280: alpha = 1 guard | −0.020 | -0.022 | -0.025 to -0.022 | No; still helps |
| epilogue-trim (5047) | M=4096 N=32 K=1280: accumulators in VGPRs | −0.007 | -0.012 | -0.017 to -0.012 | No; still helps, magnitude updated |
| epilogue-trim (5047) | M=4096 N=32 K=1280: shortened padding | −0.020 | -0.021 | -0.022 to -0.021 | No; still helps |
| whole-line-output-store (5297) | M=4096 N=32 K=1280: one-wave LDS-staged store | +0.04 | +0.037 | +0.033 to +0.037 | No; LDS store remains slower |
| nontemporal-weights (5440) | M=4096 N=32 K=1280: weights without nt vs with | +0.33 | +0.343 | +0.338 to +0.346 | No; keep nt weights |
| nontemporal-weights (5449) | M=4096 N=32 K=1280: activation loads with nt | +0.63 | +0.663 | +0.661 to +0.670 | No; avoid nt activations |
| nontemporal-weights (5451) | M=4096 N=32 K=1280: other weight-load hints | ±0.004 | -0.003 to 0.000 | -0.004 to +0.001 | No; hints remain negligible |
| Investigated without gain / More weight tiles before kernel-argument wait (6026) | Activation loads before wait, 14-dword preload | +0.00 to +0.20 | +0.003 to +0.196 | +0.002 to +0.197 | No; no preload benefit in these variants |

| Batch | Variant / baseline | Variant µs | Baseline µs | Median Δ µs | Δ range µs |
|---|---|---:|---:|---:|---:|
| t8 | s_nop0 / f1p3csP | 3.414 | 3.435 | -0.021 | -0.022 to -0.021 |
| t9 | u_lds / u_base | 3.453 | 3.417 | +0.037 | +0.033 to +0.037 |
| t9 | u_a1 / u_base | 3.395 | 3.417 | -0.022 | -0.025 to -0.022 |
| t9 | u_vacc / u_base | 3.403 | 3.417 | -0.012 | -0.017 to -0.012 |
| t9 | u_wnt / u_base | 3.759 | 3.417 | +0.343 | +0.338 to +0.346 |
| t10 | x1 / x0 | 3.399 | 3.395 | +0.003 | +0.002 to +0.005 |
| t10 | x2 / x0 | 3.391 | 3.395 | -0.005 | -0.005 to -0.003 |
| t10 | x3 / x0 | 3.531 | 3.395 | +0.136 | +0.135 to +0.136 |
| t10 | x5 / x0 | 3.436 | 3.395 | +0.040 | +0.040 to +0.043 |
| t10 | x6 / x0 | 3.591 | 3.395 | +0.196 | +0.194 to +0.197 |
| t11 | y2 / y0 | 4.058 | 3.395 | +0.663 | +0.661 to +0.670 |
| t11 | y3 / y0 | 3.394 | 3.395 | -0.000 | -0.001 to +0.000 |
| t11 | y4 / y0 | 3.394 | 3.395 | -0.003 | -0.004 to +0.001 |
| t11 | y5 / y0 | 3.394 | 3.395 | -0.001 | -0.001 to +0.001 |
| t11 | y6 / y0 | 3.393 | 3.395 | -0.002 | -0.004 to -0.000 |

The ranges above combine the three paired orders; grouped claims also combine the listed variants. All 12 timing runs were accepted: maximum sampled power 639 W, loaded median SCLK 2190.5–2195 MHz, maximum FlyDSL drift 0.177%, and zero foreign VRAM/GFX growth in accepted timings. The three-copy spread (measured variant plus the two sacrificial copies) ranges from 0.0003 to 0.0038 µs; weight-hint effects at this scale do not establish a useful preference. [measurement-gates-summary.json](results/measurement-gates-summary.json) records the per-run values. Three guard observations were rejected by the activity gate and repeated; the accepted four check, four head-guard and four tail-guard runs all pass. One rejected tail-guard run saw 3.48 GB foreign VRAM. No GPU faults occurred.

The isolated shortened-padding comparison is now an AGPR variant with `s_nop 7` plus the added `s_nop 2`; the first read's predecessor gives 12 scanner wait states. The report's later final VGPR schedule (`s_nop 7` plus `s_nop 3`) is a different implementation. Keep the corrected −0.021 µs isolated result attached to the measured padding variant rather than attributing it to that final instruction sequence. The main-chain and final/leave-one-out records audited by hazmap were already safe for this class and are outside these 12 corrections. x2 was included as requested and is shown in the per-variant table, although its small preload delta was not one of the published claims.

## Provenance

The environment uses immutable image `sha256:df83b29343f4cb320331a20965bac6567fba98970f3f0f4e941f333ba1f27784`, ROCm 7.2.3, FlyDSL 0.4.0 and PyTorch 2.13.0+git733fca1. The directly linked `/opt/rocm` hipBLASLt is TheRock CI develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`, library SHA256 `5a87cb012928af4c2d2e089b860deffb256e825fd9a78004048dfe021cb80fdd`; [environment-audit.json](results/environment-audit.json) verifies the installed payload and full materialized source manifests. AITER revision label `78f416704fa989cc9db3765bcdccc10f89e8afb8`, materialized file-manifest SHA256 `87cc6eb4314861766ab2d7c15d837687c00dfdf31913167cdfeca31b3598f72d`; vLLM revision label `ef674770b017ce5e59f358e7472fc785aeb329c1`, manifest `4f087956d58b1ae9d48fabb05d6b4f9765b61e0619dcf50428e2b2123c19dddc`; benchmark materialized tree includes the archived working-tree edits, manifest `fcc9dd549fcaccd338681ad8e4e28970f3a31366eea93dbb5b9cb3619ee361cf`. These full manifests, rather than revision labels alone, identify the validation sources. [gpu7-current-static.json](results/gpu7-current-static.json) and [gpu7-static.json](results/gpu7-static.json) record the board/firmware/power setup; the performance policy was `auto` and no power/clock setting was changed.
