# s4large2: four-wave LDS scheduling on MI355X

The final is +17.214 µs versus FlyDSL (vLLM config), and -10.277 µs versus the inherited four-wave lean-epilogue + alpha=1 final, in the same paired run set.

Dimensions are hipBLASLt M=25600 weight rows, N=8192 tokens, K=6144. PyTorch computes Y[8192,25600] = X[8192,6144] @ W[25600,6144].T. Physical GPU 7 is 0000:f5:00.0, MI355X gfx950.

## Paired chain

Starting kernel: retain the four-wave MT256×256×128 control and its lean-epilogue + alpha=1 chain. The preceding s4large study checked both eight-wave orientations after those specializations and found them slower. This task extends the retained chain with LDS scheduling hand patches. Tuned is — because the chain starts from the hipBLASLt default.

| Kernel | Produced by | µs | Paired Δ vs previous row µs |
|---|---|---:|---:|
| [hipBLASLt default (`hipb_mm`)](https://github.com/rkayaith/rocm-libraries/blob/ebb089dea74bd02b8e7296a128e975b5d2ccba12/projects/hipblaslt/prototypes/mxfp8-proto/s4large2/kernels/default-8192_6144_25600.disasm) | generated (TensileLite) | 1060.108 | — |
| [Chain base: activation-free re-emission](https://github.com/rkayaith/rocm-libraries/blob/ebb089dea74bd02b8e7296a128e975b5d2ccba12/projects/hipblaslt/prototypes/mxfp8-proto/s4large2/transfer/prototypes/round8/casefix/kernels/largen2/generated/regen4-dtl-fixed.s) | generated (TensileLite) | 1036.805 | -24.295 |
| [lean-epilogue](https://github.com/rkayaith/rocm-libraries/blob/ebb089dea74bd02b8e7296a128e975b5d2ccba12/projects/hipblaslt/prototypes/mxfp8-proto/s4large2/transfer/prototypes/round8/casefix/kernels/largen2/generated/regen4-dtl-lean-fixed.s) | hand-patched assembly; [lean-epilogue](#lean-epilogue) | 1026.823 | -11.441 |
| [epilogue-trim: alpha=1](https://github.com/rkayaith/rocm-libraries/blob/ebb089dea74bd02b8e7296a128e975b5d2ccba12/projects/hipblaslt/prototypes/mxfp8-proto/s4large2/transfer/prototypes/round8/casefix/kernels/largen2/generated/regen4-dtl-lean-alpha.s) | hand-patched assembly; [epilogue-trim: alpha=1](#epilogue-trim) | 1026.413 | -0.583 |
| [mfma-lds-interleave](https://github.com/rkayaith/rocm-libraries/blob/ebb089dea74bd02b8e7296a128e975b5d2ccba12/projects/hipblaslt/prototypes/mxfp8-proto/s4large2/kernels/mfma-lds-interleave.s) | hand-patched assembly; [mfma-lds-interleave](#mfma-lds-interleave) | 1019.294 | -7.664 |
| [coalesced-lds-reuse](https://github.com/rkayaith/rocm-libraries/blob/ebb089dea74bd02b8e7296a128e975b5d2ccba12/projects/hipblaslt/prototypes/mxfp8-proto/s4large2/kernels/coalesced-lds-reuse.s) | hand-patched assembly; [coalesced-lds-reuse](#coalesced-lds-reuse) | 1026.797 | +7.177 |
| [cross-tile-lds-prefetch](https://github.com/rkayaith/rocm-libraries/blob/ebb089dea74bd02b8e7296a128e975b5d2ccba12/projects/hipblaslt/prototypes/mxfp8-proto/s4large2/kernels/cross-tile-lds-prefetch.s) | hand-patched assembly; [cross-tile-lds-prefetch](#cross-tile-lds-prefetch) | 1018.548 | -10.154 |
| [k-loop-unroll4](https://github.com/rkayaith/rocm-libraries/blob/ebb089dea74bd02b8e7296a128e975b5d2ccba12/projects/hipblaslt/prototypes/mxfp8-proto/s4large2/kernels/k-loop-unroll4.s) | hand-patched assembly; [k-loop-unroll4](#k-loop-unroll4) | 1016.137 | +1.314 |
| [FlyDSL (vLLM config)](https://github.com/rkayaith/rocm-libraries/blob/ebb089dea74bd02b8e7296a128e975b5d2ccba12/projects/hipblaslt/prototypes/mxfp8-proto/s4large2/kernels/disassembly/FlyDSL.disasm) | AITER shipped config | 999.350 | — |

Paired Δ vs FlyDSL: default +61.072 µs; tuned —; final +17.214 µs.

Run-to-run noise: largest spread of paired Δ values 13.926 µs; sacrificial-copy spread 7.629 µs; accepted orders 6. Sampled maximum power 1406.0 W. Every row uses 3 s sustained windows with the last 2 s measured.

| Step | Paired spread vs previous row µs |
|---|---:|
| Chain base: activation-free re-emission | 6.581 |
| lean-epilogue | 12.689 |
| epilogue-trim: alpha=1 | 13.926 |
| mfma-lds-interleave | 6.219 |
| coalesced-lds-reuse | 9.166 |
| cross-tile-lds-prefetch | 11.578 |
| k-loop-unroll4 | 10.622 |

## Lean epilogue

Inherit the exact plain-output specialization with optional beta, bias, scalar A/B scales, scale-alpha-vector and activation disabled. This source uses the allocated betapad alias and the accepted loop path from s4large.

## Epilogue-trim

Inherit the exact alpha=1 specialization, removing packed FP32 identity multiplications without changing the K loop.

## mfma-lds-interleave

Read the packed scales before the remaining current-tile operands. Replace consumer-only full LDS waits with waits derived from the ordered outstanding LDS-read queue: each MFMA waits for its own data and scales and permits newer reads to remain outstanding. Keep full waits before every workgroup reuse barrier. The two-copy loop, MFMA order, DMA order and read multiset remain identical.

## coalesced-lds-reuse

Move A5–A7 current-tile LDS reads into partition 0, before the first overwrite. All current-tile reads can then use one reuse barrier immediately before the first direct-to-LDS refill, replacing the two separate barriers for A0–A4 and A5–A7. The next-tile availability barrier remains. Both operands use direct-to-LDS DMA, so the report’s register-weight decoupled-weight-waits recipe does not apply directly; this patch addresses redundant LDS reuse barriers under the actual retained layout.

## cross-tile-lds-prefetch

Move the next-tile availability wait/barrier from partition 3 to partition 2. At that point exactly eight A and two B current-tile DMAs have issued, so vmcnt(10) waits for every earlier next-tile DMA. Swap the A read offset and spread the next tile’s A0–A3 reads under partition 2 MFMAs, after their final current-tile use in partition 1. Keep next B0–B3 reads in partition 3 until their current-tile consumers finish. The patch needs no additional registers. The coalesced reuse row enables the earlier availability barrier and is retained as a prerequisite even if its isolated paired step is slower.

## k-loop-unroll4

Emit four K-tile copies per backedge. Under the explicit K6144/DU128=48, nosk=1 invocation contract, the main loop executes 46 tiles: odd-copy exits cannot fire, and only the first pair of the four-copy body can reach the two-tile no-load remainder. Remove those impossible exit checks and keep the exact final two-copy path. This specialization preserves all MFMA and DMA operations in order.

## Static evidence

Resolved instructions per wave per DU128 tile; the generated body covers two tiles, the new unrolled final covers four, and FlyDSL averages 46 interior fully unrolled tiles. These are static counts, not measured stall cycles. Exact ranges and disassemblies are in [static-tiles.json](results/static-tiles.json).

| Kernel | Instructions/tile | MFMAs/tile | Waits/tile | Full LDS waits/tile | Partial LDS waits/tile | Barriers/tile | LDS reads/tile | LDS bytes/lane/tile | Buffer loads/tile |
|---|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| four_wave_final | 165.00 | 64 | 7.00 | 6.00 | 0.00 | 3.00 | 36.00 | 528.00 | 17.00 |
| mfma_lds_interleave | 162.00 | 64 | 4.00 | 2.00 | 1.00 | 3.00 | 36.00 | 528.00 | 17.00 |
| coalesced_lds_reuse | 160.00 | 64 | 3.00 | 1.00 | 1.00 | 2.00 | 36.00 | 528.00 | 17.00 |
| cross_tile_lds_prefetch | 160.00 | 64 | 3.00 | 1.00 | 1.00 | 2.00 | 36.00 | 528.00 | 17.00 |
| k_loop_unroll4 | 158.75 | 64 | 3.00 | 1.00 | 1.00 | 2.00 | 36.00 | 528.00 | 17.00 |
| FlyDSL | 122.28 | 32 | 12.00 | 3.00 | 7.00 | 8.00 | 36.00 | 396.00 | 8.70 |

| Kernel | Used VGPRs | AGPR span | LDS bytes | HIP max blocks/CU | HIP max waves/CU |
|---|---:|---:|---:|---:|---:|
| four_wave_final | 249 | 256 | 147456 | 1 | 4 |
| mfma_lds_interleave | 249 | 256 | 147456 | 1 | 4 |
| coalesced_lds_reuse | 249 | 256 | 147456 | 1 | 4 |
| cross_tile_lds_prefetch | 249 | 256 | 147456 | 1 | 4 |
| k_loop_unroll4 | 249 | 256 | 147456 | 1 | 4 |
| FlyDSL | 256 | 0 | 147456 | 1 | 8 |

Matched sustained median clock: inherited final 2016.6 MHz, new final 1990.8 MHz, FlyDSL 1744.9 MHz. Counts and clocks describe the measured schedule and resources; neither establishes measured LDS stall cycles.

The final-versus-inherited paired spread is 13.404 µs, compared with the -10.277 µs median paired change. The final is faster in every accepted order, but its median gain is smaller than that spread; the size of the gain is not resolved by this run set.

## Provenance and validation

All rows were recollected in one paired run set on physical GPU 7. Every rotating slot passed strict FP32 validation; every variant passed 20 bitwise repeats, 300 stress launches, wrong-scale negatives and unmapped head/tail guards. Full rotation is at least 400 MiB with distinct X/SX/W/SW pointers. Three orders expand to six when sacrificial-copy spread exceeds 1 µs; all accepted orders pass foreign VRAM/activity and 2% FlyDSL drift gates.

Every hand patch records its immediate parent SHA256, raw SHA256, accepted SHA256, exact diff and hazard padding in [source-lineage.json](specs/source-lineage.json). All new kernels have clean full hazard and VMEM-order scans. The retained source revisions and working-tree differences are explicit: combined generator users/liu-yiqian/subtile-lsu-odd-wavetile@0dc576dd7fc is verified file-by-file; consumer rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c comes from complete CI run 46930039836 / TheRock 38faae63e02b7050279a6897528409631a50b700. Clean AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8 has all 14,841 source hashes verified. Torch is 2.16.0a0+rocm10.3.0a20261127 and FlyDSL 0.4.0; all consumers use /opt/rocm.

GPU-free porting, environment checks, assembly and hazards completed first. The task used a separate owned container, mutable sources, captures and caches; every GPU operation waited for GPU 7 to be idle. The container is stopped; shared immutable resources were preserved.

Exact FlyDSL vLLM config: flydsl_mxfp8_8w_256x256x128_F8_F8_B16_4x4; compiled symbol flydsl_bpreshuffle_mxfp8_8w_256x256x128_F8_F8_B16_4x4_row_wb32x32_k6144.

Reproduce by placing the exact combined generator archive at generator/ (matching specs/generator-source-audit.json), running drivers/port.py locally, uploading this directory to its owned workspace path, then running drivers/start.sh and drivers/run_host.py on the pinned shared environment and drivers/finalize_host.py after the batch. Generator source is identified by its audited archive rather than duplicated in the artifact commit. The machine, image, read-only mounts and task-owned paths are recorded in [RESOURCES.md](RESOURCES.md).
