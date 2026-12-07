# Paired N=32 chains

Dimensions are hipBLASLt descriptor M=output features, N=tokens, K=input features. PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. Both shapes use the unchanged complete CI ROCm 10.3.0.dev0 installation from run 46930039836 and TheRock torch 2.16.0a0+rocm10.3.0a20261127. FlyDSL uses the shipped AITER vLLM configuration.

Each shape has one paired run set. Every variant rotates at least 400 MiB in distinct X/SX/W/SW slots; variants of the same layout share addresses. Strict FP32 validation on every slot, 20 bitwise repetitions, 300 stress launches, wrong-scale negatives and head/tail guards are required. Three rotated orders rise to six if the sacrificial-copy spread exceeds 1 µs. All reported runs pass the foreign-activity and 2% FlyDSL drift gates. These uncapped shapes use the standard windows.

## M=4096 N=32 K=1280

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| [hipBLASLt default (`hipb_mm`)](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/default-M4096.disasm) | shipped library | 9.097 | — |
| [tuned-kernels: MT32x32x256, 1 wave, PGR2, NTA4](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/exact/83e3d2c57941713db3b6d32560bd0d2470e4499c87d9b8540278a674ee3c2e6c.s) | TensileLite, existing parameters | 6.972 | -2.126 |
| [Chain base: FlyDSL's two-wave w1x2 tile](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/base-w2.s) | TensileLite + lifted MIWaveTile rule | 6.803 | -0.170 |
| + [preshuffle-to-registers + lds-ring](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/exact/1b16387eadd26b3c462af8d7c68e78f0eb33e3b7a9df148f3810f7cb8cc8b289.s) | hand-patched assembly | 5.845 | -0.956 |
| + [lean-epilogue](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/exact/a9ce6957ce4a6a23303a0a8a37f650bcdde685d0964b9a4ed6a7019f0b3f95d2.s) | hand-patched assembly | 5.286 | -0.560 |
| + [specialized-prologue](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/exact/27bb0b4be23944ea991b6d481d67517ccd5c9743cb1938e56f95097e634fee4b.s) | hand-patched assembly | 4.298 | -0.989 |
| + [lds-read-prefetch](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/exact/74f716935aeb559c76ae82dddd7de5b3dd24225ab67d81ea894b2a543237b560.s) | hand-patched assembly | 4.280 | -0.019 |
| + [prologue-trim](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/exact/dd69d9c16958031b9ca9ff48075fb9c4d1bd63b7809fdd525df1cc6d54ac5e8e.s) | hand-patched assembly | 4.027 | -0.250 |
| + [preload-entry specialization](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/exact/b8a714fb8bd6e8773f2bb2b2174d4dba07358c0d4458213624d9a3c1ed7092fa.s) | hand-patched assembly | 3.989 | -0.038 |
| + [kernarg-preload-loads](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/exact/b108da50c75863201a0a3d86fd6d9ec31bc0c0fb4321c881fe58d6ab009e636a.s) | hand-patched assembly | 3.780 | -0.209 |
| + [AIHPBLAS-5999-compact-scales](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m4096-compact.s) | hand-patched assembly | 3.759 | -0.020 |
| + [scale-preload](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m4096-scale.s) | hand-patched assembly | 3.730 | -0.030 |
| + [output-store-hint](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m4096-stores.s) | hand-patched assembly | 3.666 | -0.065 |
| + [epilogue-trim](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m4096-epilogue.s) | hand-patched assembly | 3.597 | -0.068 |
| + [entry-fill](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m4096-entry.s) | hand-patched assembly | 3.670 | +0.070 |
| + [cross-tile-lds-prefetch](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m4096-prefetch.s) | hand-patched assembly | 3.637 | -0.035 |
| + [activation-lookahead](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m4096-lookahead.s) | hand-patched assembly | 3.529 | -0.106 |
| + [entry-fill re-tune](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m4096-retune.s) | hand-patched assembly | 3.633 | +0.102 |
| + [all-cu-tile](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/exact/0f66b1fcb484f723d43d93e722622407e9e7c0373a1f7b4cc5713905c813242a.s) | hand-patched assembly | 3.261 | -0.371 |
| [FlyDSL (vLLM config)](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/exact/d19e95821d1fea6ad6967820f66f0849153f15e2cd45017b44595ad8817169df.py) | AITER shipped config | 3.669 | — |

Paired Δ vs FlyDSL: hipBLASLt default +5.432 µs; tuned-kernels +3.306 µs; final -0.408 µs.

Run-to-run noise: the largest spread of paired Δ values in this study is 0.012 µs; steps of comparable size do not establish a consistent gain. Accepted orders: 3; sacrificial-copy spread: 0.005 µs.

## M=8192 N=32 K=1280

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| [hipBLASLt default (`hipb_mm`)](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/default-M8192.disasm) | shipped library | 9.183 | — |
| [tuned-kernels: MT32x32x256, 1 wave, PGR2, NTA4](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/n32-generated/generated/m8192-tuned-fixed.s) | TensileLite, regenerated at M=8192 | 6.856 | -2.328 |
| [Chain base: FlyDSL's two-wave w1x2 tile](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/base-w2.s) | TensileLite + lifted MIWaveTile rule | 6.993 | +0.142 |
| + [preshuffle-to-registers + lds-ring](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-s4096_d3.s) | hand-patched assembly | 6.393 | -0.600 |
| + [lean-epilogue](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-s4096_d3l.s) | hand-patched assembly | 5.794 | -0.583 |
| + [specialized-prologue](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-s4096_d3lfeh.s) | hand-patched assembly | 4.966 | -0.828 |
| + [lds-read-prefetch](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-s4096_d3lfehr.s) | hand-patched assembly | 4.924 | -0.042 |
| + [prologue-trim](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-s4096_d3lfehrab.s) | hand-patched assembly | 4.656 | -0.275 |
| + [preload-entry specialization](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-s4096b_c1.s) | hand-patched assembly | 4.623 | -0.018 |
| + [kernarg-preload-loads](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-s4096b_c2.s) | hand-patched assembly | 4.435 | -0.195 |
| + [AIHPBLAS-5999-compact-scales](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-compact.s) | hand-patched assembly | 4.360 | -0.075 |
| + [scale-preload](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-scale.s) | hand-patched assembly | 4.311 | -0.049 |
| + [output-store-hint](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-stores.s) | hand-patched assembly | 4.324 | +0.013 |
| + [epilogue-trim](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-epilogue.s) | hand-patched assembly | 4.264 | -0.060 |
| + [entry-fill](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-entry.s) | hand-patched assembly | 4.231 | -0.032 |
| + [cross-tile-lds-prefetch](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-prefetch.s) | hand-patched assembly | 4.176 | -0.054 |
| + [activation-lookahead](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-lookahead.s) | hand-patched assembly | 4.166 | -0.012 |
| + [entry-fill re-tune](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/m8192-retune.s) | hand-patched assembly | 4.032 | -0.129 |
| [FlyDSL (vLLM config)](https://github.com/rkayaith/rocm-libraries/blob/24c1ecaeca7b0df158bf83981d924f844c83c0eb/projects/hipblaslt/prototypes/mxfp8-proto/n32chain/kernels/exact/d19e95821d1fea6ad6967820f66f0849153f15e2cd45017b44595ad8817169df.py) | AITER shipped config | 4.324 | — |

Paired Δ vs FlyDSL: hipBLASLt default +4.859 µs; tuned-kernels +2.532 µs; final -0.290 µs.

Run-to-run noise: the largest spread of paired Δ values in this study is 0.078 µs; steps of comparable size do not establish a consistent gain. Accepted orders: 3; sacrificial-copy spread: 0.002 µs.

The two-wave decomposition already launches 256 workgroups of 32 weight rows × 32 tokens. The one-wave all-cu-tile step is omitted because its intended goal of filling 256 CUs is already met.

The complete source audit found zero all-rule hazard sites and zero VM load/store ordering flags in every measured assembly. Default rows link to the exact selected shipped kernel disassembly; the archive records the native ELF hash. Both FlyDSL rows select `flydsl_bmm_mxfp8_mfma_t32x32x256_w1x2_nb6_sk1_bd3_nt_sps` from the pinned AITER vLLM configuration.

## Emitter jump

The former 5.593 µs guarded-launch final and 3.978 µs emitter control used byte-identical assembly (SHA256 dd69d9c16958031b9ca9ff48075fb9c4d1bd63b7809fdd525df1cc6d54ac5e8e). The guarded launch supplied kernel info1=0 and used the new default capture; the emitter launch restored kernel info1=0x40010001 and the original w2n4 capture. The kernel checks that exact word, and a mismatch selects the generic fallback. A diagnostic poisons only the guarded fast-path store: the former launch still passes, while the corrected launch fails, proving which code path executes. The old jump was a launch defect. This chain restores the correct launch at the specialized-prologue row and represents the actual preload-entry specialization as its own linked step. No unexplained control row remains.

## Removal-at-final checks

These measurements are for the requested ordering audit only. They are excluded from the report chain tables.

| Removed from M=4096 N=32 K=1280 final | µs | Paired Δ vs final µs |
|---|---:|---:|
| all-cu-tile | 3.633 | +0.371 |
| activation-lookahead | 3.264 | +0.002 |
| cross-tile-lds-prefetch | 3.348 | +0.087 |
