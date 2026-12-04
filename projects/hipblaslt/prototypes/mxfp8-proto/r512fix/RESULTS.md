# r512fix: bounded route512 chain B, frozen-final hazards and report guard audit

BOUNDS AND DIAGNOSTIC WORK COMPLETE. The final bounds audit passes 169 obligations with zero unresolved, and all six diagnostic timing orders are accepted. Hazard-only report withdrawal and shipped-baseline footnote mapping are paused by coordinator instruction pending hazoracle verdicts; existing static counts and hazard timing results are provisional evidence, not a final withdrawal decision.

## Scope and dimensions

All M/N/K below are hipBLASLt descriptor dimensions: M = output/weight rows, N = activation/token rows, K = reduction size. The corresponding PyTorch operation is Y[N, M] = X[N, K] · W[M, K]ᵀ. The task corrects every reported M=1152 N=512 K=5120 chain-B row from its first three-stage ring, re-times the complete chain and its full-rotation continuation, guards frozen status and case-study finals, fixes five frozen status selections with static gfx950 hazard sites, and inventories static sites in other reported rows.

## Route512 bounds fix

The first overread is the R6 `t48-d2r3l` three-stage ring (`lds-ring`, c04). Its prologue fills K tiles 0–2; the last loop iteration prefetches nonexistent tile 20. X's SRD base advances by 256 bytes while the byte bound stays constant. The last activation row therefore reads 256 bytes past X. SX has the equivalent 256-byte scale-ring overread through `r6-spp`; `scale-preload` removes the live SX ring but inherits the X overread. The unused prefetch leaves output bits unchanged, which is why accuracy and determinism alone missed the fault.

- [fix_bounds.py](patches/fix_bounds.py) initializes each SRD to the remaining full row span and decrements its byte bound after every base advance. It handles generic and specialized X/SX prologues. The separately retained four-stage-ring diagnostic saturates an exhausted bound at zero, preventing a subsequent decrement from wrapping it.
- [chain.py](patches/chain.py), [reference.py](patches/reference.py) and [continuation.py](patches/continuation.py) produce bounded variants and apply the all-rules [hazscan.py](patches/hazscan.py) fix. Original shared kernels are read through a read-only mount.
- The complete main chain contains 20 rows, including the generated MT64x64x256 reference, the MT64x48x256 plain-layout base, every reported optimization and both aligned-scale endings. c12 is the generated-loop aligned-scale branch; c13 resumes from c11 and re-emits the loop. Its step Δ therefore uses c11 as the predecessor.

All 20 main-chain rows pass joint head and tail guards on X, SX, W and SW, strict accuracy, 20-launch determinism, 300-launch stress and bitwise equality to the production capture. All rolled-weight-scale negative controls fail. Every corrected main-chain assembly scans with zero sites. Guard checks use four rotation slots; the timing harness separately validates all timed slots before graph replay.

## Timing method and the earlier r6-asr result

Every paired order compares variants on the same buffers on physical GPU 4 (0000:88:00.0, logical GPU 0). Full rotation uses 48 slots; shared activations use 72 rotating weight/scale slots. Production is flanked by sacrificial copies in both forward and reverse directions. Each variant and pass runs for three seconds, and the last two seconds determine the median. Three different orders are required. Every order includes tuned FlyDSL and `t48x64x256_w1x4_nb9_sk1_bd2_xcd`, plus nb10 and nb12; FlyDSL best is the minimum in each paired run, and reported gaps are medians/ranges of paired differences.

The relaxed activity gate permits foreign idle contexts only with zero foreign VRAM and zero accumulated GFX-time growth during the run, checks GPU idle state before/after, and rejects tuned-FlyDSL drift above 2% from the preceding paired median. Raw per-pass power/clock measurements and gate samples are retained with accepted results.

