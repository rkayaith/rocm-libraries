# Reproduction

Read `METHOD.md`, `RESOURCES.md` and the recorded manifests before replay. Source and default-library revisions are intentionally distinct and recorded. The brief's GPU authorization ended at 2026-12-09T23:15Z; obtain a current authorization before new GPU work.

- Start an independent task container from the recorded immutable image with `drivers/start.sh`. Verify ownership, read-only shared mounts, root free space and the physical GPU idle gate first.
- Copy the published `kernels/`, `inputs/`, `drivers/`, `specs/` and `input-audit.json` into its owned workspace. Keep `/opt/rocm` as the only consumer ROCm prefix.
- `python drivers/static.py` assembles/scans the N128 manifest. `python drivers/static.py 32` assembles/scans the N32 manifests.
- On the host, set `SPLITKKEEP_GPU=6` and a current `SPLITKKEEP_DEADLINE` with an explicit UTC offset. Run `python3 drivers/batch.py` for N128 and `python3 drivers/batch.py specs/manifest32.json` for both N32 shapes.
- Run `python3 drivers/proof.py` and `python3 drivers/proof.py specs/manifest32.json` for the frozen-source/active-route comparisons.
- `drivers/prepare.py`, `drivers/removal128.py` and `drivers/prepare32.py` reconstruct the source transformations from frozen inputs. Re-run static checks after regeneration. Accepted manifest hashes identify the post-hazard-fix bytes actually measured.
- Stop the owned container with `drivers/stop.py`. Preserve the stop audit. Never enter or stop another task's container.
