# MI355X w1x2 generated-tile ports

RESULTS.md contains the paired chains for hipBLASLt M=4096 N=32 K=1280, M=8192 N=32 K=1280 and M=5120 N=32 K=2048. PyTorch dimensions are Y[N,M] = X[N,K] @ W[M,K].T. results.json retains unrounded aggregates and the accepted evidence paths.

The exact combined-branch generated sources are in kernels/generated/. specs/generation-origin.json records the generator revision, configs and source hashes. kernels/m4096/, kernels/m8192/ and kernels/m5120/ contain the exact measured ports and adjacent-row diffs. kernels/reference/ contains immutable old finals, used only as references in the same paired runs. kernels/default-*.disasm and specs/default-kernel-identity.json identify the unchanged shipped default kernels.

The measurements use the pinned environment recorded in results/full-ci-install-audit.json and results/aiter-source-check.json. The source manifests record native files and symlinks, Python package versions and clean AITER source hashes. The shared assets are read-only; the task owns its container, Python environment, caches and scratch directory. RESOURCES.md and results/final-stop-audit.json record their final state.

To reconstruct the assembly under the same environment, mount this directory at /workspace and a task-owned Python/scratch environment at /venv, activate patches/env.sh, then run the following CPU-only commands. The generated base files remain immutable.

```bash
python drivers/generate-256.py
python drivers/generate-512.py
python drivers/fix-sources.py
python drivers/manifest.py
python drivers/archive.py
python drivers/audit-hazards.py
python drivers/reproduce.py
```

drivers/reproduce.py uses a separate temporary tree, rebuilds all 41 ports and asserts that their final SHA256 values equal the measured manifest. results/reproduction-audit.json records the completed verification. results/exact-row-hazard-audit.json scans every measured non-production source and distinguishes zero-site patched rows from unchanged generated baseline sites.

drivers/batch.py is the host-side GPU gate and chainset driver for this reservation. It checks physical GPU 7 at BDF 0000:f5:00.0, ownership, idle state, root free space, foreign activity, paired FlyDSL drift and the reservation deadline. It runs head/tail guards and wrong-scale controls before three timing orders with sacrificial copies around the production row. Every timed row receives at least 400 MiB of independent X/SX/W/SW rotation, strict FP32 checks for every slot, 20 deterministic repetitions and 300 stress launches. Standard timing changes to 3 s sustained windows measured over the last 2 s if sampled power reaches 1330 W. The script is scoped to the recorded container and reservation date; a future reservation requires updating those resource identities and deadline after verifying ownership.

The full paired runs, validation JSON, process/activity gates and power samples are retained under results/. Failed development probes and their timing values are excluded from this committed artifact. Captured code-object trees and build products remain in task-owned tmpfs; exact source, disassembly and code-object hashes are archived here. The task container was stopped after acceptance.

The exact mandated generated tuned sources are baseline exceptions to a zero-site scanner result. results/shipped-pattern-equivalence.json records the shipped comparisons and 36 unmatched inherited sites; every optimization row and old-final reference has zero sites. RESULTS.md states this exception explicitly rather than claiming full shipped equivalence.
