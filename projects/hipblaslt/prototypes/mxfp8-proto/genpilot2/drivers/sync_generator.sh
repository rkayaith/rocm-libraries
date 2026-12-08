#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd "$(dirname "$0")/.."
tar -C checkout --exclude='__pycache__' --exclude='*.so' -czf generator.tar.gz projects/hipblaslt/tensilelite
scp -o ControlPath=/tmp/genpilot2-persistent-%r@%h-%p generator.tar.gz smci355-ccs-aus-n15-17.cs-aus.dcgpu:/dev/shm/rkayaith-genpilot2-20261208/workspace/generator.tar.gz
scp -o ControlPath=/tmp/genpilot2-persistent-%r@%h-%p specs/optimizations.json smci355-ccs-aus-n15-17.cs-aus.dcgpu:/dev/shm/rkayaith-genpilot2-20261208/workspace/specs/optimizations.json
ssh -o ControlPath=/tmp/genpilot2-persistent-%r@%h-%p smci355-ccs-aus-n15-17.cs-aus.dcgpu 'cd /dev/shm/rkayaith-genpilot2-20261208/workspace; tar -xzf generator.tar.gz -C generator; docker exec rkayaith-aiter-custom-hipblaslt-image-proto-fullci-genpilot2 bash -c "source patches/env.sh; python drivers/generate.py" > results/generation.log 2>&1; tail -12 results/generation.log'
