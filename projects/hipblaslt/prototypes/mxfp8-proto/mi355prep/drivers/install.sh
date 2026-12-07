#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
python3 -m venv /venv
source patches/env.sh
python drivers/install_environment.py
mkdir -p /venv/captures asmlab/shim
ln -s /venv/captures results/cap
bash asmlab/shim/build.sh
python patches/smoke_torch.py
python patches/smoke_aiter.py
