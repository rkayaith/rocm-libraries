# Native generated MXFP8: descriptor M=1152, N=512, K=5120

Final generated 10.354254 us, hand 10.318214 us, paired gap +0.036040 us; FlyDSL 12.106779 us. The final exceeds the 0.020 us numerical target; measured hand diagnostic costs and their limits are reported below.

PyTorch X=[512,5120], W=[1152,5120], Y=[512,1152]. Shape numbers elsewhere are hipBLASLt descriptor dimensions.

Source candidate `a44ba76f0436aefe5cffb40cd471c9c626e7fdd2` on mxopt-v7. All 46 generated kernels pass both requested PLSIN modes; MultipleBuffer resolves both requests to PLSIN0. The native K-partition fix is below the hack commits. SingleBuffer is legal, retains native PLSIN1, and its final fused-store comparison is reported below.

| Row | Added mechanism / parameter | Generated us | Paired previous us (%) | Hand us | Generated-hand us |
| --- | --- | ---: | ---: | ---: | ---: |
| [tuned](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/tuned-plsin1.s) | {} | 16.869 | -2.010 (-10.7%) | 16.666 | +0.203 |
| [base](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/base-plsin1.s) | {'MatrixInstruction': [16, 16, 128, 1, 1, 1, 3, 4, 1]} | 17.664 | +0.795 (+4.7%) | 17.471 | +0.193 |
| [preshuffle](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/preshuffle-plsin1.s) | AIHPBLAS-5998-preshuffle | 18.918 | +1.254 (+7.1%) | 18.735 | +0.183 |
| [registers](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/registers-plsin1.s) | preshuffle-to-registers | 45.166 | +26.242 (+138.7%) | 17.025 | +28.138 |
| [custom](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/custom-plsin1.s) | custom-store-epilogue | 44.781 | -0.365 (-0.8%) | 16.284 | +28.508 |
| [ring](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/ring-plsin1.s) | lds-ring | 23.555 | -21.226 (-47.4%) | 15.444 | +8.109 |
| [prologue](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/prologue-plsin1.s) | early-weight-loads | 23.036 | -0.519 (-2.2%) | 14.991 | +8.056 |
| [whole](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/whole-plsin1.s) | whole-line-output-store | 22.898 | -0.145 (-0.6%) | 14.829 | +8.067 |
| [decoupled](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/decoupled-plsin1.s) | ring-barrier-removal | 22.892 | -0.006 (-0.0%) | 14.584 | +8.308 |
| [special](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/special-plsin1.s) | specialized-prologue | 22.397 | -0.492 (-2.2%) | 13.726 | +8.671 |
| [direct](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/direct-plsin1.s) | direct-epilogue-entry | 22.054 | -0.343 (-1.5%) | 13.630 | +8.424 |
| [scale](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/scale-plsin1.s) | scale-preload | 20.508 | -1.546 (-7.0%) | 12.854 | +7.651 |
| [coalesced](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/coalesced-plsin1.s) | coalesced-lds-reuse | 20.416 | -0.089 (-0.4%) | 12.486 | +7.930 |
| [depth](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/depth-plsin1.s) | activation-lookahead | 13.431 | -6.986 (-34.2%) | — | — |
| [lookahead](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/lookahead-plsin1.s) | prefetch-lookahead | 13.473 | +0.038 (+0.3%) | 11.302 | +2.169 |
| [trim](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/trim-plsin1.s) | epilogue-trim | 13.437 | -0.032 (-0.2%) | 11.232 | +2.217 |
| [nt](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/nt-plsin1.s) | {'NonTemporalD': 4} | 13.393 | -0.043 (-0.3%) | 11.178 | +2.221 |
| [grouped](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/grouped-plsin1.s) | grouped-activation-prefetch | 13.026 | -0.368 (-2.7%) | 10.627 | +2.402 |
| [xcc](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/xcc-plsin1.s) | xcd-grouping | 11.757 | -1.272 (-9.8%) | 10.554 | +1.197 |
| [wide](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/wide-plsin1.s) | wide-row-activation-copies | 10.810 | -0.946 (-8.0%) | 10.431 | +0.376 |
| [compact](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/compact-plsin1.s) | AIHPBLAS-5999-compact-scales | 10.697 | -0.113 (-1.0%) | 10.390 | +0.306 |
| [copy](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/copy-plsin1.s) | copy-issue-order | 10.567 | -0.120 (-1.1%) | 10.318 | +0.248 |
| [setup](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/generated/setup-plsin1.s) | prologue-trim | 10.354 | -0.212 (-2.0%) | 10.318 | +0.036 |

