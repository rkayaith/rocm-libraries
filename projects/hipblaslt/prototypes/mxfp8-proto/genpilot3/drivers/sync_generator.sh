#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd "$(dirname "$0")/.."
rsync -az --exclude='.git' --exclude='__pycache__' -e 'ssh -o ControlPath=/tmp/genpilot3-persistent-%r@%h-%p' checkout/ smci355-ccs-aus-n15-17.cs-aus.dcgpu:/dev/shm/rkayaith-genpilot3-20261208/workspace/generator/
rsync -az -e 'ssh -o ControlPath=/tmp/genpilot3-persistent-%r@%h-%p' specs/ smci355-ccs-aus-n15-17.cs-aus.dcgpu:/dev/shm/rkayaith-genpilot3-20261208/workspace/specs/
# Run generation only after both transfers finish, through the existing SSH PTY.
