# MI355X generation and paired chain results

Completed five emitted-kernel strict probes, seven generation outcomes, four port inventories and four gated paired chain tables. The retained finals beat the vLLM-config FlyDSL row for both N=32 shapes and M=5120 N=16384 K=2048. M=25600 N=8192 K=6144 retains a +36.378 µs paired gap at the MI355X power cap; this task remeasures the frozen chain and does not build new optimization kernels.

Dimensions use hipBLASLt M=weight rows, N=tokens and K=reduction. PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. All GPU work used physical GPU 6, BDF 0000:e5:00.0, AMD Instinct MI355X, gfx950, 256 CUs, 1400 W power limit.

The independent task container reused the immutable slim image and complete ROCm 10.3.0.dev0 prefix from CI run 46930039836 / TheRock 38faae63e02b7050279a6897528409631a50b700. TheRock torch is 2.16.0a0+rocm10.3.0a20261127, AITER is clean 78f416704fa989cc9db3765bcdccc10f89e8afb8, and FlyDSL is 0.4.0. Every installed native file/symlink and AITER reference file was verified. Source and loaded-library audits are retained in results/. Consumers use /opt/rocm; separate task venv, captures and caches are in tmpfs.

## Task D: generation and strict probes

Generator: ROCm/rocm-libraries users/liu-yiqian/subtile-lsu-odd-wavetile at exact commit 0dc576dd7fc. All selected generator source files are unchanged and hash-audited. The unified DirectToLds=1 input selects both A/B DTL paths; legacy DirectToLdsA/B keys alone are derived outputs in this revision, and an initial exploratory non-DTL attempt is excluded from this table. Each emitted requested kernel was checked through the existing capture/metadata-name argument bridge with a strict FP32 probe on GPU 6, without timing.

| hipBLASLt M/N/K | MT weight×token×K | MIWaveTile / MIWaveGroup | Waves | Split K | Generation | Diff vs current chain base | Strict FP32 probe |
|---|---|---|---:|---:|---|---|---|
| 1152/32/5120 | 32×32×256 | [1, 1] / [2, 2] | 4 | 4 | [Emitted](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/kernels/generated/m1152n32k5120/kernel.s) | Not requested | PASS, zero bad elements |
| 1152/512/5120 | 64×48×256 | [1, 3] / [4, 1] | 4 | 1 | Rejected | not generated | Not emitted |
| 1792/32/5120 | 32×32×256 | [1, 1] / [2, 2] | 4 | 4 | [Emitted](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/kernels/generated/m1792n32k5120/kernel.s) | Not requested | PASS, zero bad elements |
| 4096/32/1280 | 32×32×256 | [1, 2] / [2, 1] | 2 | 1 | [Emitted](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/kernels/generated/m4096n32k1280/kernel.s) | [other](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/kernels/generated/m4096n32k1280/vs-chain-base.diff) | PASS, zero bad elements |
| 4096/128/1280 | 32×64×128 | [1, 2] / [2, 2] | 4 | 1 | Rejected | Not requested | Not emitted |
| 5120/32/2048 | 32×32×512 | [1, 2] / [2, 1] | 2 | 1 | [Emitted](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/kernels/generated/m5120n32k2048/kernel.s) | Not requested | PASS, zero bad elements |
| 8192/32/1280 | 32×32×256 | [1, 2] / [2, 1] | 2 | 1 | [Emitted](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/kernels/generated/m8192n32k1280/kernel.s) | [other](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/kernels/generated/m8192n32k1280/vs-chain-base.diff) | PASS, zero bad elements |

Generator findings:

- MT64x48x256, MIWaveTile [1,3], MIWaveGroup [4,1] is rejected by the known subtile GR K-partition guard: tensor B loadRatioGR=2.0, localSubtileGrid=[3,2], odd strip count with multiple K partitions. Requesting GRVWB8 still selects geometry with the same load ratio and repeats the rejection. No generated-to-base comparison or GPU probe is possible for this exact rejected configuration.
- MT32x64x128, four waves, MIWaveTile [1,2] is rejected by the dual-period rule requiring a dimension of at least three MFMA tiles per wave.
- MT32x32x512, two waves, MIWaveTile [1,2] emits successfully and passes strict FP32 validation at M=5120 N=32 K=2048. The expected unsupported result is refuted on the pinned combined branch.
- Both MT32x32x256 two-wave generated N=32 bases are classified as other differences, rather than identical or scale-fix-up-only. Changes include register allocation and prologue/control flow, different MFMA/LDS/barrier/wait instruction counts, and rewritten epilogue/activation handling. Full textual and instruction diffs are retained. No timing attribution is made from these source diffs.

