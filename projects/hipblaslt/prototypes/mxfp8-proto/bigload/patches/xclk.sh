#!/bin/bash
# xclk.sh OUT SECONDS (host side): sample per-XCD GFX clocks of GPU 4 (amd-smi metric -c) every ~0.3 s
out=$1; n=$2; : > $out
end=$(( $(date +%s) + n ))
while [[ $(date +%s) -lt $end ]]; do echo "T $(date +%s.%N) $(amd-smi metric -g 4 -c 2>/dev/null | grep -A1 'GFX_[0-7]:' | grep 'CLK:' | awk '{print $2}' | tr '\n' ' ')" >> $out; done
