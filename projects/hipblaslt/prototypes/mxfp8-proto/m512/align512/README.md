# align512: aligned weight-scale reads for M=1152 N=512 K=5120

The aligned weight-scale read saves **0.135 µs** on the n512c final, **10.326 → 10.190 µs**, and **0.129 µs** on route512 chain B, **12.145 → 12.019 µs**, in four repeated paired runs. The new n512c final beats FlyDSL's best tested configuration by **1.866 µs** (paired range 1.850–1.883 µs). `SQ_LDS_UNALIGNED_STALL` falls from **491,040 to zero** per dispatch in both kernels. All outputs remain bitwise equal to the baseline and production capture.

PyTorch `Y[512,1152] = X[512,5120] @ W[1152,5120].T`; hipBLASLt descriptor **M=1152** (weight rows, A), **N=512** (tokens, B), **K=5120**. MXFP8 E4M3, UE8M0 scales (32×32 weight blocks, 1×32 activation blocks), BF16 output. All prototype rows below are **hand-patched assembly**, launched through the capture bridge; no installed hipBLASLt source or AITER binding changes.

## Paired measurements

Each run shares one X/SX and 72 rotating W/SW slots across all four assembly rows; FlyDSL reads the same X and preshuffled W tensors, with its required scale format. The runner asserts byte equality and 72 distinct weight and scale pointers in every row (419.0625 MiB rotation, larger than MALL). Graph replay: 30 samples × 5 replays, two forward/reverse passes; outer row order reversed in runs 2 and 4. Values are medians and ranges of the four run medians; Δ is the median of the four per-run paired differences, not subtraction of rounded table entries. [Raw paired runs](results/), [verified summary](results/paired-summary.json), [runner](patches/rt.py), [driver](patches/experiment.sh).

| Chain / row | Change | Median µs | Range µs | Paired Δ µs vs its baseline (range) |
|---|---|---:|---:|---:|
| n512c `c5-nt` | Recorded final from `38ea1666dd1` | 10.326 | 10.321–10.333 | |
| n512c `c6-asr` | `aligned-scale-reads` | **10.190** | **10.186–10.205** | **−0.135 (−0.137 to −0.128)** |
| route512 chain B `r6-sps` | Recorded final before the n512c loop changes | 12.145 | 12.135–12.153 | |
| route512 chain B `r6-asr` | `aligned-scale-reads` | 12.019 | 12.003–12.027 | −0.129 (−0.132 to −0.121) |
| FlyDSL production tuned `t48x64x256_w1x4_nb5_sk1_bd2_xcd` | Production AITER call | 12.339 | 12.322–12.350 | |
| FlyDSL `…_nb9_sk1_bd2_xcd` | Best configuration in the n512c report | 12.077 | 12.060–12.090 | |
| FlyDSL `…_nb12_sk1_bd2_xcd` | **Fastest tested configuration in every current paired run** | **12.062** | **12.041–12.069** | |

The earlier n512c sweep covered tile sizes, ring depths, weight lookahead, split-K and store variants; nb9 and nb12 were its two best configurations. Both were remeasured here against the same buffers. Final minus the fastest FlyDSL row of each run: −1.866 µs (−1.883 to −1.850). This mechanical continuation does not claim a new exhaustive FlyDSL sweep.

Machine `cv350-tnndh2-b04-2.tnn.dcgpu`, MI350X gfx950, 256 CUs. Timing and profiling on **physical GPU 4**, PCI `0000:88:00.0`, logical GPU 0; correctness and fresh capture on shared physical GPU 7, logical GPU 1. All four timing runs and all six profiling runs pass the relaxed coordinator gate ([idle records](results/idle/)): GFX 0% and baseline 297,766,912 bytes VRAM before/after; any foreign contexts during sampling have zero VRAM and zero GFX counter growth. Run 2 has one such foreign context, allowed by the recorded gate. FlyDSL drift versus the previous paired medians stays below 0.22%, within the 2% discard threshold. Timing-run power medians 866–891 W, maxima 934–955 W, cap 1000 W; shader-clock medians 2194–2197 MHz. Telemetry is in every paired JSON.

## Implementation and FlyDSL comparison