Exact vLLM configuration names:

- M=1152 N=32 K=5120: `flydsl_bmm_mxfp8_mfma_t32x32x256_w2x2_nb5_sk4_nt_xcd`.
- M=1152 N=512 K=5120: `flydsl_bmm_mxfp8_mfma_t48x64x256_w1x4_nb5_sk1_bd2_xcd`.
- M=1792 N=32 K=5120: `flydsl_bmm_mxfp8_mfma_t32x32x256_w2x2_nb4_sk4_nt_xcd`.
- M=4096 N=32 K=1280: `flydsl_bmm_mxfp8_mfma_t32x32x256_w1x2_nb6_sk1_bd3_nt_sps`.
- M=4096 N=128 K=1280: `flydsl_bmm_mxfp8_mfma_t64x32x128_w2x2_nb6_sk1_xcd`.
- M=5120 N=32 K=2048: `flydsl_bmm_mxfp8_mfma_t32x32x512_w1x2_nb5_sk1_bd2_nt`.
- M=8192 N=32 K=1280: `flydsl_bmm_mxfp8_mfma_t32x32x256_w1x2_nb6_sk1_bd3_nt_sps`.

## Task E: port requirements

The complete current-final optimization lists and destination-layout constraints for M=1152 N=32 K=5120, M=1792 N=32 K=5120, M=4096 N=128 K=1280 and M=5120 N=32 K=2048 are in [PORTS.md](PORTS.md), with structured equivalents in specs/port-lists.json. They cover all retained chain steps, lane/scale remapping, split-K election and partial publication, K-depth/reschedule changes and coalesced output stores. No replacement optimization kernel was built.

## Task C: paired MI355X chains

Each shape has one accepted paired run set with distinct X/SX/W/SW slots totaling at least 400 MiB per variant. The existing chainset method requires strict FP32 checks on every slot, 20 bitwise repetitions, 300 stress launches, head/tail guards and wrong-scale negative controls; three rotated orders rise to six if sacrificial-copy spread exceeds 1 µs. Every accepted order passes the foreign-activity and 2% FlyDSL drift gates. Power is sampled on every shape. Rows reaching 95% of the 1400 W limit use 3 s sustained windows and measurements from the last 2 s; otherwise standard windows are used. Standard exploratory orders are excluded when sustained remeasurement is required. All paired deltas are medians of within-run differences, not differences of separately rounded table values.

### M=4096 N=32 K=1280

