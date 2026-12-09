# Reproduction

Use current GPU authorization and the ownership/idle gates in RESOURCES.md. The original authorization expires at 2026-12-09T23:15Z.

- Start an independent GPU6 container with drivers/start.sh 6. Reuse only the recorded immutable image and read-only assets.
- Copy inputs, kernels, drivers, specs, patches and input-audit.json into its own workspace.
- drivers/prepare.py reconstructs the N128 chain from frozen inputs. drivers/static.py assembles every variant and applies required hazard fixes. Accepted manifest hashes identify the exact measured bytes.
- On the host, set N128CHAIN_GPU=6 and N128CHAIN_DEADLINE to the authorized deadline with UTC offset. Run python3 drivers/batch.py. It runs full strict/determinism/stress/negative/head-tail validation and three standard paired orders with sacrificial copies around the default.
- Run python3 drivers/stop.py with N128CHAIN_GPU=6. Pull the owned workspace results. Run drivers/report.py with the measurement commit.

Every transformed row preserves splitkkeep's PLR and native global-read spreading. Hand b32 scale windows use scratch registers and explicit promotion to preserve PLR lifetimes. The final instruction stream is equivalent to n128chk's revert_aligned_scales control. Inputs/splitkkeep-4e29dba8 preserves the exact parent row bytes for ancestry diffs. The original generated starting rows and shipped default retain their splitkkeep bytes.
