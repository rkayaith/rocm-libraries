# MI355X generation and chain preparation: BLOCKED

Repeated SSH connections to the user-selected MI355X host stall at Conductor SUT authorization and time out. mi355prep/ENV_READY.md is absent. No independent environment may be built.

No GPU workload was launched, and no remote container or directory was created. GPU 7 and the other agent's container/processes were never entered or changed. This file contains prepared inputs and port requirements; there are no new benchmark measurements or GPU validation claims.

## Task D: generation inputs

Dimensions are hipBLASLt M=weight rows, N=tokens, K=reduction. PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. The vLLM CSV uses token/weight axes M/N, which are reversed for hipBLASLt. Exact source is AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8, aiter/configs/model_configs/dsv41_a8w8_blockscale_mxscale_bpreshuffle_tuned_gemm.csv. CSV us values are historical configuration metadata and are not measurements from this task.

Generator source: ROCm/rocm-libraries users/liu-yiqian/subtile-lsu-odd-wavetile at 0dc576dd7fc; selected source files match exact archived Git bytes, with hashes in specs/generator-source-audit.json. Input configs retain normal epilogue resources and are in specs/.

| hipBLASLt M/N/K | MT weight×token×K | MIWaveTile | MIWaveGroup | Waves | Split K | Generation / diff / strict probe |
|---|---|---|---|---:|---:|---|
| 1152/32/5120 | 32×32×256 | [1, 1] | [2, 2] | 4 | 4 | Not run |
| 1152/512/5120 | 64×48×256 | [1, 3] | [4, 1] | 4 | 1 | Not run |
| 1792/32/5120 | 32×32×256 | [1, 1] | [2, 2] | 4 | 4 | Not run |
| 4096/32/1280 | 32×32×256 | [1, 2] | [2, 1] | 2 | 1 | Not run |
| 4096/128/1280 | 32×64×128 | [1, 2] | [2, 2] | 4 | 1 | Not run |
| 5120/32/2048 | 32×32×512 | [1, 2] | [2, 1] | 2 | 1 | Not run |
| 8192/32/1280 | 32×32×256 | [1, 2] | [2, 1] | 2 | 1 | Not run |

Exact selected vLLM kernel names:

- M=1152 N=32 K=5120: `flydsl_bmm_mxfp8_mfma_t32x32x256_w2x2_nb5_sk4_nt_xcd`.
- M=1152 N=512 K=5120: `flydsl_bmm_mxfp8_mfma_t48x64x256_w1x4_nb5_sk1_bd2_xcd`.
- M=1792 N=32 K=5120: `flydsl_bmm_mxfp8_mfma_t32x32x256_w2x2_nb4_sk4_nt_xcd`.
- M=4096 N=32 K=1280: `flydsl_bmm_mxfp8_mfma_t32x32x256_w1x2_nb6_sk1_bd3_nt_sps`.
- M=4096 N=128 K=1280: `flydsl_bmm_mxfp8_mfma_t64x32x128_w2x2_nb6_sk1_xcd`.
- M=5120 N=32 K=2048: `flydsl_bmm_mxfp8_mfma_t32x32x512_w1x2_nb5_sk1_bd2_nt`.
- M=8192 N=32 K=1280: `flydsl_bmm_mxfp8_mfma_t32x32x256_w1x2_nb6_sk1_bd3_nt_sps`.

The expected DepthU512 rejection for M=5120 N=32 K=2048 has not been confirmed. Three frozen chain bases are archived under kernels/baselines for the requested generated-kernel comparisons. No classification of ungenerated code is asserted.

## Task E: port lists

The four complete retained-chain port inventories and layout constraints are in [PORTS.md](PORTS.md) and specs/port-lists.json. No replacement kernel was built.

## Task C: MI355X chains

Prepared exact frozen launch specifications and SHA256-verified assembly for M=4096 N=32 K=1280, M=8192 N=32 K=1280, M=5120 N=16384 K=2048 and M=25600 N=8192 K=6144. specs/chain-manifest.json preserves 43 exact kernels and current launch arguments. No paired run set, power classification, run-to-run noise or MI355X chain table was collected.

## Resumption

After SSH authorization recovers and mi355prep/ENV_READY.md exists, create the task-owned GPU 6 container with that image and immutable prefix, without copying the ROCm payload. Reconstruct the generator snapshot from the pinned Git revision, verify specs/generator-source-audit.json, and stage the frozen sources from specs/chain-source-audit.json. Adapt the task-owned batch BDF/RT_BUS from GPU 6 identity before running. Use drivers/generate.py, compare_generated.py and probe_generated.py for D, then drivers/batch.py specs/chain-manifest.json for C. The batch requires >=50 GiB root free, foreign-activity checks, exact source hashes, full rotation, three rotated paired orders (six if copy spread exceeds 1 µs), power sampling, and 3 s sustained windows for rows that reach 95% of the 1400 W MI355X cap. Stop only the task-owned container at completion.

Conductor CLI reports installed 4.3.0 and latest 5.0.0. The version warning is recorded under the no-progress-message rule; no Conductor query or mutation was issued. The timeout was reproduced with both bounded ordinary and persistent SSH attempts.
