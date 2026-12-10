#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
w=$(cd "$(dirname "$0")/.." && pwd)
export GENFOLD_CPU_ROCM=${GENFOLD_CPU_ROCM:-$w/../casefix/environment/rocm-ci}
export LD_LIBRARY_PATH="$GENFOLD_CPU_ROCM/lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
export GENOVERHEAD_FASTPATH=0
"$w/venv/bin/python" "$w/drivers/generate.py"
"$w/venv/bin/python" "$w/drivers/all_off.py"
"$w/venv/bin/python" "$w/drivers/static.py"
"$w/venv/bin/python" "$w/drivers/prepare_run.py"
"$w/venv/bin/python" "$w/drivers/dependencies.py"
