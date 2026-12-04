#!/usr/bin/env bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/retime48b
while kill -0 3009778 2>/dev/null; do sleep 2; done
python3 patches/longstage.py
