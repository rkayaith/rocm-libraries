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