Hazsweep's earlier fixed `r6-asr` result (13.29 µs vs FlyDSL best 12.38 µs under full rotation) corresponds to c12, not the later n512c ending c18. The new three-second c12 measurements must be compared to that row. c18 additionally includes the re-emitted loop, deeper prefetch, copy order, epilogue/store changes and aligned scale reads; comparing its time to the earlier c12 time would attribute unrelated changes to the bounds fix. Historical report values are shown only as historical values; their differences from new timings are not paired fix costs.

## Complete chain-B paired results

All six orders passed the activity, drift, correctness and determinism gates. Full rotation: c18 11.928 µs vs FlyDSL best 12.463 µs, paired −0.524 µs (−0.558 to −0.506). Shared activations: c18 10.275 µs vs best 12.089 µs, paired −1.814 µs (−1.835 to −1.783). The largest sacrificial-copy difference was 0.013 µs under full rotation and 0.007 µs under shared activations.

| Row | Historical report µs | Corrected full rotation µs | Paired step Δ µs | Corrected shared activations µs | Paired step Δ µs |
|---|---:|---:|---:|---:|---:|
| ref reference-MT64x64 | 18.96 | 19.505 |  | 18.858 |  |
| c00 chain-base | 17.84 | 18.307 | -1.198 (-1.211 to -1.168) | 17.940 | -0.918 (-0.920 to -0.909) |
| c01 preshuffle-to-registers | 16.38 | 17.780 | -0.527 (-0.560 to -0.464) | 16.474 | -1.479 (-1.484 to -1.459) |
| c02 lean-epilogue | 15.65 | 16.975 | -0.790 (-0.821 to -0.786) | 15.689 | -0.788 (-0.790 to -0.785) |
| c03 xcd-grouping | 14.49 | 16.294 | -0.675 (-0.683 to -0.671) | 14.611 | -1.078 (-1.085 to -1.055) |
| c04 lds-ring | 14.41 | 16.167 | -0.129 (-0.143 to -0.127) | 14.501 | -0.106 (-0.114 to -0.102) |
| c05 prologue-trim | 13.88 | 15.709 | -0.461 (-0.462 to -0.455) | 13.931 | -0.570 (-0.579 to -0.564) |
| c06 wide-output-store | 13.72 | 15.547 | -0.162 (-0.165 to -0.154) | 13.776 | -0.156 (-0.159 to -0.147) |
| c07 decoupled-weight-waits | 13.64 | 15.231 | -0.317 (-0.317 to -0.311) | 13.722 | -0.055 (-0.057 to -0.055) |
| c08 loop-trim | 13.62 | 15.212 | -0.022 (-0.024 to -0.010) | 13.694 | -0.027 (-0.040 to -0.021) |
| c09 specialized-prologue | — | 14.356 | -0.852 (-0.868 to -0.850) | 12.884 | -0.810 (-0.813 to -0.801) |
| c10 direct-epilogue-entry | 12.71 | 14.246 | -0.107 (-0.115 to -0.098) | 12.770 | -0.114 (-0.120 to -0.108) |
| c11 scale-preload | 12.13 | 13.466 | -0.780 (-0.793 to -0.772) | 12.178 | -0.594 (-0.595 to -0.587) |
| c12 aligned-scale-reads-generated | 12.019 | 13.389 | -0.077 (-0.087 to -0.074) | 12.017 | -0.161 (-0.162 to -0.160) |
| c13 lds-read-prefetch | 11.42 | 12.604 | -0.862 (-0.868 to -0.852) | 11.475 | -0.705 (-0.711 to -0.699) |
| c14 prefetch-lookahead | 10.54 | 12.072 | -0.529 (-0.541 to -0.529) | 10.583 | -0.889 (-0.903 to -0.885) |
| c15 copy-issue-order | 10.46 | 12.216 | +0.135 (+0.132 to +0.144) | 10.505 | -0.076 (-0.080 to -0.068) |
| c16 epilogue-trim | 10.37 | 12.151 | -0.059 (-0.065 to -0.056) | 10.466 | -0.041 (-0.043 to -0.036) |
| c17 output-store-hint | 10.31 | 12.088 | -0.053 (-0.063 to -0.044) | 10.403 | -0.061 (-0.065 to -0.060) |
| c18 aligned-scale-reads | 10.19 | 11.928 | -0.179 (-0.180 to -0.160) | 10.275 | -0.126 (-0.132 to -0.126) |
| fly_tuned | — | 12.512 | | 12.373 | |
| fly_best | — | 12.463 | | 12.089 | |
| prod | — | 25.802 | | 24.324 | |

