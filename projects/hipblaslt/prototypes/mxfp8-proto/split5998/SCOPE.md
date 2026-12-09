# Completed scope

For all six shapes insert a built COL16_4R16 through-LDS AIHPBLAS-5998-preshuffle step before preshuffle-to-registers; choose an earlier position if it gives the full layout benefit. Preserve all final source hashes in input-audit.json.

- M={4096,8192}, N=32, K=1280; M=4096, N=128, K=1280; M=5120, N=32, K=2048: build full k-loop-unroll4 before lds-ring if it can exist without all-K ring; otherwise provide source evidence of the dependency and describe the combined row explicitly.
- M=1152, N=2048, K=5120: separate decoupled barriers, LDS-read prefetch and lookahead from the existing prefetch-lookahead row, in the order each shows its benefit.
- M=1152, N=512, K=5120: separate decoupled barriers from LDS-read prefetch.
- M={4096,8192}, N=32, K=1280: build and measure prefetch-lookahead and entry-fill independently; keep their combined row only if one individual step loses and their pair gains, and report both singles.

Every reported row requires a built kernel with strict FP32 checks at every slot, 20 deterministic repetitions, 300 stress launches, wrong-scale negative checks, head/tail guards and hazard scans for new rows. Collect one full three-order paired run set per shape with all rows and FlyDSL vLLM configuration; use standard windows unless power requires sustained windows. Flag positive steps beyond noise and identify the recovering step. Stop only the task-owned container.

Completed all six chains and scope additions. Full generated PGR2 unroll exists independently of the all-K ring. Both entry/lookahead singles were built, validated and timed for both N=32 shapes; the M=4096 combination meets the permitted single-loss/pair-gain condition. N=512 and N=2048 barrier/read/lookahead steps are separate measured kernels; the N=2048 barrier-only regression is explicitly audited. All final source bytes remain unchanged.
