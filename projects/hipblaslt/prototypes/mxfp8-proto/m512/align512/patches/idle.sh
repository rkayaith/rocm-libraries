#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# idle.sh TAG (host side): record GPU 4 state into results/idle/TAG.txt.
# Relaxed gate (coordinator, 2026-12-03): foreign KFD contexts allowed if GFX busy 0% and VRAM at baseline (< 400 MB).
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/align512
mkdir -p $R/results/idle; f=$R/results/idle/$1.txt
P=/sys/bus/pci/devices/0000:88:00.0
{ date -u +%FT%TZ; hostname; echo "busy $(cat $P/gpu_busy_percent) vram $(cat $P/mem_info_vram_used)"; amd-smi metric -g 4 -p -c 2>/dev/null | grep -E "SOCKET_POWER|GFX_0|^ +CLK" | head -6; amd-smi process -g 4 2>/dev/null; } > $f
busy=$(cat $P/gpu_busy_percent); vram=$(cat $P/mem_info_vram_used); np=$(grep -c "PID" $f)
echo "idle $1: busy=$busy vram=$vram kfd_procs=$np"
[[ $busy -le 2 && $vram -lt 400000000 ]]
