#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
exec ssh -o BatchMode=yes -o ControlMaster=auto -o ControlPersist=yes -o ControlPath=/tmp/s4large-persistent-%r@%h:%p smci355-ccs-aus-n15-17.cs-aus.dcgpu "$@"
