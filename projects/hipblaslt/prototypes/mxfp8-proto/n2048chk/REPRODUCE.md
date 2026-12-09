# Reproduce n2048chk

Shape uses hipBLASLt descriptor M=1152, N=2048, K=5120; PyTorch Y[N,M]=X[N,K]@W[M,K].T. Physical GPU7 on smci355-ccs-aus-n15-17 only. Verify current authorization and the idle/foreign-activity gate before GPU work.

Create an independent task root and container with drivers/start.sh 7, pinned immutable image and read-only ROCm prefix. Synchronize all task sources before installation. Legacy capture must match the finalchk2 pinned snapshot; copy it into the task-owned legacy-cap directory. Kernel source bytes and parent differences are pinned in input-audit.json and specs/source-audit.json.

Run drivers/scan_manifest.py specs/complete-manifest.json with the CI LLVM, then drivers/extended_batch.py specs/complete-manifest.json on the host with SPECFIRST_GPU=7 and an authorized SPECFIRST_DEADLINE. Extended checks repeat strict FP32 at every slot, test forward/reverse/random slot orders, vary stress strides and offsets, and use an independent stream of same-task matrix multiplies for concurrent-load correctness testing. Every attempted output and gate is retained. Rejected diagnostic outputs are retained; the extended supervisors continue to the next prescribed order.

Run drivers/batch.py specs/unaligned-chain.json for a complete three-order paired set, identical buffers for all kernels and FlyDSL vLLM configuration, >400 MiB full rotation, sacrificial copies around the selected default, 3-second sustained windows measured over the final 2 seconds. Every reported kernel gets strict FP32 at every slot, 20 determinism repetitions, 300 stress launches, wrong-scale negative and input head/tail guard probes.

The isolated direct-terminal candidate changes only the terminal dispatch: run all 24 final-tile MFMAs, then enter the already existing direct BF16 store. All instructions before dispatch and the original fused and fallback bodies remain identical. It intentionally replaces the generator fused MFMA/read/store interleave and is labelled lean-epilogue if selected.

Stop the owned container with drivers/stop.py, render with drivers/render_n2048.py and publish only n2048chk sources/evidence. Captured buffers and binaries are excluded from Git.

Build the requested byte-read controls with drivers/build_unaligned.py. Run drivers/unaligned_batch.py specs/unaligned-controls.json for extended tests. These preserve PLR and SB reads. Run drivers/drain_batch.py specs/drain-controls.json for explicit latency/drain controls and drivers/preceding_batch.py specs/preceding-controls.json for 5,000 random-order every-slot rounds under independent same-task compute load. All GPU supervisors must run sequentially. A passing short validation or diagnostic delay does not override an extended failure.

Build and run fullwait-controls with drivers/build_fullwait.py and drivers/fullwait_batch.py. These change every partial LGKM wait to zero, either alone or alongside zero global-load waits, on the original fused and direct parents. Each receives 3,000 every-slot rounds in three orders plus 50,000 stress launches per order. This tests the output LDS read/store frontier in addition to the already complete loop frontiers.

The final fullwait supervisor first runs drivers/panel_batch.py specs/panel-controls.json, then its own fullwait orders. Panel controls retain the previously tested ordinary SA publication and replace all four SB direct-to-LDS rounds with ordinary register loads and completed LDS writes. The benchmark supervisor considers panel and fullwait survivors and benchmarks a complete chain only after every prescribed extended order passes. If no survivor exists, it runs the prepared SRD/M0 lifetime controls. MFMA delay31 has only the recorded drain trials unless an explicit additional mfma31 batch exists.

After the conservative survivor paired set, drivers/lifetime_finish.py runs the SRD/M0 lifetime controls for3000 every-slot rounds and50k stress/order, then an independent three-order endpoint timing set if a lifetime control survives and sufficient authorization time remains. These are supplementary diagnostic controls; the original paired chain is unchanged and no control is promoted merely because it passes conservative waits.

The final lifetime sources start from epilogue_overlap_lgkm0 (complete LGKM waits) and add global completion before updating weight/activation SRDs or m0. This keeps output completion fixed while testing asynchronous input-resource lifetime. The endpoint timing cutoff is23:07Z so the owned container can be stopped within authorization.