The generated-loop c12 `r6-asr` branch is 13.389 µs under full rotation, paired +0.935 µs (+0.924 to +0.945) against best; its earlier hazsweep gap was +0.91 µs. Its shared-activation time is 12.017 µs, paired −0.073 µs (−0.091 to −0.044). The sustained results therefore agree with the earlier r6-asr comparison; c18 belongs to the later chain ending.

## Full-rotation continuation

The eight-row continuation completed all six accepted paired orders. Its compact-scale ending is 10.712 µs under full rotation vs best 12.401, paired -1.686 µs (-1.689 to -1.680); shared activations: 9.860 vs 12.062, paired -2.198 (-2.216 to -2.192). All eight rows passed both joint guards, strict, 20-launch determinism, 300-launch stress, production bitwise checks and negative controls.

| Row | Historical report µs | Corrected full rotation µs | Paired step Δ µs | Corrected shared activations µs | Paired step Δ µs |
|---|---:|---:|---:|---:|---:|
| c18 aligned-scale-reads | 10.19 | 11.881 |  | 10.252 |  |
| a1 grouped-activation-prefetch | — | 11.299 | -0.583 (-0.594 to -0.564) | 10.011 | -0.243 (-0.249 to -0.241) |
| a2 row-complete-copies | — | 11.280 | -0.036 (-0.044 to -0.010) | 10.023 | +0.012 (+0.005 to +0.013) |
| a3 copy-issue-order | — | 10.939 | -0.334 (-0.350 to -0.315) | 10.049 | +0.030 (+0.026 to +0.030) |
| a4 prefetch-lookahead | — | 10.956 | +0.018 (+0.008 to +0.046) | 10.005 | -0.044 (-0.055 to -0.041) |
| a5 xcd-grouping | — | 10.855 | -0.101 (-0.118 to -0.100) | 9.974 | -0.028 (-0.040 to -0.019) |
| w5 wide-row-activation-copies | — | 10.747 | -0.108 (-0.109 to -0.103) | 9.961 | -0.012 (-0.017 to -0.006) |
| w5c compact-scales | — | 10.712 | -0.035 (-0.038 to -0.035) | 9.860 | -0.104 (-0.104 to -0.099) |
| fly_tuned | — | 12.480 | | 12.345 | |
| fly_best | — | 12.401 | | 12.062 | |
| prod | — | 25.751 | | 24.319 | |

## Five frozen status hazard fixes

The exact frozen status assemblies for M/N/K 1152/32/5120, 1792/32/5120, 25600/32/6144, 4096/128/1280 and 1152/128/5120 contain 62, 62, 111, 61 and 63 sites respectively. These are non-M0 rules: VALU→EXEC/rwlane, VALU→SGPR/VALU, VALU→permlane and VALU→MFMA-source windows. No dead-path exemption is assumed.

[hazard_finals.py](patches/hazard_finals.py) verifies each frozen retime48b assembly SHA256 and compares it with hazsweep's originals. None matches an earlier hazsweep original hash, so `hazscan.fix` is applied directly to the exact frozen bytes. All five fixed variants scan with zero sites. Guard validation includes frozen and fixed variants, strict accuracy, 20-launch determinism, 300-launch stress, negatives, and bitwise fixed-vs-frozen equality in every positive guard invocation. [hazard_timing.py](patches/hazard_timing.py) pairs fixed, frozen, production, sacrificial flanks, tuned/best FlyDSL and any frozen-manifest extra candidates in three orders with full rotation and three-second sustained windows, including the capped M=25600 N=32 K=6144 shape.

