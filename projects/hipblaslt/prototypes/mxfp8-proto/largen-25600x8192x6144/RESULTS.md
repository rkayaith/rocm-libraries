# Generated-kernel case study: M=25600 N=8192 K=6144

Dimensions are hipBLASLt descriptors: M=output features, N=tokens, K=input features. PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. The environment is the complete CI run 46930039836 ROCm prefix with TheRock torch for gfx950; exact revisions, wheels and installation audits are in [ENVIRONMENT.md](../casefix/ENVIRONMENT.md).

Every row below is measured with at least 400 MiB of distinct activations, activation scales, weights and weight scales per variant (3 slots), paired with the default and FlyDSL in 6 variant orders, and sacrificial copies around the default. Both directions use 3 s sustained replay with measurements from the last 2 s. All reported kernels pass strict FP32 checks on every slot, 20 bitwise repeats, 300 stress launches, wrong-scale negative control and head/tail guard tests. Binary byte patches retain the generated kernel’s metadata and instruction addresses. Re-emitted generated sources and source patches pass all hazard rules with zero remaining sites; binary patches add no hazards beyond identical shipped-kernel patterns.

The starting point is this study’s fresh full-CI production default capture: the TensileLite-generated MT256x256x128, four-wave, PGR2, PLR0, SVW4 direct-to-LDS family, launched with 3200 workgroups for 3200 descriptor tiles. Its captured StreamK arguments are skGrid=3200, skTiles=3200 and SKItersPerWG=48. The generated control uses the shipped CI generator and the same tile, wave, prefetch and direct-to-LDS choices; emitted metadata omits activation arguments and the derived state records generator normalization. The default-to-control delta includes activation-free re-emission and is not an isolated per-flag attribution. The plain output epilogue specializes beta=0 and null optional bias and scalar-scale pointers while retaining the required E8 MX block scales. Alpha=1 is specialized separately. The K loop and output paths remain generated; no kernel was written from scratch.

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default — captured production generated kernel | generated (TensileLite) | 1291.723 | — |
| Generated control — activation-free re-emission of the four-wave MT256x256x128, PGR2, direct-to-LDS kernel | generated (TensileLite) | 1257.937 | -33.604 |
| Specialize the plain output epilogue — remove optional beta, bias and scalar-scale paths | hand-patched assembly | 1243.942 | -14.196 |
| Skip identity alpha — remove packed FP32 multiplies for alpha=1 | hand-patched assembly | 1241.143 | -4.386 |
| FlyDSL (vLLM config) | AITER shipped config | 1248.486 | — |

Final vs FlyDSL (vLLM config): -8.354 µs.

Leave-one-out at the final:

- Restore the generic beta, bias and scalar-scale epilogue, retaining alpha=1: 1253.523 µs, paired Δ vs final 12.780 µs.
- Restore alpha multiplication, retaining the plain epilogue: 1243.942 µs, paired Δ vs final 4.386 µs.

Paired controls for the additional scheduling ideas:

- Stage global loads through registers instead of direct-to-LDS, retaining the plain epilogue and alpha=1: 1241.350 µs, paired Δ vs its direct-to-LDS control 0.444 µs.
- Use data-parallel-only dispatch, retaining register staging, the plain epilogue and alpha=1: 1237.835 µs, paired Δ vs its StreamK-capable static-grid control -3.309 µs.
- Enable generated persistent next-tile prefetch, retaining data-parallel dispatch, the plain epilogue and alpha=1: 1235.073 µs, paired Δ vs its data-parallel without prefetch control -3.360 µs.

Run-to-run noise: the largest range of paired Δs for these comparisons is 12.297 µs.

What is left: The final beats FlyDSL (vLLM config). Both eight-wave orientations and half-sized tiles in either descriptor dimension were tested; the half-tile one-job variants use 6400 workgroups and eliminate the half-filled final wave of workgroups, but lose considerably more throughput than they recover. Register staging, streaming store policies, data-parallel dispatch and actual persistent next-tile prefetch are included in the paired screening. Their marginal changes are comparable to the observed paired noise, so the final retains direct-to-LDS and adds only the specialized epilogue and identity-alpha removal. The selected full tile assigns one equal-cost tile to each of 3200 workgroups on 256 CUs: a dynamic per-XCD queue cannot remove the total-work rounding of the last wave, and persistent next-tile prefetch has no second tile to fetch at this grid. Splitting K to balance that last wave would add partial-output storage and reduction traffic across an already power-capped computation; the slower half-tile results make further scheduling complexity low value for this prototype. Existing cacheline-aligned subtile stores already combine adjacent lanes into whole output cache lines. The result requires alpha=1, beta=0, no activation and null optional bias/scalar-scale pointers. See SCREENING.md and MEASUREMENT-AUDIT.md for accepted candidates and excluded diagnostic measurements.

Exact source, parent and output SHA256 hashes, generator parameters and byte replacements are included with the sources and patch audits. Reproduce source variants with the shipped CI generator and source-patch scripts; reconstruct binary variants with `apply_generated_patch.py` against the verified full-CI parent ELF. Built ELF files and raw captures are not included.
