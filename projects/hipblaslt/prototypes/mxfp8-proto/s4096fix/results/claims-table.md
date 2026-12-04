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
