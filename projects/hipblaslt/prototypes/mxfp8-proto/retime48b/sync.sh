#!/usr/bin/env bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd "$(dirname "$0")"
E='ssh -q -o LogLevel=ERROR -o ControlMaster=auto -o ControlPersist=600 -o ControlPath=/tmp/r7-setup-%r@%h:%p'
RR=rkayaith@cv350-tnndh2-b04-2.tnn.dcgpu:/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/retime48b
if [[ ${1:-} == pull ]]; then
  rsync -rlt --delete -e "$E" --exclude 'build/' --exclude 'cap/' --exclude 'pilot/' --exclude 'prod-sac-pilot/' --exclude '*.pt' --exclude '*.bin' "$RR/results/" results/
  rsync -rlt -e "$E" "$RR/specs/" specs/
else
  rsync -rlt -e "$E" --exclude '__pycache__/' --exclude '*.pyc' --exclude 'results/' --exclude 'kernels/' --exclude 'rocm-libraries/' --exclude 'specs/manifest.json' --exclude 'specs/assembly-sha256.json' ./ "$RR/"
fi