## Guard and static scope

The final inventory has 132 launch variants: the frozen 48 status selections, nt2048 selections, superseded status kernels, earlier case-study finals and original route512 rows. Known overreading route512 variants are substituted by bounded counterparts for the final guard sweep; the complete hazard-clean main chain is audited separately. The eight-row full-rotation continuation has its own validation and timing records.

[static_required.py](patches/static_required.py) uses the coordinator's chaincap-a and chaincap-b report manifests for capped chains, the uncapped studies' RESULTS.md-linked records and chain manifests, the frozen status/final inventory, and corrected r512fix rows. It scans exact assembly hashes or exact recorded compiled-object symbols and retains all rule counts, row mappings and sample sites. Any additional diagnostic scans are a separate supporting superset; they do not replace the report-row ledger. The prior static, withdrawal and shipped-baseline mappings remain provisional local drafts. They are excluded from this published bounds handoff while the coordinator’s hazard-only pause remains in force; this handoff makes no exhaustive hazard attribution claim.


## Corrected four-stage diagnostics

The two rejected four-stage diagnostics were corrected for X/SX SRD bounds and all software hazard rules under the explicit two-diagnostic authorization, then validated and re-timed against the exact corrected rows they were originally compared with: `x-d2r4l-ewb` against c07 (`r6-ewb`) and `x-r4-sps` against c11 (`r6-sps`). Each passed joint zero-pad head/tail guards, strict accuracy, 20-launch determinism, 300-launch stress, production bitwise comparison and negatives. All six sustained paired orders passed the activity and drift gates; one initial full-r1 attempt was discarded for foreign VRAM use. [diagnostic-summary.json](results/diagnostic-summary.json) binds the source hashes to all accepted orders.

| Diagnostic | Binding | Corrected comparison row µs | Corrected diagnostic µs | Paired diagnostic − row µs (range) | FlyDSL best µs |
|---|---|---:|---:|---:|---:|
| x-d2r4l-ewb | full | c07 15.202 | 15.491 | +0.289 (+0.276 to +0.293) | 12.410 |
| x-r4-sps | full | c11 13.446 | 13.567 | +0.118 (+0.107 to +0.139) | 12.410 |
| x-d2r4l-ewb | shared | c07 13.684 | 14.051 | +0.366 (+0.361 to +0.370) | 12.067 |
| x-r4-sps | shared | c11 12.137 | 12.504 | +0.367 (+0.363 to +0.367) | 12.067 |

Both variants remain slower than their comparison rows. The historical approximately +0.39 µs shared-binding claim can be replaced by these corrected paired deltas; the full-rotation costs differ and are listed separately.

## Additional bounds findings during the final sweep

The first four-stage bounds clamp reversed the operands of `s_cselect_b32`: on gfx950, `s_sub_u32` sets SCC on borrow, so a saturated remaining bound must select zero when SCC is set. The corrected form is `s_cselect_b32 s[SRD+2], 0, s[SRD+2]`. The reversed form zeroed valid bounds and retained unsigned underflow, causing guard faults. Both diagnostics were regenerated with the correction and then passed zero-pad joint head/tail guards, strict accuracy, 20-launch determinism, 300-launch stress, production bitwise checks and negatives before timing. No timing using the reversed clamp was accepted; [saturation-correction.json](results/saturation-correction.json) preserves the correction evidence.

