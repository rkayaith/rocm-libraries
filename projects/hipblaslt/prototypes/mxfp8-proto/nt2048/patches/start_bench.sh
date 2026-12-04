#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
set -euo pipefail
cd "$(dirname "$0")/.."
grep -q '^ALL VALIDATION PASS$' results/validate.log
nohup python3 patches/bench.py --long > results/bench.log 2>&1 </dev/null &
task_pid=$!
printf '%s\n' "$task_pid" > results/owned-batch-pid.txt
printf 'Started task-owned batch PID %s\n' "$task_pid"
