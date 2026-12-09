#!/bin/bash
set -euo pipefail
export SPECFIRST_GPU=7 SPECFIRST_DEADLINE=2026-12-09T23:15:00+00:00
python3 drivers/batch.py specs/final512-audit-manifest.json
for proof in diagnostic512 diagnostic2048 evidence2048 generic2048; do
 EVIDENCE_OUT="results/$proof.json" EVIDENCE_PAIRS="$(cat specs/$proof-pairs.txt)" python3 drivers/evidence.py "specs/$proof.json"
done
docker exec rkayaith-aiter-custom-hipblaslt-image-proto-fullci-plsinkeep3-gpu7 bash -c 'source patches/env.sh; python3 drivers/runtime_static.py; SPECFIRST_GPU=7 python3 drivers/disassemble_defaults.py'
printf 'REMAINING_DONE\n'
