#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd /dev/shm/rkayaith-specfirst6-20261209/workspace
python3 drivers/launch.py 6 > results/run-gpu6.log 2>&1
python3 drivers/stop.py 6 > results/stop.log 2>&1
