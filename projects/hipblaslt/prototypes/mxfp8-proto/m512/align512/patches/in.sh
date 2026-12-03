#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# in.sh run.sh-ARGS... : inside the container, with the asmlab environment (ASMLAB_T=512); prints result lines only
cd /workspace
export ASMLAB_T=512
source asmlab/scripts/env.sh > /dev/null 2>&1
bash patches/run.sh "$@" | grep -a -E "^\{|^telemetry|fault|Error|ok.: (True|False)|^slots"