Activation-lookahead.n512 independently deepens activation ownership from three to eleven stages and issues ten tiles ahead; prefetch-lookahead independently increases weight banks from three to four and distance from two to three. The new prologue-trim row removes native GR/local-write and LR/swap setup replaced by the full-row copy owner. Each row changes one feature. The archived hand source combines the two lookahead changes, so both surrounding hand rows are timed and no standalone hand activation-lookahead source is invented.

Final paired gaps by order: +0.036040 us, +0.041158 us, +0.028756 us. Comparator/sacrificial-copy noise bound: 0.031949 us. Maximum sampled power 995 W; standard windows apply.

The exact-launch static path has 1303 generated versus 1333 hand instructions (-30). Both execute 120 MFMAs, 144 global input loads, 322 LDS reads and two output stores. The original +307-instruction difference has been reduced through bounded fixed LDS frames, a fixed SB panel base, removal of proven-redundant SRD remaining-span updates and scale dependency waits, one cached XCD mapping, packed epilogue arithmetic, dead prologue setup removal and two redundant barriers. Native fallback and generic feature paths remain available. Static counts are not a hardware trace or an instruction latency model.

All 232 accepted kernels regenerate byte-identically across seven case studies; no accepted chain needs retiming. All 21 consolidated prefixes reproduce eligible own rows and accepted rows. The inherited MT128 ring internally uses register-delivery helpers without listing that dependency, so those accepted rows are checked from the register-owner prefix onward. All 46 all-off parameter configurations match the minimal fixed native generator. Python compilation, pyflakes, assembly and hazard checks are retained with exact hashes.

The parameter-only tuned control uses no-split MT32 by 64, while the archived hand tuned control uses StreamK. The exact XCD rectangle row maps a grid of 240 launch positions, with unused positions terminating before input loads. ActivationFuncCall remains False.

Per-hack module and hook inventory:

| Hack | Module lines before/after | Added/removed | Hook sites before/after | Longest hook line before/after |
| --- | ---: | ---: | ---: | ---: |
| AIHPBLAS-5998-preshuffle.n512 | 147/173 | +26/-0 | 11/14 | 115/115 |
| preshuffle-to-registers.n512 | 381/488 | +112/-5 | 37/46 | 160/160 |
| custom-store-epilogue.n512 | 62/133 | +71/-0 | 2/4 | 126/126 |
| lds-ring.n512 | 793/1071 | +283/-5 | 27/37 | 116/116 |
| early-weight-loads.n512 | 0/87 | +87/-0 | 0/5 | 0/130 |
| whole-line-output-store.n512 | 135/189 | +54/-0 | 5/6 | 141/141 |
| ring-barrier-removal.n512 | 0/10 | +10/-0 | 0/2 | 0/152 |
| specialized-prologue.n512 | 468/521 | +58/-5 | 13/13 | 128/128 |
| direct-epilogue-entry.n512 | 0/33 | +33/-0 | 0/2 | 0/103 |
| scale-preload.n512 | 129/177 | +49/-1 | 13/15 | 118/118 |
| coalesced-lds-reuse.n512 | 0/18 | +18/-0 | 0/2 | 0/144 |
| activation-lookahead.n512 | 111/122 | +11/-0 | 9/10 | 122/122 |
| prefetch-lookahead.n512 | 104/111 | +8/-1 | 12/13 | 134/134 |
| epilogue-trim.n512 | 451/457 | +7/-1 | 16/17 | 120/127 |
| grouped-activation-prefetch.n512 | 0/10 | +10/-0 | 0/1 | 0/292 |
| xcd-grouping.n512 | 0/56 | +56/-0 | 0/2 | 0/127 |
| wide-row-activation-copies.n512 | 0/98 | +98/-0 | 0/3 | 0/128 |
| AIHPBLAS-5999-compact-scales.n512 | 250/278 | +29/-1 | 20/23 | 124/124 |
| copy-issue-order.n512 | 74/77 | +3/-0 | 2/3 | 109/144 |
| prologue-trim.n512 | 229/240 | +14/-3 | 9/10 | 133/133 |

The LDS-ring and register variants contain a separate exact MT64 by 48 owner with disjoint PLR operand banks and untouched native fallback. Fixed activation read frames reuse otherwise unused native LR slots, avoiding additional VGPR pressure; all DS immediates remain within 16 bits. Shape/configuration predicates live in the owning hacks. There are no new optimization proposals.

Reproduction uses the frozen runtime and driver assets under drivers/. Mount the candidate source at /workspace/checkout and the pinned /opt/rocm read-only, build asmlab/shim/build.sh, source patches/env.sh, generate the chain and run the host batch driver on physical GPU 5 under a new explicit grant. Generation also needs the pinned rocIsa directory on PYTHONPATH. All per-call work is timed; quantization and layout preparation are outside the call for every comparator. The host driver enforces ownership, idle state and the 50 GiB root floor.

