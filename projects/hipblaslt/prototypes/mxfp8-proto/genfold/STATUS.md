# genfold status

Both original chain fixes are generated and measured using the existing flags. No generator changes are delivered. The requested flag/naming refactor was canceled and its unpublished commits are excluded from the delivery history.

CPU generation/assembly, parent diffs and source identity checks pass for all 80 corrected row/mode kernels. Both final modes remain byte-identical to genpilot5 (N32) and genpilot7 (N128). All 70 flagged sources have zero hazard sites; ten inherited baseline sources retain byte-identical original sites. All-off checks and secondary M8192 preservation checks pass.

GPU4 (M=4096, N=32, K=1280) and GPU5 (M=4096, N=128, K=1280) passed strict FP32 on every slot, 20 determinism repeats, 300 stress launches, wrong-scale negative, head/tail guards and all five generic probes in both modes. All three complete paired standard-window orders pass the activity/drift gates. N32 final mean 3.106 µs versus FlyDSL 3.489 µs and default 8.579 µs. N128 final mean 3.946 µs versus FlyDSL 4.907 µs and default 9.653 µs.

N128's new entry_fill row improves by 0.0166 µs, followed by a 0.2194 µs weight_window gain. N32 entry_fill costs 0.1777 µs and is required by weight_window, which gains 0.4972 µs. Exact three-order deltas and native dependency gates are retained. CPU default disassembly export is fixed and complete. Both owned containers are stopped. Immutable artifacts committed as a006f8c86a63a5880d5434a647cbdbfdeba31a41. Accepted report committed as 15ca00e82e39b009212f2a3dd64636e027f1e0e3 and pushed to rkayaith/mxfp8-proto. All 42 immutable remote kernel links return the expected bytes; all 40 generated SHA256 hashes match. No GPU work remains. Both containers are stopped. The single DONE notification follows final remote-ref verification.
