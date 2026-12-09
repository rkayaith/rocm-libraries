#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd /dev/shm/rkayaith-specfirst0-20261209/workspace
python3 drivers/launch.py 0 > results/run-gpu0.log 2>&1
python3 drivers/stop.py 0 > results/stop.log 2>&1