The legacy M=1792 N=32 K=5120 compact-scale kernel `remeasure/kernels/m32/lean-pc.s` faults at the exact SW mapped end; the current frozen status final and the later `m32b-prsL` case-study final pass. The compact K step advances the SW SRD by 8 bytes while a 16-byte LDS-DMA load and descriptor bound remain live; the expected last-row overread is 8 bytes. [compact_bounds.py](patches/compact_bounds.py) keeps the descriptor synchronized with the remaining compact row and split-start spans. Isolated 0/7/8/16-byte SW padding probes confirm exactly 8 bytes: 0 and 7 fault, while 8 and 16 pass. The corrected kernel passes zero-pad joint head/tail guards, strict accuracy, 20-launch determinism, 300-launch stress and negatives, and is bitwise equal to the original with 8-byte joint padding. [compact-bounds-proof.json](results/compact-bounds-proof.json) binds these probes to the exact original and fixed hashes. The report’s M=1792 N=32 K=5120 compact-scale diagnostic claim of +0.01 µs alone on the lean-epilogue kernel has not been re-timed with this bounds correction and must be withdrawn pending a corrected timing. The separate +0.03 µs preshuffle diagnostic is not attributed to this source. No hazard-only changes are added to this legacy correction.

The older M=1152 N=128 K=5120 `remeasure/kernels/m128/dtv.s` failed strict checking in the sweep because the launch reconstruction changed the historical `numWG=144` argument to the padded launch grid of 160. [legacy_finals.py](patches/legacy_finals.py) now preserves the recorded `numWG` independently of the launch grid, and the exact-launch recheck passes head/tail guards, strict accuracy, 20-launch determinism, 300-launch stress and negatives. This was a reconstruction error, rather than a demonstrated source overread. The current frozen final and both later m128 finals pass their guards and strict checks.

## Final bounds audit and handoff

[bounds-guard-ledger.json](results/bounds-guard-ledger.json) audits 169 obligations: 132 resolved final-inventory selections, 20 main-chain rows, eight continuation rows, five previously completed frozen fixes and four diagnostic rows. Every obligation has passing head, tail and negative evidence bound to its exact source SHA256 and shape; positive evidence requires strict accuracy, 20-launch determinism and 300 stress launches with zero mismatches. The legacy M128 launch additionally requires the recorded `numWG=144`. Failed archival checks are retained separately, and corrected rows substitute the exact fixed bytes. The audit reports zero unresolved obligations.

The only newly confirmed out-of-bounds source outside route512 is the legacy compact SW diagnostic above. [bounds-unretimed-report-numbers.json](results/bounds-unretimed-report-numbers.json) records its +0.01 µs report claim, original/fixed hashes and issue. No new timing was collected for this compact diagnostic because the active authorization limited further re-timing to the two four-stage diagnostics. The requested hazard-only withdrawal list and shipped-baseline footnote mapping remain paused pending coordinator clearance; accepted peer ledgers do not lift that pause.

## Environment, artifacts and disk incident

The pinned image is `sha256:df83b29343f4cb320331a20965bac6567fba98970f3f0f4e941f333ba1f27784`; hipBLASLt develop is `e20e1a01de21200e6f926f13deddd8243dcd2d6c`; mapped hipBLASLt library SHA256 is `5a87cb012928af4c2d2e089b860deffb256e825fd9a78004048dfe021cb80fdd`; AITER is `78f416704fa989cc9db3765bcdccc10f89e8afb8`; FlyDSL is 0.4.0. [provenance.py](patches/provenance.py) records full input manifests, source-tree difference manifest hashes, environment audit and final task-script hashes. Assembly hashes and exact launch arguments identify prototype bytes independently of source commit revisions.

The coordinator paused work after the shared root filesystem filled. Only this task's initial duplicate captures were removed; the task container was stopped, and work resumed only after explicit coordinator authorization. Captures and original kernels are now read through read-only shared mounts; no captures or original kernels are copied. Orchestration checks root free space before every batch and pauses below 100 GiB. GPU 7 was not used. The committed handoff contains scripts, launch/hash manifests and small evidence files; generated assembly, captures and caches stay out of the commit.

A first timing-parser attempt was superseded because the real-FlyDSL timing check omitted a determinism field. The runner now executes explicit 20-launch real-FlyDSL determinism checks, and every accepted timing gate requires correctness and determinism for all compared variants. Superseded results remain separately named and are excluded from accepted summaries.
