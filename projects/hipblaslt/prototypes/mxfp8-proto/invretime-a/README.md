# invretime-a

Exact MI350X casefix investigated-family sources and launch settings, selected for paired MI355X measurements on physical GPU 6. The final RESULTS.md and results.json contain the accepted timings, noise, validation and missing-source exceptions. M/N/K use hipBLASLt descriptor dimensions; PyTorch tensors are X[N,K], W[M,K] and Y[N,M].

The source files are byte-identical to the frozen casefix entries. specs/manifest.json is the five-shape run inventory; specs/families.json maps each report family to its candidates and exact controls. specs/source-ledger.json preserves original specs, hashes, source parent and the no-difference record. specs/missing.json identifies unavailable exact sources.

The current-task startup in drivers/start.sh creates an independent container and venv using the pinned shared image, read-only CI ROCm prefix and immutable environment. It rejects existing task state. Before GPU work, drivers/static.py builds and scans every source and drivers/audit_source.py checks pinned AITER files. drivers/batch.py then performs GPU-idle and disk gates, head/tail and wrong-scale validation, strict full-rotation checks, deterministic repeats and stress, and three rotated paired orders per shape. Its sampled-power trigger selects sustained windows. Run drivers/finalize.py with the owning host batch PID to perform the final library smoke and stop only this container. drivers/summarize.py takes the immutable kernel-artifact commit for absolute source links.

Capture and build binaries are retained only in task-owned remote storage. The delivery preserves sources, harnesses, exact settings and validation/timing JSON; capture buffers and Python/JIT caches are excluded.