All final kernels were generated through native hooks. Finished generated assembly was never patched. Value-preserving edits to archived hand sources exist only as separately labeled, fully validated cost probes explicitly requested by the coordinator; they do not replace the hand reference. No branch is pushed.

Final SingleBuffer comparison (same complete three-order set):

| Configuration | Median us | Paired vs MultipleBuffer custom us |
| --- | ---: | ---: |
| sb-custom | 10.338633 | -0.012792 |
| sb-fused | 11.715865 | +1.355509 |

Keep MultipleBuffer and custom-store-epilogue: native SingleBuffer PLSIN1 fused store is slower at the final paired comparison. SingleBuffer custom is measured only with requested PLSIN0; its requested PLSIN1 custom path emits duplicated direct-store labels inside native fused bodies and is excluded. Native SingleBuffer fused store fully validates in both requested modes. The production chain remains MultipleBuffer, which clears both PLSIN requests.

Measured per-difference costs on the unchanged hand kernel:

| Value-preserving hand probe | Paired cost us | Paired spread us |
| --- | ---: | ---: |
| [probe-lr-address](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/hand/probe-lr-address.s) | +0.086388 | 0.018367 |
| [probe-sb-address](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/hand/probe-sb-address.s) | +0.009878 | 0.020468 |
| [probe-residual-address](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/hand/probe-residual-address.s) | +0.007981 | 0.037938 |
| [probe-remaining-span](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/hand/probe-remaining-span.s) | +0.005960 | 0.017754 |
| [probe-scale-spacing](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/hand/probe-scale-spacing.s) | +0.072226 | 0.019744 |
| [probe-accumulator-clear](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/hand/probe-accumulator-clear.s) | -0.005815 | 0.015918 |
| [probe-scalar-epilogue](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/hand/probe-scalar-epilogue.s) | +0.010225 | 0.021931 |
| [probe-original-combined](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/hand/probe-original-combined.s) | +0.270779 | 0.013575 |
| [probe-register-allocation](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/hand/probe-register-allocation.s) | -0.009727 | 0.013081 |
| [probe-preload-guard](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/hand/probe-preload-guard.s) | +0.093524 | 0.017347 |
| [probe-late-output-addresses](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/hand/probe-late-output-addresses.s) | -0.011416 | 0.035311 |
| [probe-final-spacing-combined](https://github.com/rkayaith/rocm-libraries/blob/{TAG}/projects/hipblaslt/prototypes/mxopt/m1152-n512-k5120/kernels/hand/probe-final-spacing-combined.s) | +0.100144 | 0.014245 |

The address, SRD-span, scale-wait and scalar-epilogue costs were measured separately and in a combined probe before being removed from the generator. Costs smaller than their paired spread establish no independent timing effect; this applies to the small SB/span/accumulator/scalar-epilogue probes. The combined probe was measured directly. The retained guard probe places the argument loads/checks before activation prefetch, matching the placement that exposes their latency in the generated kernel; placing them after initial activation loads hides the delay and establishes no positive cost. The output-address probe moves the same 26 instructions without changing values or instruction count. The retained guard/spacing combined probe is measured directly. These costs are not summed to predict the final gap. The generated path also saves 30 static instructions overall, so this is a measured instruction-placement explanation with explicit limits, not a numerical parity claim.

The first complete order 2 was rejected because only the default comparator formed a slower stable timing band: 18.829/19.336/18.919 us, with within-order spreads below 0.3%. Aggregate loaded SCLK medians were 2393 MHz in all three orders, package power peaked below 1000 W against a 1400 W cap, and MCLK was 1900 MHz. These samples do not establish a causal clock or power explanation. The entire paired order 2 was repeated under the original timer and activity gate.

Captured HIP graphs contain exactly one kernel node and no other nodes for each of the 90 final comparators, including both generated PLSIN modes, hand rows, SingleBuffer diagnostics and hand cost probes. Native HIP graph enumeration is separate diagnostic instrumentation and adds no timer overhead. The graph gate records no foreign VRAM or GFX growth.

The final cleanup audit records the owned container stopped, physical GPU 5 idle with no active GPU workloads, and 662 GiB free on root. No foreign process was signaled.

Exact AITER/ROCm/image revisions, Python package archives, mapped-library hashes, frozen runtime hashes and per-comparator graph counts are recorded in drivers/evidence/source-provenance.json and results.json. The generator source measured at a44ba76f0436aefe5cffb40cd471c9c626e7fdd2 is identical to the delivered source; the delivery tip adds only case-study artifacts.
