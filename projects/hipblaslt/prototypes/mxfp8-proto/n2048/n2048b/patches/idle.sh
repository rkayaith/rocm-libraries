#!/bin/bash
# idle.sh TAG : record GPU 6 state (host side) into results/idle/TAG.txt; prints a one-line verdict
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/n2048b
mkdir -p $R/results/idle; f=$R/results/idle/$1.txt
{ date -u +%FT%TZ; hostname; amd-smi metric -g 6 -u -p -c 2>/dev/null | grep -E "GFX_ACTIVITY|UMC_ACTIVITY|SOCKET_POWER|^ +CLK:" | head -8; amd-smi metric -g 6 --mem-usage 2>/dev/null | grep -i "USED_VRAM"; amd-smi process -g 6 2>/dev/null; echo vram_used_b $(cat /sys/bus/pci/devices/0000:e8:00.0/mem_info_vram_used); } > $f
act=$(grep GFX_ACTIVITY $f | awk '{print $2}'); vram=$(grep -i "USED_VRAM" $f | head -1 | awk '{print $2}'); procs=$(grep -c "PID" $f)
gate=PASS; [ "$act" = "0" ] && [ "$vram" = "283" ] || gate=FAIL
echo "idle $1: gfx=${act}% vram=${vram}MB procs=$procs gate=$gate"