[align_scale.py](patches/align_scale.py) applies one optimization, `aligned-scale-reads`, to each independent chain. The original specialized prologue forms the weight-scale address `panel + 4*lane + 256*(wave>>1) + (wave&1)`. Its odd waves read `ds_read_b32` at byte offset +1, although MFMA uses only the selected weight-scale bytes for the two K halves. The patch omits `wave&1` from the address, computes `8*(wave&1)` into otherwise dead `s79`, and inserts `v_lshrrev_b32` after the existing LDS-completion wait, before the activation-scale `v_perm` pair. MFMA continues to select bytes 0 and 2 through its immediate selectors. The aligned address, including every panel and K-tile offset, is divisible by four; the shift brings the desired odd-wave bytes 1 and 3 into positions 0 and 2. Other loaded bytes are unused.

The n512c emitter has 20 realignment blocks, one per K tile; the route512 loop has nine static full-tile realignment blocks across its prologue, loop copies and exit paths. The patch changes all of those blocks. Both inputs are existing exact-launch prototypes: M=1152 N=512 K=5120, MT64×48×256, 198 workgroups, WGM 6 / WGMXCC 8, GSU 1, beta 0, no bias/activation/scale-vector, alpha read at runtime. Their generic K-tail paths are outside this launch contract. The LDS size, VGPR budget, waits, barriers, loads, MFMA order and output stores are preserved.

This ports the validated [m1792n512 aligned-scale-reads step](../m1792n512/README.md), with a free SGPR in the existing specialized kernel rather than the whole-kernel generator's SGPR assignment. FlyDSL uses `ds_read_u8` and packs scale bytes with VALU ([AITER source, scale read path and tile step](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L928-L948)); its byte loads avoid this dword-alignment penalty. Our aligned dword plus shift is a different implementation of the same goal. n512c's existing `scale-preload` remains one separate optimization: the full scale panels are still copied to LDS once.

## Counter and thread-trace attribution

rocprofv3 PMC uses 24 eager launches over 72 slots, one variant per invocation because all four assembly kernels share a name; summary is the per-dispatch median after dropping the first three matching dispatches (23 retained). Raw counter CSV and command logs: [pmc/](results/pmc/).

| Counter per dispatch | route before | route after | n512c before | n512c after |
|---|---:|---:|---:|---:|
| `SQ_LDS_UNALIGNED_STALL` | 491,040 | **0** | 491,040 | **0** |
| `SQ_INSTS_LDS` | 241,560 | 241,560 | 241,560 | 241,560 |
| `SQ_WAVES` | 792 | 792 | 792 | 792 |

The number of LDS instructions and waves is unchanged; the unaligned stall is eliminated. This supports attributing the paired 0.13 µs gain to the aligned scale read.

rocprofv3 ATT traces warm eager dispatch 6 of n512c before/after, with decoder 0.1.6 and all shader engines enabled. [Before summaries](results/att/before/), [after summaries](results/att/after/). Clock 2.167/2.168 GHz; 92/108 sampled waves. Eager traces describe the instruction cost and remaining work; paired graph replay is the timing evidence. The different sampled wave sets and eager dispatch mode prevent treating phase differences as additive explanations of the graph-time Δ.

| ATT per-wave summary | Before | After |
|---|---:|---:|
| LDS instructions | 305 | 305 |
| LDS issue-to-next-issue mean cycles | 3054 | 2536 |
| LDS stall mean cycles | 1734 | 1238 |
| VALU instructions | 193 | 214 |
| MFMA instructions / mean cycles | 120 / 3365 | 120 / 3366 |
| Wave lifetime median cycles | 20830 | 20392 |
| First→last MFMA median cycles | 13660 | 13532 |
| Last MFMA→end median cycles | 1040 | 992 |

What remains in the aligned kernel: activation LDS-DMA issue 4311 cycles/wave, weight-load issue 3469, MFMA issue 3366, per-tile barriers 2612 and LDS issue 2536. The tail's store drain is 263 cycles/wave at `s_endpgm`, staging barrier 129, and the unchanged MFMA wait `s_nop 15` 64. The n512c graph-timeline study already attributes the ~1.2 µs inter-kernel gap and ~0.43 µs tail, and records slower alternatives: load-spread at S5/S6/S8 +0.08/+0.13/+0.22–0.29 µs; weight lookahead 4/5/6 instead of 3 +0.13/+0.28/+0.46; partial activation fill +0.13–0.60; later W(1) issue +0.17–0.27. Those experiments remain in [the predecessor report](../n512c/README.md); none is repeated as a new chain step here. The requested alignment port is complete, the final beats FlyDSL, and the remaining small prologue/tail ideas have low value relative to that earlier evidence.

