#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
exec ssh -tt -l rkayaith -o BatchMode=yes -o ControlMaster=auto -o ControlPersist=yes -o ControlPath=/tmp/plsin-persistent-%r@%h-%p smci355-ccs-aus-n15-17.cs-aus.dcgpu "$@"
