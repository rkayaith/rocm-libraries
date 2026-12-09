#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd /dev/shm/rkayaith-split5998-20261209/workspace
export SPECFIRST_GPU=7 SPECFIRST_DEADLINE=2026-12-09T23:15:00+00:00
python3 drivers/batch.py specs/manifest.json > results/batch.log 2>&1