## Validation and provenance

- [Strict probe](results/check.json): all four assembly rows pass on every slot; relative L2 0.001656431, zero bad elements, maximum error/bound 0.4760. Every element satisfies `2^-7*abs(ref) + 2^-10*rms(ref)`.
- All four rows pass **20-launch bitwise determinism** and are **bitwise equal to their baseline and production capture**, output digest `5899032ecee138c6`. The same checks pass across all 72 slots in every timing run. FlyDSL tuned/nb9/nb12 pass strict correctness and 20-launch determinism on GPU 7.
- [Negative controls](results/negative.json): rolling the weight-scale bytes by one makes all four assembly rows fail (relative L2 1.188412, 293,739 bad elements); both best FlyDSL configurations fail (relative L2 1.171955, 587,366 bad elements). Baseline and aligned negative outputs also agree bitwise.
- [Input hashes](results/input-hashes.json) identify the measured asmlab source files, scripts and assembly. [Kernel hashes](kernels/SHA256SUMS) identify all four kernels. Regenerated n512c `c5-nt.s` exactly matches the n512c recorded SHA256 `d7c6cb9b2a603744b0fb28d529ffdb00c0bf8cd9660ae1677cc7a811d326f44d`.
- n512c source `38ea1666dd1` is the baseline; prototype packaging starts at `900af029972` (m1792n512). Source checkouts were clean before the added `m512/align512/` artifacts. The only measured assembly changes are the address construction and scale shifts described above. After measurement, copied scripts receive SPDX headers, the gate gains failure exit status, and the driver gains the verification summarizer; [final source hashes](results/final-source-hashes.json) identify these packaging changes.
- Immutable environment image `sha256:df83b29343f4cb320331a20965bac6567fba98970f3f0f4e941f333ba1f27784`; directly linked hipBLASLt develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`, installed at `/opt/rocm`, library SHA256 `5a87cb012928af4c2d2e089b860deffb256e825fd9a78004048dfe021cb80fdd`. All 2,055 installation files pass the audit; no alternate hipBLASLt path environment variables. [Environment audit](results/environment-audit.json).
- AITER contextual revision `78f416704fa989cc9db3765bcdccc10f89e8afb8`, manifest `87cc6eb4314861766ab2d7c15d837687c00dfdf31913167cdfeca31b3598f72d`; vLLM `ef674770b017ce5e59f358e7472fc785aeb329c1`, manifest `4f087956d58b1ae9d48fabb05d6b4f9765b61e0619dcf50428e2b2123c19dddc`; benchmark's materialized tree including archived differences, manifest `fcc9dd549fcaccd338681ad8e4e28970f3a31366eea93dbb5b9cb3619ee361cf`. These exact read-only exports pass their audits; commit labels alone do not identify them. FlyDSL 0.4.0; asmlab `62827327` with the round7 fixture, exact measured files in the input-hash manifest.

## Reproduction and artifacts

[patches/build.sh](patches/build.sh) regenerates both pairs from route512 `r6-sps.s`; rebuild that input with `m512/route512/build.py` using the existing generated tile48 input on this prototype branch. It invokes the unchanged n512c emitter for S10/D3/BWL/EPI=1/STNT=1, then the alignment patch. No assembly files are added to the prototype commit; the four generated hashes are retained.

Use a task-owned container with timing GPU 4 and dev GPU 7, the round7 asmlab environment and a fresh production capture at `results/cap/hipbmm`. [experiment.sh](patches/experiment.sh) runs the strict probe and negatives on GPU 7, four paired timings and PMC/ATT on GPU 4. [summarize.py](patches/summarize.py) verifies correctness, distinct slots, timing gates and FlyDSL drift, then writes the paired summary. Raw captures, decoded ATT wave JSON, code objects and trace databases remain in the task-owned remote `round7/align512`; compact timing JSON, counter CSV, ATT summaries and gate records accompany this report.

The residual performance result is 10.190 µs versus FlyDSL best 12.062 µs; removing the unaligned weight-scale read accounts for a further 0.135 µs of the n512c improvement.
