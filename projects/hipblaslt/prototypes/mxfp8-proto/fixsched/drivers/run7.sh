#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd /dev/shm/rkayaith-fixsched7-20261209/workspace
docker exec rkayaith-aiter-custom-hipblaslt-image-proto-fullci-fixsched7 bash -c 'source patches/env.sh; python drivers/static.py' > results/static.log 2>&1
python3 drivers/launch.py 7 > results/run-gpu7.log 2>&1
python3 drivers/stop.py 7 > results/stop.log 2>&1
