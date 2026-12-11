# Native MT16x16 generator chains

Both descriptor shapes meet the +0.020 µs paired hand-final target. Each chain uses seven documented generator hacks, with ActivationFuncCall=false throughout. Coordinator review round 2 uses CPU-only regeneration and preserves all measured kernel bytes. The final source is rebased and autosquashed over mxopt-v6 (ba13835f9d43f6c339ad918965eab516e5103d3b).

| Descriptor M | N | K | Default µs | Tuned µs | Final µs | Hand final µs | Final−hand paired µs | FlyDSL µs | Noise µs |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1152 | 32 | 5120 | 15.632675 | 10.196287 | 5.186109 | 5.176065 | +0.009929 | 5.370225 | 0.040423 |

Source-only candidate: `mxopt-convmt16-squashed 470913effaf4bff24a8d0009b49dab59d39b4b03`. The two subsequent case-study artifact commits change only results, kernels and reproduction files; delivery HEAD is recorded in the workspace STATUS.md. Exact source hashes and the delta from v6 are in drivers/evidence/source-provenance.json and source-v6.diff. A clean commit and the recorded file hashes identify the measured generator.

hipBLASLt descriptor dimensions are M=1152 or 1792, N=32, K=5120. PyTorch computes Y[32,M] = X[32,5120] @ W[M,5120]. The tuned comparator is MT32x32 DU512, one wave, PGR2, StreamK. The chain base is MT16x16 DU1024, one wave, PGR2, PLR1, LSU1, GSU1 DP MultipleBuffer.

## M=1152, N=32, K=5120

| Row / exact generated kernel | Added optimization or parameter | Generated µs | Paired Δ previous µs (%) | Hand µs | Generated−hand paired µs | Paired Δ FlyDSL µs |
|---|---|---:|---:|---:|---:|---:|
| [hipBLASLt default](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/default.disasm) | Plain AITER hipb_mm | 15.632675 | — | — | — | +10.268650 |
| [tuned](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/generated/tuned-plsin1.s) | `MT32x32 DU512 one-wave PGR2 StreamK tuned parameter comparator` | 10.196287 | -5.440752 (-34.81%) | [10.469774](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/hand/32_5120_1152-tuned.s) | -0.273487 | +4.826062 |
| [base](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/generated/base-plsin1.s) | `MT16x16 DU1024 one-wave PGR2 PLR1 LSU1 GSU1 DP MultipleBuffer base` | 7.623639 | -2.572248 (-25.23%) | [7.726555](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/hand/32_5120_1152-base.s) | -0.102130 | +2.253414 |
| [custom_store_epilogue](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/generated/lean_epilogue-plsin1.s) | `custom-store-epilogue.mt16` | 7.074046 | -0.550079 (-7.22%) | [7.095455](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/hand/32_5120_1152-lean_epilogue.s) | -0.021409 | +1.703336 |
| [specialized_prologue](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/generated/specialized_prologue-plsin1.s) | `specialized-prologue.mt16` | 7.000016 | -0.073848 (-1.04%) | [7.022603](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/hand/32_5120_1152-specialized_prologue.s) | -0.022519 | +1.629792 |
| [prologue_trim](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/generated/prologue_trim-plsin1.s) | `prologue-trim.mt16` | 6.572754 | -0.427013 (-6.10%) | [6.591558](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/hand/32_5120_1152-prologue_trim.s) | -0.018555 | +1.202779 |
| [aihpblas5998_preshuffle](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/generated/aihpblas5998_preshuffle-plsin1.s) | `AIHPBLAS-5998-preshuffle.mt16` | 5.756658 | -0.816345 (-12.42%) | [5.772544](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/hand/32_5120_1152-aihpblas5998_preshuffle.s) | -0.015700 | +0.386434 |
| [preshuffle_to_registers](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/generated/preshuffle_to_registers-plsin1.s) | `preshuffle-to-registers.mt16` | 5.724900 | -0.031329 (-0.54%) | [5.739743](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/hand/32_5120_1152-preshuffle_to_registers.s) | -0.016328 | +0.355105 |
| [output_store_hint](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/generated/output_store_hint-plsin1.s) | `NonTemporalD=0` | 5.572370 | -0.151245 (-2.64%) | [5.585627](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/hand/32_5120_1152-output_store_hint.s) | -0.012348 | +0.201145 |
| [kernarg_preload_loads](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/generated/kernarg_preload_loads-plsin1.s) | `kernarg-preload-loads.mt16` | 5.297681 | -0.274576 (-4.93%) | [5.294352](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/hand/32_5120_1152-kernarg_preload_loads.s) | +0.003329 | -0.073430 |
| [copy_issue_order](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/generated/copy_issue_order-plsin1.s) | `copy-issue-order.mt16` | 5.186109 | -0.110686 (-2.09%) | [5.176065](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n32-k5120-mt16x16/kernels/hand/32_5120_1152-old_schedule.s) | +0.009929 | -0.184116 |

