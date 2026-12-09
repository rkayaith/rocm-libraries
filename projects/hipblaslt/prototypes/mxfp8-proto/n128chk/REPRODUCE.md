# Reproduction

The original GPU6 authorization ends 2026-12-09T23:15Z. Obtain current authorization before later GPU work. Use only the owned resources in RESOURCES.md and keep /opt/rocm as the consumer prefix.

- Create an independent container with drivers/start.sh 6 after the idle/foreign-activity gate. Reuse only the recorded immutable image and read-only shared assets.
- Copy this complete task source set into its own /workspace. drivers/prepare.py reconstructs only the seven final controls from frozen inputs; drivers/static.py assembles and scans them. The exact accepted bytes and launch arguments are in specs/manifest.json.
- On the host, set N128CHK_GPU=6 and N128CHK_DEADLINE to the authorized UTC deadline; run python3 drivers/batch.py. This performs full validation and three standard paired orders, with sacrificial copies around the default.
- Run python3 drivers/stop.py. Pull the complete task source/results set back, then run python3 drivers/report.py <measurement-commit>.

The default library remains CI e20e1a01; generated ancestry is branch0dc576dd. The exact AITER source and CI prefix audits are retained in results/. Every source difference from splitkkeep4e29dba8 is in kernels/*.diff; specs/provenance.json records the parent hashes.
