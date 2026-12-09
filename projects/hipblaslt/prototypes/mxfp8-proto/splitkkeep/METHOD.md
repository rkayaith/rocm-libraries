# Split-K preservation method

Dimensions are hipBLASLt descriptors: M=output features, N=tokens, K=reduction. PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. The current scope is M=1152, N=128, K=5120 and M={1152,1792}, N=32, K=5120. M=25600, N=8192, K=6144 is excluded by the brief.

## Source and environment

- `input-audit.json` records every frozen source revision and SHA256. `specs/frozen-source-tree-audit.json` verifies all 72 frozen files byte for byte against their exact recorded source commits; none has a working-tree difference. Each input is copied byte for byte before transformation.
- `specs/generated-parent-audit.json` records actual symbol parameters. The N128 MT64x64x256 split base has PGR1/PLR1; its tuned MT32x32x512 comparator has PGR2/PLR1/PLSIN1. Both N32 tuned and split bases have PGR2/PLR1/PLSIN1. No accumulator mode is changed.
- Generated-source ancestor: `0dc576dd7fcbe34f99044e09748805557abd2e05`. Frozen children include their recorded later prototype changes. The commit alone does not identify their bytes.
- The consumer prefix is `/opt/rocm`. The immutable CI installation, clean AITER 78f416704fa989cc9db3765bcdccc10f89e8afb8 and FlyDSL 0.4.0 match the prepared environment. Each container owns its workspace, Python environment and caches.
- The default remains the recorded CI library at rocm-libraries e20e1a01de21200e6f926f13deddd8243dcd2d6c. Generated comparators use the subtile branch. The pre-existing build-consistency limitation is explicit; this task does not change the default library.

## Preserved loops

- Each 256-K tile keeps its original eight MFMAs, accumulator order and mapped LDS/global-read atoms.
- Half-0 LDS operands and scale words are primed. Half-1 reads follow the first half-0 MFMA. The following tile's half-0 reads run under the current half-1 MFMAs. Half-0 and half-1 operand banks remain disjoint.
- N32 future-prefetch scratch uses v224–239, which are unused in the active original K body and become peer-reload destinations only after the loop. The generated v208–214 saves of v1–v7 remain intact. The transformation asserts the scratch range is absent from the original active body.
- Future scale groups occupy separate scratch registers. They cannot overwrite the current tile's scale operands. Current scale reconstruction occurs only after its prefetched LDS reads complete.
- Aligned b64 scale groups cover the original four-byte window. `v_alignbyte_b32` selects exactly the original byte window from the two aligned words. Existing MFMA scale selectors remain unchanged. These aligned reads are baseline preservation, not an additional optimization row.
- Future global-read atoms spread through the current MFMA intervals. M0 setup and its load remain together. Restricted EXEC scale groups retain their complete mask/restore sequence. Every group's SRD advance follows its last request.
- N32 ring refills reuse the current LDS stage. Their half-1 reads finish before any refill can overwrite it. Direct-register weight refills retain the original four weight banks and lookahead depth.
- Fixed bodies use the source's next-tile vmcnt count at the prefetched availability boundary. That boundary replaces the next tile's original availability wait/barrier. Dynamic bodies keep conservative complete availability waits.
- Rolled paths retain their existing stage count and branch structure. A five-iteration domain guard primes their native operand prefetch. The original non-five-iteration path is retained as the source-domain fallback. This validation covers the fixed launches in the brief.
- Explicit fixed-body unrolls are patched at their actual entry. Later specialized kernels are patched at their earliest active fast path. The archived preliminary fallback-only run set is not current evidence.

## Fused-store eligibility and reduction

- The three tuned launches are whole-K owners on full MT32x32 tiles. Their generated PLSIN1 bodies are unchanged: N128 has 144 tiles; N32 has 36 or 56 tiles.
- Every rewritten split launch partitions K across four or five workgroups. No replacement workgroup owns a whole-K tile. None is eligible for the generated PostLoopStoreInNll fused final-D path. Padded workgroups exit without a tile.
- Partial publication, arrival signaling, counter reset, peer reload and reduction remain the source's protocol. Native owner-waits-for-peers fixup remains in the generated bases until the explicit last-arrival transition.
- Last-arrival itself exists in the generator's dynamic StreamK path. These rows integrate that algorithm with a fixed tile/split assignment. They do not introduce a new arrival algorithm. Later per-wave signaling, own-partial handling and data-flag exchange extend that assignment/protocol and retain their own measured rows.
- `last-arrival-splitk` is required by the following parallel-reload and fixed split protocol. The generated parent's owner-waits-for-peers route cannot supply those counters and peer indices unchanged. The intact generated fallback is retained; no new AITER cache or library-selection path is introduced.
- `lean-epilogue:` names only the original direct-store replacement. No rewritten split row is credited for recovering a generated fused-NLL store. Rows that specialize generated store setup must use `specialized-epilogue:`; no such new row is introduced here.

## Removal and validation

- A row is removed only with a built final-level control and paired evidence within the complete set.
- N128 `copy-issue-order` becomes native scheduling. Its preserved predecessor/successor instruction streams are equivalent. The five-way final has four K tiles, all filled at entry, so it contains no remaining loop refill to reorder. An independently built final-without-copy-order control has the same instruction stream. Its paired final-level delta and spread determine removal.
- AIHPBLAS-5998-preshuffle and preshuffle-to-registers remain separate. A negative step stays when a later transformation requires it; `required_by` records the concrete dependency.
- Every custom reported row is assembled and scanned. The default replays its exact already-built shipped binary. New paths have zero unmatched LLVM hazard sites. Original generated sources retain their recorded shipped patterns.
- Every reported row passes strict FP32 over every rotating slot, 20 deterministic repeats, 300 stress launches, wrong-scale negative checks and unmapped head/tail guards. Timing rotates at least 400 MiB and uses three orders with sacrificial copies around the default.
- FlyDSL uses the vLLM configuration against the same X/W bytes. Power at or above 1330 W requires the sustained policy.
- Additional diagnostic copies trap optimized-domain fallback. Every diagnostic is bitwise equal to its matching preserved source; preserved sources are compared to the frozen sources. This proves the benchmark reaches the rewritten paths.
- Idle and foreign-activity gates run before, during and after workloads. A rejected run remains excluded. Only GPU6 measurements are accepted after the coordinator revoked GPU7.