Final−default paired Δ -10.446681 µs; final−FlyDSL -0.184116 µs. Final−hand gaps by order: +0.010701, +0.009929, +0.006243 µs. Noise is the largest run-to-run spread among paired row/previous, row/hand and row/FlyDSL comparisons, or the largest identical-copy gap. The latter is 0.006900 µs.

## Native emission and parity evidence

No finished assembly is patched. MxOpts activates native rocisa emitters; exact predicates keep generic implementations available. The new custom-store-epilogue.mt16 hack emits our guarded direct BF16 accumulator lane store where the generator’s PostLoopStoreInNll fused store is unavailable or slower. Historical lean_epilogue row labels and assembly label seeds remain stable to preserve archived kernel filenames and byte identity. All other changes extend existing hacks through `.mt16` variants. NonTemporalD=0 remains a generator parameter. No proposal or unrelated optimization is introduced.

The final preload block, five-tile loop and custom store match the hand disassembly instruction-for-instruction: 51, 468 and 45 instructions respectively, for both shapes. Comparison removes only conditional-branch target addresses; operands and instruction order remain. See drivers/evidence/native-comparison.json and native-*-*.diff. These are static source/disassembly comparisons, not hardware instruction traces.

A measured earlier candidate retained generic scale-span and GSU setup because the prologue-trim hook had been inserted in the batch-pointer dereference routine. Disassembly exposed the missing 12-instruction guarded fixed-span branch after AlphaNonZero. The final hook now emits that documented trim at the correct point and bypasses the generic scalar setup. Complete fresh validation and three-order paired sets establish the final parity numbers above. An ActivationFuncCall=true diagnostic on the earlier candidate changed final latency by only about -0.0011/-0.0023 µs paired; it did not explain the earlier +0.029 µs gap and was excluded from the production source.

Early tuned/base gaps favor the generated kernels because ActivationFuncCall=false differs from the archived hand baseline’s function-call activation dispatch and inherited spacing. Intermediate positive hand gaps are recorded per row; the final copy-issue-order closes them to the parity threshold. The final scheduling row replaces the native PLR/global-read SPREAD instruction schedule with complete operand/scale reads, early activation refill and late weight refill. PrefetchLocalRead remains 1 in the solution; aligned scale reads and selectors remain native. The paired row-8→row-9 deltas in the tables measure that replacement.

## Hack size and hooks

The following physical module LOC and module-call-site counts compare the final tree with mxopt-v6. Call-site counts include predicate and emitter calls separately; full file/line/text entries are in drivers/evidence/hack-metrics.json. Longest-line counts strip leading/trailing whitespace. Existing long hooks are inherited; every added shape/config test uses a named module predicate.

