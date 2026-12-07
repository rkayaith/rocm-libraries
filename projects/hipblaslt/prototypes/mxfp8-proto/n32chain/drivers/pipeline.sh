#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round8/n32chain
container=rkayaith-aiter-custom-hipblaslt-image-proto-fullci-n32chain
python3 -c 'import shutil; assert shutil.disk_usage("/").free >= 100*2**30'
while ! grep -q EXACT_ENV_READY results/exact-python.log; do
  if grep -q '^Traceback' results/exact-python.log; then exit 1; fi
  sleep 5
done
# The task-owned container setup already audited labels, mounts and GPU devices.
docker exec "$container" bash -c 'source patches/env.sh; python drivers/generate_tuned.py; python patches/hazscan.py fix kernels/n32-generated/generated/m8192-tuned.s kernels/n32-generated/generated/m8192-tuned-fixed.s; python drivers/prepare.py' > results/preparation.log 2>&1
python3 drivers/batch.py specs/manifest.json > results/batch.log 2>&1
docker exec "$container" bash -c 'source patches/env.sh; python drivers/prove_guard.py' > results/guard-proof.log 2>&1
