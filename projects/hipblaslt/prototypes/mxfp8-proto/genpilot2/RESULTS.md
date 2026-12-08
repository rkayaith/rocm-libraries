# genpilot2: emission-level generator prototype

**BLOCKED: Phase 1 performance acceptance fails.** All four cumulative flags regenerate and assemble under both `PostLoopStoreInNll` settings and pass the numerical checks. The PLSIN1 final is 5.576 µs, versus 3.611 µs for the corresponding rb4 kernarg row and 3.496 µs for FlyDSL. The paired gaps are +1.962 µs and +2.077 µs. Phase 2 remains gated by the brief.

The generated Phase 1 prefix starts from the branch baseline. The rb4 corresponding rows already contain earlier preshuffle, DTV, ring and prologue work, so these are different cumulative prefixes. Kernarg preload additionally hoists the first plain-A tile into the normal two-slot LDS flow; rb4 hoists three preshuffled tiles into its three-slot ring. This is a partial port of that optimization. These differences explain why the required assembly parity is not established; no timing agreement is claimed.

## Source and environment

The [revert](https://github.com/rkayaith/rocm-libraries/commit/d59432cb27711e54238586c8cd7ad1c445fbb4c6) is the first task commit and deletes `GenPilot.py`, its finished-source hook and every `GenHack*` parameter. Four separate `mxfp8 gen: <optimization>` commits follow. Their changes emit rocisa instructions and Modules in the normal writer flow, use named or pooled registers and label helpers, and carry default-off Solution flags with explicit config rejection. No source-text replacement or hash matching is used by these optimizations; external drivers hash generated files only for audit.

Final generator source is [6f5d8bd75b](https://github.com/rkayaith/rocm-libraries/commit/6f5d8bd75b7891fc3424875ff2c5ca85944ce5a0), on `rkayaith/mxfp8-proto` with merged generator `0dc576dd7fcbe34f99044e09748805557abd2e05`. Source was rebased on remote `0e04af33f9` before push. [Provenance](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/source-provenance.json) records all changed line ranges and an empty tracked working-tree diff. All 958 Python files in the remote generator package match the final checkout; three untracked Python cache files are excluded from the source archive. [Exact source changes](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/source-changes.patch) and [generation hashes/parents](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/results/generation.json) identify the tested source, including working-tree differences.

The pre-existing unrelated `GenOverheadHook` remains in the branch and was explicitly disabled with `GENOVERHEAD_FASTPATH=0` before imports. All flags off produce the unmodified branch PLSIN1 source SHA256 `5c0c2e1582d9f6995baafa10a59466abd8e57267a4805f86fb8cff594cb5fdba`. PLSIN0 has its own baseline hash in the generation ledger. Assembly and diff artifacts preserve generator whitespace byte for byte.

Host `smci355-ccs-aus-n15-17.cs-aus.dcgpu`, physical GPU 7 only, BDF `0000:f5:00.0`, logical HIP GPU 0. Reused immutable image `sha256:04d8773313bfc2661b799a554a024c67d0109964c7cddc2fc3bb5fc4f7e5fcb8`; ROCm 10.3 CI run 46930039836, TheRock `38faae63e02b7050279a6897528409631a50b700`, Torch 2.16 ROCm 10.3, clean AITER `78f416704fa989cc9db3765bcdccc10f89e8afb8`, FlyDSL 0.4.0. `/opt/rocm` is the sole consumer prefix. The smoke log confirms the mapped library and strict AITER/FlyDSL checks. The task-owned container is stopped and verified `exited`; root available bytes were 380511858688, above the 50 GiB floor.

hipBLASLt descriptor dimensions are **M=4096, N=32, K=1280**. PyTorch operands are X `[32,1280]`, W `[4096,1280]`, Y `[32,4096]`. The host keeps its current plain/preshuffled operand layouts and launch ABI; generated rows use plain operands, grid 128, block 128, info0=0, info1=`0x40010001`.

## Cumulative generated chain

Each row links its exact timed PLSIN1 source. Δ values are medians of paired differences in the same three orders, rather than differences between separate measurement sets.

| Row | Time (µs) | Paired Δ vs preceding row (µs) | Paired Δ vs FlyDSL (µs) |
| --- | ---: | ---: | ---: |
| [hipBLASLt default (`hipb_mm`)](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/kernels/default/32_1280_4096.disasm) | 8.592 | — | +5.097 |
| [Branch tuned baseline](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/kernels/tuned-plsin1.s) | 5.968 | -2.624 | +2.473 |
| [output-store-hint](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/kernels/stores-plsin1.s) | 5.944 | -0.024 | +2.446 |
| [epilogue-trim](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/kernels/epilogue-plsin1.s) | 5.942 | -0.001 | +2.446 |
| [lean-epilogue](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/kernels/lean-plsin1.s) | 5.883 | -0.062 | +2.384 |
| [kernarg-preload-loads](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/kernels/kernarg-plsin1.s) | 5.576 | -0.307 | +2.077 |
| FlyDSL vLLM config | 3.496 | — | 0.000 |

The comparator uses plain AITER and the shipped vLLM config table; the timing record verifies identical X/W bytes against the bound fixture. Each order has 80 distinct X/SX/W/SW pointers and at least 403.613 MiB full rotation. Standard windows were used: sampled power was at most 601 W, below the 1330 W sustained-window threshold. Every activity gate passed with zero foreign VRAM and zero foreign compute growth; FlyDSL drift was at most 0.0021. Sacrificial copies bracket the default row.

Run-to-run noise: the largest range of paired row-minus-FlyDSL differences among the measured generated and assembly rows was 0.016 µs. The corresponding final assembly gap spans [1.960, 1.969] µs across orders. These intervals do not support within-noise parity.

## Corresponding rb4 rows

| Optimization | Generated time (µs) | rb4 time (µs) | Generated paired Δ vs previous generated row (µs) | rb4 paired Δ vs its immediate parent (µs) | Generated paired Δ vs rb4 (µs) |
| --- | ---: | ---: | ---: | ---: | ---: |
| output-store-hint | 5.944 | [3.482](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/reference/32_1280_4096-stores.s) | -0.024 | -0.075 | +2.461 |
| epilogue-trim | 5.942 | [3.418](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/reference/32_1280_4096-epilogue.s) | -0.001 | -0.063 | +2.524 |
| lean-epilogue | 5.883 | [5.118](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/reference/32_1280_4096-lean.s) | -0.062 | -0.419 | +0.762 |
| kernarg-preload-loads | 5.576 | [3.611](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/reference/32_1280_4096-kernarg.s) | -0.307 | -0.204 | +1.962 |

The rb4 immediate parents are scales for output-store-hint, stores for epilogue-trim, DTV for lean-epilogue, and preload for kernarg-preload-loads. Those parent rows were timed in this same run set. Full order medians, paired ranges and raw measurements are in [results.json](results.json) and the three immutable [r1](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/results/genpilot2-32_1280_4096-std-r1.json), [r2](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/results/genpilot2-32_1280_4096-std-r2.json), [r3](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/results/genpilot2-32_1280_4096-std-r3.json) records.

## Emission points, gates and static differences

Common exact-config gate: gfx950; Assembly/UseSubtileImpl; MI16x16x128, MIWaveTile=[1,2], MIWaveGroup=[2,1], MT32x32x256; DepthU=256, PGR2, LSU1, wave64; StaticGrid StreamK, GSU0; F8 -> BF16 with FP32 accumulation; TN; MXBlockA/B=32; NonTemporalD=4, StoreVectorWidth=4, StoreRemapVectorWidth=0; scalar ScaleAB, SAV1, Bias1, UseBeta and SupportUserArgs. Flag-on mismatches reject the Solution with a clear reason; the driver checks rejection independently for each flag at DepthU128.

### output-store-hint

[1140591344](https://github.com/rkayaith/rocm-libraries/commit/1140591344eaca6954105bf5827ab20f386357bf), flag `Mxfp8GenOutputStoreHint` default false; about 4 minutes of generator work, with validation shared across the batch.

KernelWriterAssembly.outputStoreNonTemporal is called by normal buffer/remap store emission and GlobalWriteBatch._epilogueNtd, covering the fused-NLL and post-loop D stores.

No additional config restrictions.

Changed files and representative changed lines: [GlobalParameters.py:773](https://github.com/rkayaith/rocm-libraries/blob/1140591344eaca6954105bf5827ab20f386357bf/projects/hipblaslt/tensilelite/tensilelite/Common/GlobalParameters.py#L773), [ValidParameters.py:298](https://github.com/rkayaith/rocm-libraries/blob/1140591344eaca6954105bf5827ab20f386357bf/projects/hipblaslt/tensilelite/tensilelite/Common/ValidParameters.py#L298), [GlobalWriteBatch.py:4687](https://github.com/rkayaith/rocm-libraries/blob/1140591344eaca6954105bf5827ab20f386357bf/projects/hipblaslt/tensilelite/tensilelite/Components/GlobalWriteBatch.py#L4687), [KernelWriterAssembly.py:23442](https://github.com/rkayaith/rocm-libraries/blob/1140591344eaca6954105bf5827ab20f386357bf/projects/hipblaslt/tensilelite/tensilelite/KernelWriterAssembly.py#L23442), [Naming.py:234](https://github.com/rkayaith/rocm-libraries/blob/1140591344eaca6954105bf5827ab20f386357bf/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Naming.py#L234), [Solution.py:2808](https://github.com/rkayaith/rocm-libraries/blob/1140591344eaca6954105bf5827ab20f386357bf/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Solution.py#L2808).

Static difference: D buffer stores use the normal output hint instead of nt, in fused and post-loop paths. No workspace hint is changed. The branch loop and inherited hazard-site count stay the same.

### epilogue-trim

[0835896e85](https://github.com/rkayaith/rocm-libraries/commit/0835896e85d8e35155d863f6ec2c2b00c77a2b0c), flag `Mxfp8GenEpilogueTrim` default false; about 7 minutes of generator work, with validation shared across the batch.

GlobalWriteBatch._applyAlpha emits a label-managed branch around alpha multiplication when the already-folded scalar alpha is exactly 1.0; Solution enables MIArchVgpr, the subtile allocator allocates D from the real VGPR pool, and buildSubtileFusedStore binds ValuC to the live D tile base.

No additional config restrictions.

Changed files and representative changed lines: [GlobalParameters.py:775](https://github.com/rkayaith/rocm-libraries/blob/0835896e85d8e35155d863f6ec2c2b00c77a2b0c/projects/hipblaslt/tensilelite/tensilelite/Common/GlobalParameters.py#L775), [ValidParameters.py:298](https://github.com/rkayaith/rocm-libraries/blob/0835896e85d8e35155d863f6ec2c2b00c77a2b0c/projects/hipblaslt/tensilelite/tensilelite/Common/ValidParameters.py#L298), [GlobalWriteBatch.py:6144](https://github.com/rkayaith/rocm-libraries/blob/0835896e85d8e35155d863f6ec2c2b00c77a2b0c/projects/hipblaslt/tensilelite/tensilelite/Components/GlobalWriteBatch.py#L6144), [Kernel.py:877](https://github.com/rkayaith/rocm-libraries/blob/0835896e85d8e35155d863f6ec2c2b00c77a2b0c/projects/hipblaslt/tensilelite/tensilelite/Components/Subtile/Kernel.py#L877), [KernelWriterAssembly.py:18765](https://github.com/rkayaith/rocm-libraries/blob/0835896e85d8e35155d863f6ec2c2b00c77a2b0c/projects/hipblaslt/tensilelite/tensilelite/KernelWriterAssembly.py#L18765), [Naming.py:234](https://github.com/rkayaith/rocm-libraries/blob/0835896e85d8e35155d863f6ec2c2b00c77a2b0c/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Naming.py#L234), [Solution.py:8296](https://github.com/rkayaith/rocm-libraries/blob/0835896e85d8e35155d863f6ec2c2b00c77a2b0c/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Solution.py#L8296).

Static difference: the alpha-one arm skips a multiply, while other alpha values retain the normal operation. D accumulators move to the allocator’s actual VGPR tile assignment. Before acceptance, this exposed two bugs: the legacy allocator still allocated AGPR indices under MIArchVgpr, and the fused store used the temporary ValuC window instead of the live D base. Both corrections are included in this optimization commit.

### lean-epilogue

[33df4a9f89](https://github.com/rkayaith/rocm-libraries/commit/33df4a9f89b8f6183b886e8b5dd06cc04a2c3373), flag `Mxfp8GenLeanEpilogue` default false; about 9 minutes of generator work, with validation shared across the batch.

KernelWriterAssembly.emitMxfp8LeanEpilogue emits the whole 32x32 BF16 tile using the live D tile mappings and pooled registers. buildSubtileFusedStore calls it at the terminal NLL; KernelWriter calls it after endSummation and the PLSIN dedup guard. LogicalScheduler omits the unused NGLL coordinate hoist for this arm.

ActivationType must normalize to none. Runtime whole-tile guards require descriptor 4096/32/1280, internal ArgType, beta0, null SAV/bias, no tail and full StreamK ownership.

Changed files and representative changed lines: [GlobalParameters.py:777](https://github.com/rkayaith/rocm-libraries/blob/33df4a9f89b8f6183b886e8b5dd06cc04a2c3373/projects/hipblaslt/tensilelite/tensilelite/Common/GlobalParameters.py#L777), [ValidParameters.py:298](https://github.com/rkayaith/rocm-libraries/blob/33df4a9f89b8f6183b886e8b5dd06cc04a2c3373/projects/hipblaslt/tensilelite/tensilelite/Common/ValidParameters.py#L298), [LogicalScheduler.py:5717](https://github.com/rkayaith/rocm-libraries/blob/33df4a9f89b8f6183b886e8b5dd06cc04a2c3373/projects/hipblaslt/tensilelite/tensilelite/Components/Subtile/LogicalScheduler.py#L5717), [KernelWriter.py:5975](https://github.com/rkayaith/rocm-libraries/blob/33df4a9f89b8f6183b886e8b5dd06cc04a2c3373/projects/hipblaslt/tensilelite/tensilelite/KernelWriter.py#L5975), [KernelWriterAssembly.py:20745](https://github.com/rkayaith/rocm-libraries/blob/33df4a9f89b8f6183b886e8b5dd06cc04a2c3373/projects/hipblaslt/tensilelite/tensilelite/KernelWriterAssembly.py#L20745), [Naming.py:234](https://github.com/rkayaith/rocm-libraries/blob/33df4a9f89b8f6183b886e8b5dd06cc04a2c3373/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Naming.py#L234), [Solution.py:2829](https://github.com/rkayaith/rocm-libraries/blob/33df4a9f89b8f6183b886e8b5dd06cc04a2c3373/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Solution.py#L2829).

Static difference: the eligible fast arm emits compact coordinate arithmetic, reads the two live D tiles, folds scalar scales/alpha, preserves the stock +0 add, packs eight FP32 values to BF16 and emits two B64 stores. It retains a guarded normal post-loop fallback and avoids unused NGLL coordinate leases. It does not port rb4’s earlier DTV or preshuffled ring.

### kernarg-preload-loads

[6f5d8bd75b](https://github.com/rkayaith/rocm-libraries/commit/6f5d8bd75b7891fc3424875ff2c5ca85944ce5a0), flag `Mxfp8GenKernargPreloadLoads` default false; about 8 minutes of generator work, with validation shared across the batch.

defineAndResources emits the first plain-A DepthU tile after copying preloaded A/shape words and while the deferred SMEM argument loads are outstanding. InstructionEmitter.emit_gr uses the named Mxfp8EarlyA flag to consume that tile once in the preloop; LogicalScheduler releases the flag after populating the preloop.

PreloadKernArgs, DirectToLdsA, no DirectToVgprA or SourceSwap, GRVWA16, NonTemporalA4, StaggerU0 and WGM1. Dispatch predicates assert sizes [4096,32,1,1280] and A strides [1,1280]. Runtime guards also require one internal gemm, header/numWG, raw workgroup bounds and no batch offset.

Changed files and representative changed lines: [GlobalParameters.py:779](https://github.com/rkayaith/rocm-libraries/blob/6f5d8bd75b7891fc3424875ff2c5ca85944ce5a0/projects/hipblaslt/tensilelite/tensilelite/Common/GlobalParameters.py#L779), [ValidParameters.py:298](https://github.com/rkayaith/rocm-libraries/blob/6f5d8bd75b7891fc3424875ff2c5ca85944ce5a0/projects/hipblaslt/tensilelite/tensilelite/Common/ValidParameters.py#L298), [InstructionEmitter.py:408](https://github.com/rkayaith/rocm-libraries/blob/6f5d8bd75b7891fc3424875ff2c5ca85944ce5a0/projects/hipblaslt/tensilelite/tensilelite/Components/Subtile/InstructionEmitter.py#L408), [LogicalScheduler.py:8202](https://github.com/rkayaith/rocm-libraries/blob/6f5d8bd75b7891fc3424875ff2c5ca85944ce5a0/projects/hipblaslt/tensilelite/tensilelite/Components/Subtile/LogicalScheduler.py#L8202), [KernelWriterAssembly.py:18638](https://github.com/rkayaith/rocm-libraries/blob/6f5d8bd75b7891fc3424875ff2c5ca85944ce5a0/projects/hipblaslt/tensilelite/tensilelite/KernelWriterAssembly.py#L18638), [Naming.py:234](https://github.com/rkayaith/rocm-libraries/blob/6f5d8bd75b7891fc3424875ff2c5ca85944ce5a0/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Naming.py#L234), [Solution.py:2831](https://github.com/rkayaith/rocm-libraries/blob/6f5d8bd75b7891fc3424875ff2c5ca85944ce5a0/projects/hipblaslt/tensilelite/tensilelite/SolutionStructs/Solution.py#L2831).

Static difference: four guarded early LDS-DMA A reads fill the first DepthU tile while argument SMEM is outstanding; all have explicit M0 spacing. The normal preloop conditionally skips those reads and preserves the ordinary path otherwise. The same two-slot LDS ring and plain-A contract remain; the rb4 three-tile preload is not reproduced.

## Validation and static audit

Every generated cumulative row in both PLSIN modes passes strict FP32 comparison on all 131,072 output elements of each of the 80 rotated slots, 20 determinism repetitions and 300 stress launches with zero mismatches; outputs match the fresh production capture bitwise. Both four-slot boundary checks pass for X/SX/W/SW, and deliberate wrong-scale cases fail strict validation for every row and FlyDSL as required. Boundary testing guards inputs at their head and tail; output guard pages were not exercised. [Tail](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/results/validation/genpilot2-32_1280_4096-tail.json), [head](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/results/validation/genpilot2-32_1280_4096-head.json) and [negative](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/results/validation/genpilot2-32_1280_4096-negative.json) records preserve exact source identities.

The [hazard scan](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/results/static.json) reports 121 inherited sites in PLSIN1 baseline/stores/trim, 119 in PLSIN1 lean/kernarg and 119 in every PLSIN0 generated row. PLSIN1 rule counts are valu-exec-rwlane=15, valu-sgpr-valu=42, m0-ldsdma=50, valu-mfma-src=14 (12 after lean). PLSIN0 counts are 15/40/50/10, plus valu-permlane=4. All corresponding rb4 assembly rows are clean; generated rows are not clean. No invalid packed-FP32 op_sel or setreg sites were found.

[Inheritance audit](https://github.com/rkayaith/rocm-libraries/blob/af659b0901fb1425ee4c190a76e9ab8b009a75ac/projects/hipblaslt/prototypes/mxfp8-proto/genpilot2/results/static-inheritance.json) compares rule/producer opcode/consumer opcode/required-spacing multisets against the same-mode branch baseline, ignoring addresses, register numbers and changed label names. Every optimized row is a subset of that branch pattern. This proves no additional pattern of these classes in the prototype; it does not establish byte-for-byte identity with a shipped kernel’s hazard pattern. The known branch scale-fix-up issue remains inherited, so the stricter clean-or-identical-shipped static acceptance is unproven.

## Viability and remaining work

Emission-level implementation is viable for one exact config and handles both PLSIN modes. Matching the original chain requires the earlier layout, DTV and ring steps before the Phase 1 absolute-comparison gate can pass. The hardest work was the accumulator allocator/base and SGPR lifetime, not text matching.

The next technical work is to port the earlier preshuffled operand/DTV/ring/prologue chain into emission and extend preload to the ring’s three tiles while keeping its host ABI. That is Phase 2 work under the brief, and Phase 1 has not passed its required absolute assembly comparison. The current flags are usable exact-case generator prototypes, with a fully measured performance shortfall and a partial preload port; they are not accepted substitutes for rb4.

To reproduce within an independent task-owned container using the pinned environment, disable `GENOVERHEAD_FASTPATH` before importing the generator, place this source revision under `/workspace/generator`, then run `drivers/generate.py`, `drivers/prepare_run.py`, host-side `drivers/batch.py` and `drivers/static.py`. The preserved driver/manifest final-row metadata names kernarg; this metadata-only correction does not change any timed argv or source hash. [Resource ledger](RESOURCES.md) records ownership and shutdown.
