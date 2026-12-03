#!/bin/bash
# waitidle.sh: block until GPU 6 has no foreign VRAM and 0% busy in 3 consecutive checks 20 s apart
B=/sys/bus/pci/devices/0000:e8:00.0
n=0; while (( n < 3 )); do
  v=$(cat $B/mem_info_vram_used); b=$(cat $B/gpu_busy_percent)
  if (( v < 400000000 && b == 0 )); then n=$((n + 1)); else n=0; fi; sleep 20; done
