#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
bash /workspace/patches/install_python.sh
source /workspace/patches/env.sh
python /workspace/patches/smoke_torch.py
