# rb1 reproduction

The deliverable contains only the accepted main-chain prefixes. Rejected candidate evidence explains each stop under rebuild-COMMON.md; no failed candidate contributes timing data.

Use the pinned environment recorded in results/full-ci-install-audit.json and results/aiter-source-check.json, physical GPU4, /opt/rocm and independent task-owned caches/captures. Preserve the exact source bytes and launch specs in specs/manifest.json. The copied runtime sources match the measured code except for added SPDX comment headers recorded in evidence/runtime-sources.json.

Run drivers/batch.py specs/manifest.json on the owned host/container, after adapting its explicit task-owned container name and physical GPU identity. The driver gates root free space, idle/foreign activity, source hashes, full operand rotation, strict FP32, deterministic/stress checks and head/tail/negative validation. It collects three rotated paired orders and repeats with six or sustained windows when the measured thresholds require it.

Generated raw sources and recovered config/state hashes are in evidence/ports.json and specs/. Only documented safety padding for otherwise unmatched generated hazard patterns changes branch output bytes. Hand-patch source hashes, immediate timed parents and adjacent diffs are in evidence/timed-sources.json.
