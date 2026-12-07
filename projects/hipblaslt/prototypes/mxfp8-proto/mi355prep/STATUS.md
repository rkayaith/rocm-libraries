# MI355X preparation status

DONE: tasks A, B and C for the eight chainset shapes on physical GPU 7. D/E, n32chain and large-N shapes belong to mi355gen on GPU 6.

Completed at 2026-12-07T23:00:42.281643+00:00. The persistent SSH connection authenticated after the expected SUT delay and was reused for every remote command and transfer. Earlier blocked-checkpoint claims are superseded.

Task A passed complete installed-file, AITER clean-source, frozen assembly-source, Torch mapped-library and strict hipb_mm/FlyDSL smoke audits. ENV_READY.md was published when acceptance passed and gives the reusable immutable image/prefix and exact independent GPU 6 setup.

Task B passed eight live FlyDSL configuration comparisons and captured eight fresh shipped defaults. Only M=1152 N=512 K=5120 changed default kernel selection relative to MI350X (MT128x64x128 instead of MT64x64x256).

Task C passed 24 accepted paired orders (three per shape), full per-slot FP32 checks, 20 deterministic repetitions, 300 stress launches, wrong-scale negatives, unmapped input head/tail guards, full X/SX/W/SW rotation, activity checks and 2% FlyDSL drift gates. All eight final kernels beat FlyDSL in their accepted paired sets.

M=1152 N=2048 K=5120 exceeded the 1330 W conservative cap trigger. M=1152 N=512 K=5120 and M=25600 N=32 K=6144 retained their frozen sustained requirement despite staying below that trigger. Power samples and the exact-limit distinction are in RESULTS.md/results.json.

M=25600 N=32 K=6144 required five timing-attempt discards because FlyDSL formed a slower band outside the 2% drift gate. Its final third order passed on attempt five, completing the matching band. Rejected raw data, activity traces and observed or explicitly reconstructed decisions are retained. Existing telemetry was inspected using gpu-perf-debugging: aggregate loaded SCLK is similar in both bands; the cause and per-dispatch clock matching remain unestablished. No benchmark method or GPU controls were changed.

Only the owned container was stopped and audited: 5b54880e26e5e79726ff25cd831c3318dca38b89209c2d945b7a69a01771b540; running=false, GPU 7 busy=0, no running GPU processes. Root free space after stop was 109089583104 bytes, above the 53687091200-byte floor. Shared immutable image, ROCm prefix, environment source/tools and Python archives are preserved for mi355gen.

Exact assembly and fresh default disassembly links use immutable kernel commit 5593bcc34de246d9eab360abc27e6c86fd970b93. All 121 Git assembly blobs match the frozen SHA256 identifiers. Captures, binaries and caches remain outside Git. The main REPORT.md was not edited.
