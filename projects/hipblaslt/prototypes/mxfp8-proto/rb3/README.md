# Measurement artifacts

`RESULTS.md` and `results.json` contain the two main chains with hipBLASLt descriptor M=1152, N=512/2048, K=5120. `specs/provenance.json` records the exact source bytes, generated configurations, immediate-parent hashes and patch diffs. `results/` contains the accepted paired orders, per-order foreign-activity gates and samples, full validation records and immutable environment audits. Rejected diagnostic validation is explicitly separate from accepted measurements.

The timing harness is preserved in `patches/` and `asmlab/`, with the task's physical-GPU-7 orchestration in `drivers/batch.py`. Its inherited module docstring names an earlier GPU; the actual invocation overrides the PCI bus with `RT_BUS=f5` and exposes only GPU 7 as logical 0, as recorded in the run argv, container audit and gates. Full rotation uses pinned fixture bytes and the FlyDSL vLLM configuration. Generated assembly is compiled with the pinned `/opt/rocm` toolchain. No consumer-facing prefix overrides are used.

GPU captures and assembled binaries remain in the isolated remote task directory and are excluded from this source repository. Original N=2048 captured launches are mounted read-only at `/legacy-cap`; their recorded kernel identity, grid, block, argument adaptation and file hashes are in each accepted run. The hand-written loop rows use the preserved source-specific launch parameters in the manifests.

The port drivers read historical chain inputs from the adjacent round8 branchgen workspace; those inputs are identified by source URLs and hashes in the provenance ledger. The committed per-row diffs and raw generated parents preserve each delivered transformation without requiring the historical inputs. `summarize.py` reads `specs/previous-default-identities.json`, extracted from historical `mi355prep/results.json`, only to confirm shipped-default identity and retained FlyDSL configuration.

The user dropped the second priority. No investigated-without-gain variants were rebuilt or timed. The N=512 MT64×48×256 base and its exact original descendants are the expressly authorized hand-built exception to branch regeneration.
