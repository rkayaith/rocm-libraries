# unbundle2 status

2026-12-09T15:42:28.512363+00:00: DONE: complete validated measurement artifact b1a7ce7bda pushed; final reports generated from that artifact. Both current complete-chain sets have three accepted standard orders. All 52 rows pass strict FP32 in every rotating slot, 20× determinism, 300 stress, wrong-scale negative and head/tail guards. Seven new kernels compile and scan clean. All three task containers stopped; GPUs5/6 idle at baseline; root free space 295.82 GiB. Original final source hashes unchanged.

M=25600 N=32 K=6144: final 25.741 µs, paired Δ FlyDSL −0.433 µs. The original register row is split into full preshuffled-LDS unroll, register weights at unchanged depth, fourth stage and three-tile lookahead. The fourth stage is +0.025 µs (own spread 0.012, complete-chain optimization spread 0.137); the third weight depth is −0.011 µs (spread 0.037). No significant early-chain gain from deeper ring/lookahead; lean epilogue recovers the fourth-stage cost.

M=1152 N=128 K=5120: final 5.387 µs, paired Δ FlyDSL −2.379 µs. Full original-loop unroll −0.013; direct entry −0.415; scale distribution −0.102; unchanged-depth entry fill −0.173; fourth stage −0.008; three-tile lookahead −0.113 µs. Largest new split-row spread 0.034 µs; largest complete-chain adjacent spread 0.699 µs comes from the original early ring/reduction transition.

GPU6 initially rejected the wave-0-scale direct entry numerically, without a GPU fault: its inherited MXSA descriptor admitted one row. Corrected it to 5376 bytes to cover both scale rows, rescanned, and reran all checks and timings. Only the corrected accepted set is reported.

Herdr and Conductor skills read; one persistent SSH PTY/control socket used. No Conductor operation or reservation; no GPU7 activity and no other task container entered. mt16trim completion and stopped containers were checked before exposing GPUs5/6. Authorization ends about 23:15Z.
