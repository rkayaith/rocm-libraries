# align512 status

Assigned timing physical GPU 4 (PCI 0000:88:00.0), shared development physical GPU 7. hipBLASLt M=1152 N=512 K=5120; PyTorch Y[512,1152] = X[512,5120] @ W[1152,5120].T.

Remote task-owned container `rkayaith-aiter-custom-hipblaslt-image-proto-r7-align512`, workspace `round7/align512`. Immutable round7 image and source exports reused; mutable asmlab, caches, captures and results isolated. Container ownership/mount/device audit and 2,055-file /opt/rocm installation audit passed. GPU 4 idle at 297,766,912 bytes VRAM before work. Relaxed coordinator gate applies to foreign idle zero-VRAM KFD contexts.

Port prepared for both n512c c5-nt and route512 chain B r6-sps. Validation and measurement completed below.

Completed: strict probe, 20-launch determinism, bitwise equality to baseline/production, negative controls; four repeated paired GPU 4 runs; PMC and ATT on GPU 4. n512c 10.326 → 10.190 µs, Δ −0.135 (−0.137 to −0.128); route512 12.145 → 12.019, Δ −0.129 (−0.132 to −0.121). FlyDSL best nb12 12.062 (12.041–12.069); final minus best −1.866. Unaligned LDS stall 491,040 → 0 for both. All ten timing/profiling gates PASS; FlyDSL drift below 0.22%. RESULTS.md and reproducible prototype artifacts complete.
