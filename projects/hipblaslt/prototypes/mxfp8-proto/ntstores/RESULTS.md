# Plain versus non-temporal stores on the round-8 final kernels

Non-temporal output stores improve M=1152 N=2048 K=5120 by **1.144 µs** (paired median), from 20.653 to 19.498 µs. Store policy otherwise has small, shape-dependent effects. These are hand-patched assembly prototype timings; each variant changes only the `nt` modifier on the final kernel’s live output D stores or split-K partial stores.

Measured 2026-12-03 UTC on the assigned MI350X gfx950 GPU 6. The table’s µs value is the median of repeated paired-run medians; its range is the minimum–maximum of those medians. Δ is the median of the within-pair differences from the committed final, with its own range. Every pair uses identical input and rotating weight buffers for the final, store variants and tuned FlyDSL.

## Recommended policy

| hipBLASLt descriptor shape | Keep D | Keep split-K partials | µs | Paired Δ from final, µs | Decision |
|---|---|---|---:|---:|---|
| M=1152 N=32 K=5120 | plain | plain | 4.535 | -0.041 | Small median win; mixed sign |
| M=1792 N=32 K=5120 | nt | nt | 5.020 | -0.022 | Small win in all three pairs |
| M=1152 N=128 K=5120 | nt | plain | 6.401 | +0.000 | Keep committed policy |
| M=25600 N=32 K=6144 | nt | — | 26.645 | +0.000 | Keep committed policy; no clear gain |
| M=1152 N=2048 K=5120 | nt | — | 19.498 | -1.144 | Clear win in all three pairs |

The M=1152 N=32 K=5120 plain-D recommendation is a small median preference: it wins three of five pairs and loses two. Switching its partials alone has a −0.004 µs median with mixed signs, so keep plain partials. At M=1792 N=32 K=5120, non-temporal partials win all three pairs when D stays non-temporal; changing both policies removes most of that gain. The M=1152 N=128 K=5120 plain-D result also changes sign, while non-temporal partials lose in all three pairs. Do not generalize these small effects into one store policy for every shape.

## Paired measurements

| hipBLASLt descriptor shape | Store variant | Repeats | Median µs [range] | Paired Δ µs [range] | Keep |
|---|---|---:|---:|---:|---|
| M=1152 N=32 K=5120 | D=nt, partial=plain (final) | 5 | 4.569 [4.507, 4.580] | +0.000 [+0.000, +0.000] | — |
| M=1152 N=32 K=5120 | D=plain, partial=plain | 5 | 4.535 [4.528, 4.541] | -0.041 [-0.045, +0.034] | Yes |
| M=1152 N=32 K=5120 | D=nt, partial=nt | 5 | 4.542 [4.516, 4.564] | -0.004 [-0.045, +0.024] | — |
| M=1152 N=32 K=5120 | D=plain, partial=nt | 5 | 4.535 [4.527, 4.543] | -0.039 [-0.043, +0.036] | — |
| M=1152 N=32 K=5120 | FlyDSL tuned | 5 | 5.586 [5.582, 5.599] | +1.030 [+1.002, +1.083] | — |
| M=1792 N=32 K=5120 | D=nt, partial=plain (final) | 3 | 5.041 [5.037, 5.044] | +0.000 [+0.000, +0.000] | — |
| M=1792 N=32 K=5120 | D=plain, partial=plain | 3 | 5.039 [5.033, 5.039] | -0.005 [-0.008, +0.002] | — |
| M=1792 N=32 K=5120 | D=nt, partial=nt | 3 | 5.020 [5.018, 5.026] | -0.022 [-0.026, -0.011] | Yes |
| M=1792 N=32 K=5120 | D=plain, partial=nt | 3 | 5.037 [5.033, 5.047] | -0.004 [-0.004, +0.003] | — |
| M=1792 N=32 K=5120 | FlyDSL tuned | 3 | 6.054 [6.044, 6.066] | +1.017 [+1.003, +1.022] | — |
| M=1152 N=128 K=5120 | D=nt, partial=plain (final) | 3 | 6.401 [6.393, 6.445] | +0.000 [+0.000, +0.000] | Yes |
| M=1152 N=128 K=5120 | D=plain, partial=plain | 3 | 6.476 [6.409, 6.494] | +0.075 [-0.036, +0.100] | — |
| M=1152 N=128 K=5120 | D=nt, partial=nt | 3 | 6.479 [6.468, 6.486] | +0.067 [+0.041, +0.085] | — |
| M=1152 N=128 K=5120 | D=plain, partial=nt | 3 | 6.516 [6.458, 6.568] | +0.115 [+0.013, +0.175] | — |
| M=1152 N=128 K=5120 | FlyDSL tuned | 3 | 7.779 [7.772, 7.801] | +1.377 [+1.327, +1.408] | — |
| M=25600 N=32 K=6144 | D=nt (final) | 3 | 26.645 [26.628, 26.717] | +0.000 [+0.000, +0.000] | Yes |
| M=25600 N=32 K=6144 | D=plain | 3 | 26.678 [26.647, 26.686] | +0.019 [-0.031, +0.033] | — |
| M=25600 N=32 K=6144 | FlyDSL tuned | 3 | 27.618 [27.563, 27.619] | +0.935 [+0.901, +0.972] | — |
| M=1152 N=2048 K=5120 | D=plain (final) | 3 | 20.653 [20.629, 20.749] | +0.000 [+0.000, +0.000] | — |
| M=1152 N=2048 K=5120 | D=nt | 3 | 19.498 [19.459, 19.510] | -1.144 [-1.290, -1.130] | Yes |
| M=1152 N=2048 K=5120 | FlyDSL tuned | 3 | 23.469 [23.418, 23.469] | +2.816 [+2.669, +2.840] | — |

