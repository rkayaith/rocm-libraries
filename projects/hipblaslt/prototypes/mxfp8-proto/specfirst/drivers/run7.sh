#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd /dev/shm/rkayaith-specfirst7-20261209/workspace
python3 drivers/launch.py 7 > results/run-gpu7.log 2>&1
python3 drivers/stop.py 7 > results/stop.log 2>&1
