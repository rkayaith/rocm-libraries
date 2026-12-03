#!/usr/bin/env bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# sync.sh [pull]: push patches/ to remote round7/shortk (default) or pull results/ (no captures, no binaries)
set -euo pipefail
cd "$(dirname "$0")"
E='ssh -q -o LogLevel=ERROR -o ControlMaster=auto -o ControlPersist=600 -o ControlPath=/tmp/r7-setup-%r@%h:%p'
RR=rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu:/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/shortk2
if [[ ${1:-} == pull ]]; then
  rsync -rlt -e "$E" --exclude 'cap' --exclude '*.pt' --exclude '*.bin' --exclude 'build' --exclude 'ui_output_*' \
    --exclude '*_results.db' --exclude 'stats_ui_output_*' "$RR/results/" results/
  rsync -rlt -e "$E" --include '*/' --include 'SHA256SUMS' --exclude '*' "$RR/kernels/" kernels/
else
  rsync -rlt -e "$E" --exclude '__pycache__/' --exclude '*.pyc' patches/ "$RR/patches/"
fi
