# s4096fix status

DONE: scoped fixes, validation and paired remeasurement completed for all 19 experimental kernels at hipBLASLt M=4096 N=32 K=1280 (PyTorch Y[32,4096] = X[32,1280] @ W[4096,1280].T). [RESULTS.md](RESULTS.md) contains the correction table for all 12 audited delta claims at 10 REPORT locations and the per-variant paired results. All optimization conclusions survive; replace the old numeric claims with the corrected medians/ranges.

Each kernel receives one single-dword M0→LDS-DMA `s_nop 0`; the 17 short-MFMA-wait kernels additionally receive one `s_nop 2` before the first accumulator read, giving a shortest wait of 12. All 19 have zero in-scope sites and retain the 185 inherited/shipped-example scanner positives per the coordinator's explicit scope clarification. Every original SHA matches its historical timing record, and every other original byte is unchanged.

All 19 pass strict probe checks, 20-run determinism, direct bitwise comparison with the unfixed kernel, wrong-scale negatives, and zero-padding head/tail unmapped-input guards without faults. All four batches have three accepted timing orders with forward/reverse passes and sacrificial copies flanking production. Timing preserves the original binding and 80 weight slots (400 MiB FP8 rotation) on explicitly assigned GPU 7. Maximum power 639 W; maximum FlyDSL drift 0.177%; accepted timing runs have zero foreign VRAM/GFX growth. Three rejected guard observations were repeated and excluded.

The task container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-s4096fix` is stopped (`exited`). Only task-owned processes/resources were controlled. No captures or original kernels were copied. Remote root has 137 GiB free at completion, above the 100 GiB batch gate.

Prototype branch: `rkayaith/mxfp8-proto`, based on `f127910f848` before this task's commit. The report's main-chain/final records are outside these 12 corrections; the coordinator can apply the replacement values and the explicit isolated-padding-variant wording from RESULTS.md.
