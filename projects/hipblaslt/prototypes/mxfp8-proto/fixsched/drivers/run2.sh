#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd /dev/shm/rkayaith-fixsched2-20261209/workspace
docker exec rkayaith-aiter-custom-hipblaslt-image-proto-fullci-fixsched2 bash -c 'source patches/env.sh; python drivers/static.py' > results/static.log 2>&1
python3 drivers/launch.py 2 > results/run-gpu2.log 2>&1
python3 drivers/stop.py 2 > results/stop.log 2>&1
