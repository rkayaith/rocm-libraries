# s4large: eight-wave MT256×256×128 on MI355X

Neither eight-wave orientation beats the retained four-wave final. The 2×4 alpha-specialized kernel is +39.357 µs slower and the 4×2 kernel is +67.851 µs slower. The four-wave final remains +23.176 µs behind FlyDSL (vLLM config).

Dimensions are hipBLASLt M=25600 weight rows, N=8192 tokens, K=6144; PyTorch computes Y[8192,25600] = X[8192,6144] @ W[25600,6144].T. All measurements use physical GPU 7, 0000:f5:00.0, MI355X gfx950.

## Paired chain

Starting kernel: retain the current generated four-wave MT256×256×128 because both eight-wave layouts are slower after the same lean-epilogue and alpha=1 specializations. The tuned cell is — because this chain starts from the hipBLASLt default; the regenerated four-wave control is an explicit comparison below.

| Kernel | Produced by | µs | Paired Δ vs previous row µs |
|---|---|---:|---:|
| [hipBLASLt default (`hipb_mm`)](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/kernels/default-8192_6144_25600.disasm) | generated (TensileLite) | 1064.448 | — |
| [Chain base: activation-free re-emission](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/transfer/prototypes/round8/casefix/kernels/largen2/generated/regen4-dtl-fixed.s) | generated (TensileLite) | 1040.535 | -22.775 |
| [lean-epilogue](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/transfer/prototypes/round8/casefix/kernels/largen2/generated/regen4-dtl-lean-fixed.s) | hand-patched assembly; [lean-epilogue](#lean-epilogue) | 1029.516 | -11.188 |
| [epilogue-trim: alpha=1](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/transfer/prototypes/round8/casefix/kernels/largen2/generated/regen4-dtl-lean-alpha.s) | hand-patched assembly; [epilogue-trim](#epilogue-trim) | 1024.946 | -5.127 |
| [FlyDSL (vLLM config)](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/kernels/disassembly/FlyDSL.disasm) | AITER shipped config | 1002.502 | — |

Paired Δ vs FlyDSL: default +61.909 µs; tuned —; final +23.176 µs.

Run-to-run noise: largest spread of paired Δ values 20.494 µs; sacrificial-copy spread 4.376 µs; accepted orders 6. Sampled maximum power 1405.0 W; all rows use 3 s sustained windows and the last 2 s.

## Generated controls and eight-wave outcomes

| Wave group / stage | µs | Paired Δ vs retained final µs | Paired Δ vs FlyDSL µs |
|---|---:|---:|---:|
| [2x2 / base_fixed](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/kernels/big/generated/w2x2-base-fixed.s) | 1036.575 | +11.596 | +34.116 |
| [2x2 / lean_fixed](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/kernels/big/generated/w2x2-lean-fixed.s) | 1023.924 | -0.823 | +21.699 |
| [2x2 / alpha](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/kernels/big/generated/w2x2-alpha.s) | 1022.233 | -2.537 | +20.651 |
| [2x4 / base_fixed](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/kernels/big/generated/w2x4-base-fixed.s) | 1069.704 | +43.775 | +66.733 |
| [2x4 / lean_fixed](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/kernels/big/generated/w2x4-lean-fixed.s) | 1066.123 | +42.113 | +63.124 |
| [2x4 / alpha](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/kernels/big/generated/w2x4-alpha.s) | 1063.932 | +39.357 | +62.932 |
| [4x2 / base_fixed](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/kernels/big/generated/w4x2-base-fixed.s) | 1093.939 | +69.451 | +91.504 |
| [4x2 / lean_fixed](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/kernels/big/generated/w4x2-lean-fixed.s) | 1092.967 | +68.580 | +91.174 |
| [4x2 / alpha](https://github.com/rkayaith/rocm-libraries/blob/14345739bda41fcf027bd4468a49f282558309d2/projects/hipblaslt/prototypes/mxfp8-proto/s4large/kernels/big/generated/w4x2-alpha.s) | 1092.356 | +67.851 | +89.817 |

The regenerated four-wave alpha control is -2.537 µs relative to the retained final, within its 7.889 µs paired spread. Neither eight-wave orientation is within noise: their final-versus-current paired spreads are 11.444 µs and 12.858 µs respectively. The current chain remains the retained result.

## Lean epilogue

Generate the same K loop with beta, bias, scalar A/B scales, scale-alpha-vector and activation disabled for this plain BF16-output invocation. Preserve the StreamK argument layout with the allocated betapad alias; generated control and specialized sources are separate recorded emissions.

## Epilogue trim

Remove packed FP32 multiplications by identity alpha under the alpha=1 invocation contract, then reassemble and scan hazards. The K loop, workgroup mapping and operand layout stay identical to the preceding lean-epilogue row.

## Static evidence

See [static-tiles.json](results/static-tiles.json), [static-counts.json](results/static-counts.json), [occupancy.json](results/occupancy.json) and exact disassemblies under kernels/disassembly. Counts are resolved instructions per wave per DU128 K tile; the generated repeating body contains two tiles, while FlyDSL is fully unrolled and its 46 interior tiles are averaged. These are static counts and HIP occupancy limits, not measured stall cycles.

| Kernel | Instructions/tile | MFMAs/tile | Waits/tile | Barriers/tile | LDS reads/tile | LDS read bytes/lane/tile | Buffer loads/tile |
|---|---:|---:|---:|---:|---:|---:|---:|
| four_wave_final | 165.00 | 64 | 7.00 | 3.00 | 36.00 | 528.00 | 17.00 |
| eight_wave_2x4 | 108.00 | 32 | 7.00 | 3.00 | 27.00 | 396.00 | 9.00 |
| eight_wave_4x2 | 109.00 | 32 | 7.00 | 3.00 | 27.00 | 396.00 | 9.00 |
| FlyDSL | 122.28 | 32 | 12.00 | 8.00 | 36.00 | 396.00 | 8.70 |

| Kernel | Used VGPRs / AGPR allocation per wave | LDS bytes | HIP max blocks/CU | HIP max waves/CU |
|---|---|---:|---:|---:|
| four_wave_final | 249 / 256 | 147456 | 1 | 4 |
| wave_2x2 | 249 / 256 | 147456 | 1 | 4 |
| wave_2x4 | 128 / 128 | 163840 | 1 | 8 |
| wave_4x2 | 128 / 128 | 163840 | 1 | 8 |
| FlyDSL | 256 / 0 | 147456 | 1 | 8 |

The eight-wave layouts do the same total 256 MFMAs per workgroup per K tile as the four-wave final, but their aggregate lane LDS reads rise from 135,168 to 202,752 bytes per workgroup per tile (+50%), and wave instruction issues rise from 660 to 864/872 (+30.9%/+32.1%). Their LDS allocation rises from 147,456 to 163,840 bytes. The HIP query limits every kernel to one resident workgroup per CU. The eight-wave layouts halve the per-wave AGPR allocation but add no resident output tile. The retained four-wave kernel uses 249 VGPRs plus a 256-AGPR span, the eight-wave kernels use 128 VGPRs plus 128 AGPRs, and FlyDSL uses 256 VGPRs with no AGPR span. FlyDSL metadata records four spilled VGPRs and 20 private bytes; all generated kernels have zero private bytes.

Against FlyDSL, both eight-wave generated layouts have 32 MFMAs and 396 LDS-read bytes per lane per K tile, so neither extra MFMA work nor greater operand LDS-read volume explains their gap. The generated bodies use six full lgkmcnt(0) waits per tile and no partial lgkmcnt waits; FlyDSL averages three full and seven partial LDS waits. FlyDSL emits all 48 K tiles as straight-line code and schedules partial waits among MFMA groups, whereas our two-copy rolled loop drains LDS repeatedly. FlyDSL has more static waits/barriers overall; counting those instructions without distinguishing drain versus partial waits would reverse the useful interpretation. The retained four-wave kernel also uses six full LDS waits and twice as many accumulators/MFMAs per wave. Static evidence points to scheduling and workgroup residency constraints; it does not measure stalls or isolate one causal bottleneck.

At the sustained 1400 W cap, matched per-variant median clocks are 2014.2 MHz for the retained final, 1958.8 MHz for 2×4, 2053.2 MHz for 4×2, and 1747.8 MHz for FlyDSL. All reach the cap; the static schedule/resource observations are evaluated with these matched sustained timings, not with short uncapped windows.

## Provenance and validation

The brief’s approximately 36 µs gap came from physical GPU 6. This task recollects the entire comparison on physical GPU 7; the reported deltas are all paired on that GPU.

The pinned combined generator is users/liu-yiqian/subtile-lsu-odd-wavetile@0dc576dd7fc, audited against its exact source snapshot. Both eight-wave orientations and the four-wave control were generated independently for this task. Generic and lean epilogues are separate emissions; the alpha=1 patch follows the lean emission. Every new row records its immediate parent SHA256 and textual diff in [source-lineage.json](specs/source-lineage.json); the raw generator configs and states are retained. The lean StreamK alias correction uses the allocated sgprBetapad, followed by the full hazard scanner. No row is substituted silently.

The complete ROCm 10.3.0.dev0 prefix from CI 46930039836 / TheRock 38faae63e02b7050279a6897528409631a50b700 was verified file-by-file. The CI rocm-libraries revision is e20e1a01de21200e6f926f13deddd8243dcd2d6c. TheRock torch is 2.16.0a0+rocm10.3.0a20261127; AITER is clean 78f416704fa989cc9db3765bcdccc10f89e8afb8, all 14,841 reference files verified; FlyDSL 0.4.0. Consumers use /opt/rocm. Exact generator, environment, kernel hashes and working-tree differences are retained in JSON audits.

All 12 accepted assembly variants and the default/FlyDSL rows passed strict FP32 checks for every rotating slot, 20 bitwise repeats, 300 stress launches, wrong-scale negatives and unmapped head/tail guards. Full rotation covers at least 400 MiB per variant, with distinct X/SX/W/SW pointers. Every new source has clean hazard and VMEM-order scans; the shipped default is captured unchanged. Three paired orders expand to six when sacrificial spread exceeds 1 µs. Foreign VRAM/activity and 2% FlyDSL drift gates accepted every reported order. GPU-free generation and validation preparation completed before GPU work; each workload waited for GPU 7 to be idle.

The automatically enabled PostLoopStoreInNll path in the initial four-wave lean emission faulted during tail validation, before timing. Its exact emission and failed log remain under kernels/rejected-auto-postloop and results/rejected. The timed four-wave control explicitly sets PostLoopStoreInNll=false; both eight-wave layouts automatically disable that path and retain their original generated loop. This exception is recorded rather than silently substituting a kernel.

Exact FlyDSL vLLM config: `flydsl_mxfp8_8w_256x256x128_F8_F8_B16_4x4`; compiled symbol `flydsl_bpreshuffle_mxfp8_8w_256x256x128_F8_F8_B16_4x4_row_wb32x32_k6144`.

Reproduction: create the owned container with drivers/start.sh after uploading this directory and a clean Git archive of generator revision 0dc576dd7fc at generator/; drivers/build_large.sh generates the accepted controls (with the explicit four-wave override). Run drivers/run_host.py for full gated validation and sustained paired orders, drivers/lineage.py in the owned container for source diffs, then drivers/finalize_host.py for static evidence, occupancy and container shutdown. A complete pinned shared environment is required as recorded in ENV_READY.md.

The task-owned container is stopped; shared immutable assets and other agents’ resources were preserved.
