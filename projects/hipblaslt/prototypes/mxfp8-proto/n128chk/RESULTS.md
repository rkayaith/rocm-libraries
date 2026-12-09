# N128 final regression check

M=1152, N=128, K=5120 are hipBLASLt descriptor dimensions. PyTorch computes Y[128,1152] = X[128,5120] @ W[1152,5120].T. This is a final-only check of splitkkeep 4e29dba8; the chain was not rebuilt.

Aligned scale reads account for the regression. Reverting them with PLR preserved gains 0.488 µs. The current final is +0.438 µs slower than the previous final in this set (spread 0.030 µs).

| Variant | µs | Paired Δ current µs | Δ spread µs | Paired Δ FlyDSL µs |
|---|---:|---:|---:|---:|
| prod | 18.025 | +12.219 | 0.108 | +10.188 |
| [current_final](https://github.com/rkayaith/rocm-libraries/blob/36796d17d9a5d43c5a1265ba5d1b49097fc95f6d/projects/hipblaslt/prototypes/mxfp8-proto/n128chk/kernels/128_5120_1152-current_final.s) | 5.805 | +0.000 | 0.000 | -2.010 |
| [revert_PLR](https://github.com/rkayaith/rocm-libraries/blob/36796d17d9a5d43c5a1265ba5d1b49097fc95f6d/projects/hipblaslt/prototypes/mxfp8-proto/n128chk/kernels/128_5120_1152-revert_PLR.s) | 6.051 | +0.247 | 0.004 | -1.763 |
| [revert_global_read_spreading](https://github.com/rkayaith/rocm-libraries/blob/36796d17d9a5d43c5a1265ba5d1b49097fc95f6d/projects/hipblaslt/prototypes/mxfp8-proto/n128chk/kernels/128_5120_1152-revert_global_read_spreading.s) | 5.803 | +0.002 | 0.003 | -2.011 |
| [revert_aligned_scales](https://github.com/rkayaith/rocm-libraries/blob/36796d17d9a5d43c5a1265ba5d1b49097fc95f6d/projects/hipblaslt/prototypes/mxfp8-proto/n128chk/kernels/128_5120_1152-revert_aligned_scales.s) | 5.313 | -0.488 | 0.006 | -2.503 |
| [restore_copy_issue_order](https://github.com/rkayaith/rocm-libraries/blob/36796d17d9a5d43c5a1265ba5d1b49097fc95f6d/projects/hipblaslt/prototypes/mxfp8-proto/n128chk/kernels/128_5120_1152-restore_copy_issue_order.s) | 5.802 | -0.001 | 0.006 | -2.011 |
| [all_reverted](https://github.com/rkayaith/rocm-libraries/blob/36796d17d9a5d43c5a1265ba5d1b49097fc95f6d/projects/hipblaslt/prototypes/mxfp8-proto/n128chk/kernels/128_5120_1152-all_reverted.s) | 5.369 | -0.440 | 0.024 | -2.455 |
| [previous_final](https://github.com/rkayaith/rocm-libraries/blob/36796d17d9a5d43c5a1265ba5d1b49097fc95f6d/projects/hipblaslt/prototypes/mxfp8-proto/n128chk/kernels/128_5120_1152-previous_final.s) | 5.371 | -0.438 | 0.030 | -2.456 |
| flydsl | 7.815 | +2.010 | 0.040 | +0.000 |

- Proposed final: `revert_aligned_scales` (5.313 µs), -2.503 µs versus FlyDSL and -0.050 µs versus the previous final (spread 0.024 µs). It replaces generator-style aligned b64 scale reads with the previous unaligned b32 byte windows. The aligned address masking and byte reconstruction cost more here. PLR remains enabled; future scale words stay in separate scratch until their tile becomes current.
- PLR is helpful: reverting it costs +0.247 µs with aligned scales. With unaligned scales, PLR changes time by -0.048 µs. These effects interact; individual removal deltas must not be added.
- Global-read spreading and copy-issue-order have no instruction-level effect in this final. Its four split K tiles are filled at entry, with no in-loop global refill. Both controls have exactly the current instruction stream. All-reverted has exactly the previous final bytes.

Run-to-run noise: largest control-vs-current paired spread 0.030 µs; identical-current controls differ by at most 0.007 µs; largest sacrificial-copy difference 0.004 µs.

Validation: every kernel and FlyDSL pass strict FP32 on all 64 slots, 20× determinism, 300 stress launches, wrong-scale negative checks, and unmapped head/tail input guards. Every custom variant is bitwise equal to the current final on every slot. All seven assembly scans have zero hazard sites; no hazard fix was needed. Three paired orders use the same X/W data, 415 MiB custom / 401.602 MiB FlyDSL rotation and standard windows. Peak sampled power 706 W; all activity gates pass with zero foreign VRAM and zero foreign GFX growth.

Sources: generated ancestor 0dc576dd7fc; CI library e20e1a01; AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8; FlyDSL 0.4.0. `/opt/rocm` is the only consumer prefix. Source hashes, per-variant parent and diffs are in [specs/provenance.json](specs/provenance.json), the exact launch/source manifest is [specs/manifest.json](specs/manifest.json), and accepted run files are listed in [results.json](results.json). The pre-existing CI/default-versus-generated-branch build distinction remains explicit. The owned container is stopped.
