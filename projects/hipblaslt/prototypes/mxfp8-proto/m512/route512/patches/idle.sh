#!/bin/bash
# idle.sh TAG : record GPU 3 state (host side, via ssh) into results/idle/TAG.txt; prints a one-line verdict
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/route512
mkdir -p $R/results/idle; f=$R/results/idle/$1.txt
{ date -u +%FT%TZ; hostname; amd-smi metric -g 3 -u -p -c 2>/dev/null | grep -E "GFX_ACTIVITY|UMC_ACTIVITY|SOCKET_POWER|^ +CLK:" | head -8; amd-smi metric -g 3 --mem-usage 2>/dev/null | grep -i "USED_VRAM"; amd-smi process -g 3 2>/dev/null; } > $f
act=$(grep GFX_ACTIVITY $f | awk '{print $2}'); vram=$(grep -i "USED_VRAM" $f | head -1 | awk '{print $2}'); procs=$(grep -c "PID" $f)
echo "idle $1: gfx=${act}% vram=${vram}MB procs=$procs"