The two unsplit shapes have no live split-K partial stores. The combined variants on the other three shapes test interaction; arrival atomics, reset flags, memory scopes, store widths, waits, launch geometry, arithmetic and all load policies stay unchanged. Generic fallback code stays byte-identical.

## Validation and method

All final and store variants pass the strict FP32 probe (relative L2 below 5e−3 and every element within 2⁻⁷|reference| + 2⁻¹⁰·rms(reference)), 20-launch bitwise determinism and bitwise equality against the final. The timed probes validate all 72 rotating slots for M=1152 N=32 K=5120, M=1152 N=128 K=5120 and M=1152 N=2048 K=5120, all 46 slots for M=1792 N=32 K=5120, and all 8 slots for M=25600 N=32 K=6144. Rolled-weight-scale negative controls fail for every store variant. [summary.json](results/summary.json) records each accepted pair, validation and paired difference; [store-audit.json](results/store-audit.json) records the exact changed source lines.

The graph timer is unchanged: two complete slot traversals in each captured graph, five warmups per pass, 30 samples with five replays each, and forward/reverse passes; use the median of pass medians. Weight rotation exceeds 400 MiB (72 × 5,898,240 bytes for M=1152 K=5120; 46 × 9,175,040 bytes for M=1792 K=5120; 8 × 157,286,400 bytes for M=25600 K=6144). The kernels share X/SX and same-layout W/SW allocations. FlyDSL uses the same X allocation and preshuffled W slots; its scale allocation is shared where its layout matches and otherwise contains the same logical scales in FlyDSL’s required format. For the large M=25600 N=32 K=6144 case, FlyDSL also shares the compact SW slots. Tuned FlyDSL is captured replay for the first four shapes and the real AITER call for M=1152 N=2048 K=5120.

All 17 accepted timing runs pass the relaxed timing gate: GPU 6 is at 0% activity and baseline VRAM before and after; process samples during each run show zero foreign VRAM and zero foreign GFX-time growth. FlyDSL drift stays below 0.38% from the previous paired median for each shape (required limit 2%). No rejected timing run contributes to the tables. The GPU power cap is 1000 W; clocks are sampled, not fixed. Driver version is 6.16.13, ROCm prefix resolves to 7.2.3, PyTorch is 2.13.0+git733fca1 and FlyDSL is 0.4.0.

| hipBLASLt descriptor shape | Observed power range, W | Observed GFX clock range, MHz | Sampling |
|---|---:|---:|---|
| M=1152 N=32 K=5120 | 277–531 | 2187–2208 | Timer, 5 Hz |
| M=1792 N=32 K=5120 | 275–595 | 2175–2206 | Timer, 5 Hz |
| M=1152 N=128 K=5120 | 280–585 | 2169–2204 | Timer, 5 Hz |
| M=25600 N=32 K=6144 | 231–974 | 145–2213 | Host gate, every 2 s, includes idle/setup |
| M=1152 N=2048 K=5120 | 270–1001 | 1990–2186 | Timer, 5 Hz |