| Hack | Module LOC before→after | Added/removed module lines | Module call sites before→after | Longest hook line before→after | Squashed commit |
|---|---:|---:|---:|---:|---|
| `custom-store-epilogue` | 0→62 | +62/−0 | 0→2 | 0→122 | [8c7306921805](https://github.com/rkayaith/rocm-libraries/commit/8c730692180534e6aff98e6a5a7de540722d6505) |
| `specialized-prologue` | 438→468 | +32/−2 | 11→13 | 112→112 | [e579face3cdc](https://github.com/rkayaith/rocm-libraries/commit/e579face3cdc975f9dbf7f89c40cc6bfd8adc87a) |
| `prologue-trim` | 93→229 | +136/−0 | 5→9 | 99→127 | [74b2e0e037af](https://github.com/rkayaith/rocm-libraries/commit/74b2e0e037af68ce25f8f19ebe2b6d1e33790d2b) |
| `AIHPBLAS-5998-preshuffle` | 116→147 | +32/−1 | 9→11 | 104→104 | [9bde154d56ef](https://github.com/rkayaith/rocm-libraries/commit/9bde154d56ef46b673394541644e1e72a8ebf3a7) |
| `preshuffle-to-registers` | 358→381 | +24/−1 | 35→37 | 152→152 | [0f92c24960ee](https://github.com/rkayaith/rocm-libraries/commit/0f92c24960eec998354d8143f80cb9c9d8c24332) |
| `kernarg-preload-loads` | 284→344 | +60/−0 | 19→24 | 105→105 | [f4958813c58d](https://github.com/rkayaith/rocm-libraries/commit/f4958813c58d335957a71138b83e45166e8f10a6) |
| `copy-issue-order` | 58→74 | +16/−0 | 1→2 | 95→97 | [d6ae4806a46e](https://github.com/rkayaith/rocm-libraries/commit/d6ae4806a46ecf1c35cc699601d4bd8659159019) |

The round-2 CPU cleanup moves the v60 reset instruction into kernarg_preload_loads_mt16_reset_loaded(); MT16_EARLY_WEIGHTS_LOADED_VGPR names its early-weight-loaded flag. The generic enabled(kernel, shortname, exclude_variants=()) selector replaces default_enabled; existing owners explicitly exclude MT16 because the variant installs independent native hooks. The cleanup emits identical kernels and retains the measured timings.

Every common_mt16_* function has two or more hack users. Direct call paths and the hacks that consume the emitted instructions are listed below; activation generation is shared through the loop, not owned by one delivery hack.

| Shared function | Direct call paths | Hack users |
|---|---|---|
| common_mt16_config | custom_store_epilogue_mt16_gate, specialized_prologue_mt16_gate, prologue_trim_mt16_gate, kernarg_preload_loads_mt16_gate, aihpblas_5998_preshuffle_mt16_gate | custom-store-epilogue, specialized-prologue, prologue-trim, kernarg-preload-loads, AIHPBLAS-5998-preshuffle; register/copy paths inherit the preshuffle gate |
| common_mt16_load_activation | common_mt16_loop | AIHPBLAS-5998-preshuffle and preshuffle-to-registers, through their separate loop entry points |
| common_mt16_scales | common_mt16_loop; copy_issue_order_mt16_body | AIHPBLAS-5998-preshuffle, preshuffle-to-registers, copy-issue-order |
| common_mt16_local_read | common_mt16_loop; copy_issue_order_mt16_body | AIHPBLAS-5998-preshuffle, preshuffle-to-registers, copy-issue-order |
| common_mt16_mfma | common_mt16_loop; copy_issue_order_mt16_body | AIHPBLAS-5998-preshuffle, preshuffle-to-registers, copy-issue-order |
| common_mt16_loop | aihpblas_5998_preshuffle_mt16_loop; preshuffle_to_registers_mt16_loop | AIHPBLAS-5998-preshuffle and preshuffle-to-registers; copy-issue-order supplies its guarded schedule inside the register loop |

No common_mt16_* helper has a single hack consumer, so none needs to move to a hack module. Nested issue() is private to the shared loop and only tracks its request ordering.

The largest module extension is prologue-trim (+136 lines): a separate exact MT16 scalar/vector/LDS setup preserves the generic body and makes each native instruction explicit. Shared common code grows by 156 lines for the exact MT16 predicate and fixed five-tile activation/scale/LDS/MFMA/request schedule used by both preshuffled LDS weights and register weights, with final copy scheduling using the same helpers. The seven hack modules add only their own optimization-specific native emission. Import hoisting, shared MT128 predicates and explicit enabled guards from v6 remain. Pyflakes passes the eight changed native modules.

All MT16 variants use the shared common_mt16_config predicate: gfx950, MXFP8 TN BF16 output/FP32 accumulation, descriptor M∈{1152,1792}, N32 K5120, MT16x16 DU1024 one wave PGR2 PLR1 LSU1 DP GSU1 MultipleBuffer, exact direct-to-LDS/global-read widths, aligned scale blocks32 and optional-argument ABI, and ActivationFuncCall=false. Variant predicates add their documented prerequisites. The exact WG map uses raw WG s13 and scratch s58; the native operand bank leases v64..v255 and accumulators at v256.

## Validation and integration

Every one of the 40 generated row/mode kernels passes strict FP32 on every distinct slot, 20 bitwise determinism repeats, 300 stress launches, wrong-scale negative, and head/tail unmapped boundaries for X,SX,W,SW. Strict bound: relative L2 <0.005 and zero elements outside 2^-7·abs(ref)+2^-10·rms(ref). Full validation includes matching hand rows, default and FlyDSL. Both requested PostLoopStoreInNll modes are generated and checked. Tuned accepts/resolves 1 and 0 independently; every MT16 MultipleBuffer row resolves false for both requests and has identical source bytes. This ineligibility is inherited, as recorded in plsinkeep3.

The disassembly hazard scan covers all 40 kernels. New native loop hits are zero; remaining patterns are inherited generic fallback/tail patterns. The only renamed stock hit is GSUC_TL v_readfirstlane after the generic exec-producing sequence, with the same normalized stock opcode/required-wait signature. See drivers/evidence/final-hazards.json. No emitted assembly fixer is used.

All 40 cumulative parameter-only rows with MxOpts=[] match a direct mxopt-v6 source baseline, including NonTemporalD=0 and both requested modes. All 192 accepted kernels across m4096-n32-k1280, m8192-n32-k1280, m4096-n128-k1280, m5120-n32-k2048 and m25600-n32-k6144 regenerate byte-identically from the squashed source. Thus affected_chains=[] and no accepted chain needs retiming. Seven individual squashed hack prefixes reproduce all eligible rows (12,16,16,16,16,36,40 kernels). The prefix sources are exported from those exact commits. GENCONTRACT mechanical check passes; see drivers/evidence/gencheck.log.

## Measurement and environment

One complete set per shape times all ten generated rows, all ten exact matching hand rows, default, FlyDSL and two sacrificial identical copies in each of three rotated processes. Each process uses four alternating passes, 30 samples, five HIP graph replays/sample, 2·S calls/replay and five warmup replays. Both sides read identical underlying bytes with layout conversions done once outside the call; activation quantization is outside every timed call. One GEMM kernel per call; default per-call workspace/counter reset remains inside its wrapper. Host dispatch and heuristic cost are excluded for all sides.

M1152 uses 70 slots (421.094 MiB native rotation; 405.414 MiB FlyDSL); M1792 uses 45 slots (rotation above 400 MiB). All three orders pass idle/foreign-VRAM/foreign-GFX-growth gates on physical GPU4. Maximum sampled power is 1152: 598 W of 1400 W, below the 1330 W sustained-window trigger. Exact accepted/rejected attempts and telemetry are retained with the paired JSON records.

Host smci355-ccs-aus-n15-17.cs-aus.dcgpu, physical GPU4 / BDF0000:85:00.0. Shared image sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8; immutable ROCm CI46930039836 at /opt/rocm. ROCm10.3.0.dev0; rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c; TheRock38faae63e02b7050279a6897528409631a50b700; torch2.16.0a0+rocm10.3.0a20261127; clean AITER78f416704fa989cc9db3765bcdccc10f89e8afb8; FlyDSL0.4.0. Mapped hipBLASLt /opt/rocm/lib/libhipblaslt.so.1.5 SHA2565a87cb012928af4c2d2e089b860deffb256e825fd9a78004048dfe021cb80fdd; installed-manifest SHA2563194bf2ce49d773db3b1f414ac2cd7214f6aec4913cca535726b1a012dd09aa7. Default code-object hashes and selected disassembly are archived. No CPATH, AITER_HIPBLASLT_PATH or HIPBLASLT_TENSILE_LIBPATH is set.

Hand reference is local finalchk1 brief revision b0fea2c2; the report’s published assembly links point to archival aef144277284f718f04b1896673d52af7802cc76. Exact comparator sources and SHA256 are frozen here. Historical finalchk1 medians 5.195/5.274 µs are context; parity uses the current matching same-process hand measurements.

Reproduction staging is documented in drivers/REPRODUCE.md. The task-owned container is stopped and retained; shared image, ROCm prefix and other agents’ resources remain available. No pushes or foreign process signals were performed.
