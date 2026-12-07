#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# Reuse the one transport established by the first connection; no auth timeout.
set -euo pipefail
exec ssh -o BatchMode=yes -o ControlMaster=auto -o ControlPersist=yes -o ControlPath=/tmp/mi355gen-persistent-%r@%h:%p smci355-ccs-aus-n15-17.cs-aus.dcgpu "$@"