## Exact inputs and source changes

The starting final assembly files match their published source hashes. The source names below identify the committed builders; the full assembly hash additionally identifies the actual generated input.

| Shape | Final | Prototype source commit | Final assembly SHA-256 |
|---|---|---|---|
| M=1152 N=32 K=5120 | `s5ds` | [`560a227b`](https://github.com/rkayaith/rocm-libraries/commit/560a227b8cbff7b7785b914fe8aee0fc640fdb31) | `16930c0490661d1c9dbe93d381dc69e3785fc09bf42f120e97c86077734e43eb` |
| M=1792 N=32 K=5120 | `prs` | [`560a227b`](https://github.com/rkayaith/rocm-libraries/commit/560a227b8cbff7b7785b914fe8aee0fc640fdb31) | `d7ea6d5b096a5f1b40f5edd7f9b7460d24e1d195008789c20f742a48d50f9fa6` |
| M=1152 N=128 K=5120 | `wd` | [`8e9499ba`](https://github.com/rkayaith/rocm-libraries/commit/8e9499ba7e9c67493d6fe63a47ff046e0f8b0569) | `5e8b5df278ac0e6aa48f2e7366f366c4d6b53f31a81b7f856d3f4c03212821e7` |
| M=25600 N=32 K=6144 | `r8y-l / load-spread` | [`985dfd12`](https://github.com/rkayaith/rocm-libraries/commit/985dfd12bba979f954d6abc570b0f3855ea8880a) | `c066b54e9b3afe6c932526b4ec7e13698dc5e2b801c92a230698539cb861a9a8` |
| M=1152 N=2048 K=5120 | `n8-e3ws` | [`144dc7e7`](https://github.com/rkayaith/rocm-libraries/commit/144dc7e7cf2f9c9dd6128242841431dcd50340c4) | `a2d19960a6a0a3623e54c529217ae9764e03a4db4ae678b2203444d3d0e5eea6` |

The change is two D stores per small shape and M=25600 N=32 K=6144, six D stores for M=1152 N=2048 K=5120, and four partial stores per split-K shape. [stores.py](patches/stores.py) asserts the input hashes, exact store counts and absence of any other semantic source change. The stock kernel symbol still contains its original NTD field; the live instructions and hashes define each variant’s policy.

The directly linked hipBLASLt comes from ROCm/rocm-libraries develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`, [CI run 46930039836](https://github.com/ROCm/rocm-libraries/actions/runs/46930039836); mapped library SHA-256 is `5a87cb012928af4c2d2e089b860deffb256e825fd9a78004048dfe021cb80fdd`. All 2055 installed files pass the installation audit at `/opt/rocm`. AITER’s recorded revision is `78f416704fa989cc9db3765bcdccc10f89e8afb8`; vLLM’s is `ef674770b017ce5e59f358e7472fc785aeb329c1`. Their materialized trees, including recorded working-tree differences, are identified by file-manifest hashes in [environment-audit.json](results/environment-audit.json), not by revision alone. The benchmark export’s manifest hash is recorded there as well. The harness uses the committed M=25600 N=32 K=6144 fixture’s `ASMLAB_WROWS=32` support for its compact-scale probe.

## Repeat the store comparison

The scripts require the existing asmlab environment and captured calls; those capture buffers and software snapshots are not included in this directory. Copy the five starting final files to `kernels/<shape>-final.s` using the shape keys in `stores.py`; the builder refuses any hash mismatch. Keep task-owned captures in the paths used by `manifests.py` and `case.sh`.

Inside the task container, run `python3 patches/stores.py` and `python3 patches/manifests.py`, then `bash patches/case.sh <shape> check <tag>` on its development GPU. On the host, set `NTSTORES_CONTAINER` to the verified task container and run `python3 patches/run.py <shape> <tag>` for each repeated pair on physical GPU 6. Finally run `python3 patches/summarize.py <results-directory> <summary-output.json>`. The runner validates task ownership, samples power/clock and foreign activity, and rejects FlyDSL drift above 2%.

The source variants provide a mechanical policy comparison. The large N=2048 gain is repeatable, but this experiment does not attribute it to a particular cache or inter-kernel mechanism.