| Kernel | Produced by | µs | Paired Δ vs previous row µs |
|---|---|---:|---:|
| [hipBLASLt default (`hipb_mm`)](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/kernels/default-32_1280_4096.disasm) | shipped library | 8.585 | — |
| [tuned-kernels: MT32x32x256, 1 wave, PGR2, NTA4](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/hazard-fixed/32_1280_4096-s4096_tuned.s) | TensileLite, existing parameters | 6.588 | -1.997 |
| [Chain base: FlyDSL's two-wave w1x2 tile](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/base-w2.s) | TensileLite + lifted MIWaveTile rule | 6.436 | -0.155 |
| [preshuffle-to-registers + lds-ring](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/hazard-fixed/32_1280_4096-s4096_d3.s) | hand-patched assembly | 5.487 | -0.946 |
| [lean-epilogue](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/hazard-fixed/32_1280_4096-s4096_d3l.s) | hand-patched assembly | 4.977 | -0.510 |
| [specialized-prologue](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/hazard-fixed/32_1280_4096-s4096_d3lfeh.s) | hand-patched assembly | 4.076 | -0.902 |
| [lds-read-prefetch](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/hazard-fixed/32_1280_4096-s4096_d3lfehr.s) | hand-patched assembly | 4.057 | -0.019 |
| [prologue-trim](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/hazard-fixed/32_1280_4096-s4096_d3lfehrab.s) | hand-patched assembly | 3.841 | -0.216 |
| [preload-entry specialization](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/hazard-fixed/32_1280_4096-s4096b_c1.s) | hand-patched assembly | 3.805 | -0.035 |
| [kernarg-preload-loads](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/hazard-fixed/32_1280_4096-s4096b_c2.s) | hand-patched assembly | 3.598 | -0.207 |
| [AIHPBLAS-5999-compact-scales](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m4096-compact.s) | hand-patched assembly | 3.577 | -0.022 |
| [scale-preload](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m4096-scale.s) | hand-patched assembly | 3.547 | -0.030 |
| [output-store-hint](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m4096-stores.s) | hand-patched assembly | 3.477 | -0.070 |
| [epilogue-trim](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m4096-epilogue.s) | hand-patched assembly | 3.415 | -0.060 |
| [entry-fill](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m4096-entry.s) | hand-patched assembly | 3.501 | +0.087 |
| [cross-tile-lds-prefetch](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m4096-prefetch.s) | hand-patched assembly | 3.492 | -0.009 |
| [activation-lookahead](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m4096-lookahead.s) | hand-patched assembly | 3.347 | -0.147 |
| [entry-fill re-tune](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m4096-retune.s) | hand-patched assembly | 3.519 | +0.174 |
| [all-cu-tile](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round7/shortk2/kernels/n32/m4096_p2d.s) | hand-patched assembly | 3.099 | -0.420 |
| [FlyDSL (vLLM config)](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 3.492 | — |

Paired Δ vs FlyDSL: default +5.093 µs; tuned/generated control +3.096 µs; final -0.392 µs.

Run-to-run noise: largest spread of paired Δ values 0.015 µs; sacrificial-copy spread 0.003 µs; accepted orders 3. Power capped: no; sampled maximum 638.0 W; method standard.

Exact selected FlyDSL kernel: `flydsl_bmm_mxfp8_mfma_t32x32x256_w1x2_nb6_sk1_bd3_nt_sps`. Default native ELF SHA256: `10df5c1436357d046dc427cb6f548fc598721c4ee34c2d37789ed0af7ef99739`.

### M=8192 N=32 K=1280

| Kernel | Produced by | µs | Paired Δ vs previous row µs |
|---|---|---:|---:|
| [hipBLASLt default (`hipb_mm`)](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/kernels/default-32_1280_8192.disasm) | shipped library | 8.653 | — |
| [tuned-kernels: MT32x32x256, 1 wave, PGR2, NTA4](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/n32-generated/generated/m8192-tuned-fixed.s) | TensileLite, regenerated at M=8192 | 6.509 | -2.142 |
| [Chain base: FlyDSL's two-wave w1x2 tile](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/base-w2.s) | TensileLite + lifted MIWaveTile rule | 6.679 | +0.164 |
| [preshuffle-to-registers + lds-ring](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-s4096_d3.s) | hand-patched assembly | 6.034 | -0.635 |
| [lean-epilogue](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-s4096_d3l.s) | hand-patched assembly | 5.511 | -0.498 |
| [specialized-prologue](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-s4096_d3lfeh.s) | hand-patched assembly | 4.743 | -0.777 |
| [lds-read-prefetch](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-s4096_d3lfehr.s) | hand-patched assembly | 4.710 | -0.025 |
| [prologue-trim](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-s4096_d3lfehrab.s) | hand-patched assembly | 4.457 | -0.262 |
| [preload-entry specialization](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-s4096b_c1.s) | hand-patched assembly | 4.422 | -0.035 |
| [kernarg-preload-loads](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-s4096b_c2.s) | hand-patched assembly | 4.248 | -0.170 |
| [AIHPBLAS-5999-compact-scales](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-compact.s) | hand-patched assembly | 4.175 | -0.074 |
| [scale-preload](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-scale.s) | hand-patched assembly | 4.135 | -0.042 |
| [output-store-hint](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-stores.s) | hand-patched assembly | 4.137 | +0.002 |
| [epilogue-trim](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-epilogue.s) | hand-patched assembly | 4.083 | -0.052 |
| [entry-fill](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-entry.s) | hand-patched assembly | 4.068 | -0.014 |
| [cross-tile-lds-prefetch](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-prefetch.s) | hand-patched assembly | 4.047 | -0.022 |
| [activation-lookahead](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-lookahead.s) | hand-patched assembly | 3.996 | -0.051 |
| [entry-fill re-tune](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/n32chain/kernels/m8192-retune.s) | hand-patched assembly | 3.873 | -0.126 |
| [FlyDSL (vLLM config)](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py) | AITER shipped config | 4.151 | — |

Paired Δ vs FlyDSL: default +4.498 µs; tuned/generated control +2.358 µs; final -0.282 µs.

Run-to-run noise: largest spread of paired Δ values 0.084 µs; sacrificial-copy spread 0.003 µs; accepted orders 3. Power capped: no; sampled maximum 730.0 W; method standard.

Exact selected FlyDSL kernel: `flydsl_bmm_mxfp8_mfma_t32x32x256_w1x2_nb6_sk1_bd3_nt_sps`. Default native ELF SHA256: `10df5c1436357d046dc427cb6f548fc598721c4ee34c2d37789ed0af7ef99739`.

### M=5120 N=16384 K=2048

| Kernel | Produced by | µs | Paired Δ vs previous row µs |
|---|---|---:|---:|
| [hipbmm default — captured production generated kernel](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/kernels/default-16384_2048_5120.disasm) | generated (TensileLite) | 163.163 | — |
| [Generated control — activation-free re-emission of the four-wave MT256x256x128, PGR2, direct-to-LDS kernel](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/largen1/generated/regen4-dtl-fixed.s) | generated (TensileLite) | 162.957 | -0.228 |
| [Specialize the plain output epilogue — remove optional beta, bias and scalar-scale paths](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/largen1/generated/regen4-dtl-lean-fixed.s) | hand-patched assembly | 157.470 | -5.487 |
| [Skip identity alpha — remove packed FP32 multiplies for alpha=1](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/largen1/generated/regen4-dtl-lean-alpha.s) | hand-patched assembly | 156.741 | -0.895 |
| [FlyDSL (vLLM config)](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/mxfp8_gemm_8wave.py) | AITER shipped config | 157.431 | — |

Paired Δ vs FlyDSL: default +5.779 µs; tuned/generated control +5.768 µs; final -0.737 µs.

Run-to-run noise: largest spread of paired Δ values 0.883 µs; sacrificial-copy spread 0.254 µs; accepted orders 3. Power capped: yes; sampled maximum 1401.0 W; method 3 s sustained, last 2 s.

Exact selected FlyDSL kernel: `flydsl_mxfp8_8w_256x256x128_F8_F8_B16_2x4`. Default native ELF SHA256: `10df5c1436357d046dc427cb6f548fc598721c4ee34c2d37789ed0af7ef99739`.

### M=25600 N=8192 K=6144

| Kernel | Produced by | µs | Paired Δ vs previous row µs |
|---|---|---:|---:|
| [hipbmm default — captured production generated kernel](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/kernels/default-8192_6144_25600.disasm) | generated (TensileLite) | 1050.010 | — |
| [Generated control — activation-free re-emission of the four-wave MT256x256x128, PGR2, direct-to-LDS kernel](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/largen2/generated/regen4-dtl-fixed.s) | generated (TensileLite) | 1028.005 | -22.037 |
| [Specialize the plain output epilogue — remove optional beta, bias and scalar-scale paths](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/largen2/generated/regen4-dtl-lean-fixed.s) | hand-patched assembly | 1017.066 | -10.939 |
| [Skip identity alpha — remove packed FP32 multiplies for alpha=1](https://github.com/rkayaith/rocm-libraries/blob/3f8c867764070446af8e68b619d1ec840de038d8/projects/hipblaslt/prototypes/mxfp8-proto/mi355gen/transfer/prototypes/round8/casefix/kernels/largen2/generated/regen4-dtl-lean-alpha.s) | hand-patched assembly | 1014.939 | -2.042 |
| [FlyDSL (vLLM config)](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/mxfp8_gemm_8wave.py) | AITER shipped config | 978.404 | — |

Paired Δ vs FlyDSL: default +71.413 µs; tuned/generated control +49.376 µs; final +36.378 µs.

Run-to-run noise: largest spread of paired Δ values 7.928 µs; sacrificial-copy spread 0.452 µs; accepted orders 3. Power capped: yes; sampled maximum 1404.0 W; method 3 s sustained, last 2 s.

Exact selected FlyDSL kernel: `flydsl_mxfp8_8w_256x256x128_F8_F8_B16_4x4`. Default native ELF SHA256: `10df5c1436357d046dc427cb6f548fc598721c4ee34c2d37789ed0af7ef99739`.

## Exceptions and resource completion

Two exact generator requests are rejected as described in D; the remaining five emit and validate. The requested DepthU512 expected rejection does not occur. Four MI355X chain tables use the frozen current sources and launch specifications; no new optimization or vLLM integration was introduced. The task-owned GPU 6 container is stopped; shared immutable image/prefix and other users' resources are preserved. Slow initial SSH authorization was resolved by waiting for a single persistent connection, then reusing its control socket.
