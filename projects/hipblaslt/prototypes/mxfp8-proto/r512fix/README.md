# r512fix bounded-kernel handoff

See RESULTS.md for corrected route512 timings, the two four-stage diagnostics and the final bounds audit. STATUS.md records the remaining hazard-only pause. All M/N/K values use hipBLASLt descriptor dimensions.

The published subtree contains Python patch and measurement scripts, exact launch/source manifests, accepted raw timing records, activity gates and guard evidence. It contains no captures, original kernels, generated assembly, runtime binaries or compiler caches. Captures and original kernels are read from the shared read-only `/prototypes/round7` mount. Root free space must be at least 100 GiB before each batch. Fault-capable checks belong only on physical GPU 4, BDF 0000:88:00.0, logical device 0 in the owned container.

`patches/bounds_audit.py` verifies all 169 current guard obligations against exact source hashes, shapes and the corrected legacy numWG argument. `patches/diagnostic_audit.py` verifies the six accepted full/shared orders and summarizes paired deltas. Both audits run locally from the published evidence without a GPU. Guard failures from earlier source or launch versions remain as archival evidence and are excluded from current obligations by exact hash/argument matching.

Generation and GPU scripts assume the original owned `/workspace` container environment, launch bridge and shared read-only inputs. The exact image, source revisions, source-difference manifest hashes and script hashes are in `results/provenance.json`. The main chain's `patches/reference.py` adds the generated reference after `patches/chain.py`; manifests record the exact sources that were actually validated and timed. Do not infer current acceptance by regenerating scripts alone.

The five frozen hazard fixes and their timing records completed before the hazard-only pause. They remain provisional evidence pending the coordinator's hazard policy decision. The broader static scan, hazard withdrawal and shipped-baseline mapping drafts are deliberately excluded. Do not run their scripts until the coordinator clears the pause. The only bounds-specific unretimed report claim is recorded in `results/bounds-unretimed-report-numbers.json`.
