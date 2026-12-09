# mt16trim status

2026-12-09T15:30:28.397027+00:00: Both shapes have complete accepted three-order paired sets, every-slot strict FP32, 20× determinism, 300 stress, negative and head/tail checks. All 32 nondefault sources rebuild byte-for-byte and static scans have zero unmatched hazards. CPU default/source audit passed, including 14,841 AITER source hashes. All three owned containers stopped. Preparing the immutable artifact and report commits.

Removal screen: the six intermediate steps were removed before kernarg-preload-loads; final comparisons are in results/decisions.json. Specialized-prologue has a consistent paired gain and remains. Coordinator requested separate LDS-preshuffle and register rows; both are built, validated and included in the final paired sets. The initial LDS prototype was rejected because m0 counted the buffer immediate twice; the corrected build passed all checks before timing. Preliminary screen data is excluded from publication.

Latest authorization was confirmed by the coordinator: GPUs 5/6/7 until about 2026-12-09T23:15Z. Only physical GPU5 (M=1152) and GPU6 (M=1792) were used, with N=32, K=5120 in hipBLASLt descriptor dimensions. Gates maintained idle/baseline foreign activity and ≥50 GiB root free space. Herdr and Conductor skills read; no Conductor operation or reservation required.

2026-12-09T15:31:41.534027+00:00: DONE. Artifact commit 698ff6006d9ee5d833fbcf1bcb07434e83ec38cd. The six-step removal matches the previous final at both shapes; specialized-prologue retained with consistent direct paired gains. LDS-preshuffle and register steps remain separate. Final µs: 1152=5.192, 1792=5.277. All strict validation, static scans, exact rebuild and three-order gates pass; all three containers stopped.
