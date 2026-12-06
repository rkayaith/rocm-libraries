# Generated-kernel case study: M=5120 N=16384 K=2048

Dimensions are hipBLASLt descriptors: M=output features, N=tokens, K=input features. PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. The environment is the complete CI run 46930039836 ROCm prefix with TheRock torch for gfx950; exact revisions, wheels and installation audits are in [ENVIRONMENT.md](../casefix/ENVIRONMENT.md).

Every row below is measured with at least 400 MiB of distinct activations, activation scales, weights and weight scales per variant (10 slots), paired with the default and FlyDSL in 3 variant orders, and sacrificial copies around the default. Both directions use 3 s sustained replay with measurements from the last 2 s. All reported kernels pass strict FP32 checks on every slot, 20 bitwise repeats, 300 stress launches, wrong-scale negative control and head/tail guard tests. Binary byte patches retain the generated kernel’s metadata and instruction addresses. Re-emitted generated sources and source patches pass all hazard rules with zero remaining sites; binary patches add no hazards beyond identical shipped-kernel patterns.

The starting point is the fresh default capture of TensileLite-generated solution 45066: MT256x256x128, four waves, PGR2, PLR0, SVW4, and 256 persistent workgroups. The generated control uses the shipped CI generator with the same tile, wave, prefetch and direct-to-LDS choices; its emitted metadata omits activation arguments, and its derived state records generator normalization such as occupancy limits. The default-to-control delta includes this activation-free re-emission and is not an isolated per-flag attribution. All regenerated controls require no activation. The plain epilogue then specializes beta=0 and null optional bias and scalar-scale pointers while retaining required E8 MX block scales. Alpha=1 is specialized separately. No hand-written kernel is used.

| Kernel | Produced by | µs | Δ vs previous row µs |
|---|---|---:|---:|
| hipbmm default — captured production generated kernel | generated (TensileLite) | 210.485 | — |
| Generated control — activation-free re-emission of the four-wave MT256x256x128, PGR2, direct-to-LDS kernel | generated (TensileLite) | 203.244 | -6.959 |
| Specialize the plain output epilogue — remove optional beta, bias and scalar-scale paths | hand-patched assembly | 196.420 | -7.089 |
| Skip identity alpha — remove packed FP32 multiplies for alpha=1 | hand-patched assembly | 195.687 | -0.763 |
| FlyDSL (vLLM config) | AITER shipped config | 198.978 | — |

Final vs FlyDSL (vLLM config): -3.218 µs.

Leave-one-out at the final:

- Restore the generic beta, bias and scalar-scale epilogue, retaining alpha=1: 201.945 µs, paired Δ vs final 6.431 µs.
- Restore alpha multiplication, retaining the plain epilogue: 196.420 µs, paired Δ vs final 0.763 µs.

Run-to-run noise: the largest range of paired Δs for these comparisons is 1.072 µs.

What is left: The final beats FlyDSL (vLLM config). Generated register staging and data-parallel-only dispatch make small changes in the separate paired screen; retaining the existing direct-to-LDS path avoids adding them to the final without a clear material benefit. Eight-wave layouts, streaming cache policies, a larger K-loop depth and actual persistent-tile prefetch were tested and did not provide a useful improvement over the plain four-wave path. The existing cacheline-aligned subtile stores already combine adjacent lanes into whole output cache lines. A remap prototype produced invalid output and has no performance claim. Dynamic per-XCD queues would add atomics to five equally sized tiles per workgroup on 256 CUs, so they are low value for this balanced shape. The result is specialized to alpha=1, beta=0, no activation and null optional bias/scalar-scale pointers; general epilogue support remains outside this prototype. See SCREENING.md and the exact source/configuration audits for the rejected candidates.

Exact source, parent and output SHA256 hashes, generator parameters and byte replacements are included with the sources and patch audits. Reproduce source variants with the shipped CI generator and source-patch scripts; reconstruct binary variants with `apply_generated_patch.py` against the verified full-CI parent ELF. Built ELF files and raw captures are not included.
