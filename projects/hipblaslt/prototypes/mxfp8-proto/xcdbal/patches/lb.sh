#!/bin/bash
# lb.sh ITERS "KEY=VAL..." ["KEY=VAL..." ...]  (inside the container, GPU 4 = HIP 0): build and run lbgen.py variants, one line each.
cd /workspace; mkdir -p results/lb /tmp/lb
[[ -x /tmp/lb/lb ]] || hipcc -O2 -o /tmp/lb/lb patches/lb.cpp
it=$1; shift
for v in "$@"; do
  n=$(echo "$v" | tr ' =' '_-')
  info=$(python3 patches/lbgen.py /tmp/lb/$n.s $v) || { echo "gen fail $v"; continue; }
  /opt/rocm/llvm/bin/clang -x assembler -target amdgcn-amd-amdhsa -mcpu=gfx950 -o /tmp/lb/$n.co /tmp/lb/$n.s || { echo "asm fail $v"; continue; }
  W=$(echo "$v" | grep -o 'W=[0-9]*' | cut -d= -f2); W=${W:-4}; U=$(echo "$v" | grep -o 'U=[0-9]*' | cut -d= -f2); U=${U:-32}
  bpi=$(echo "$info" | grep -o "'bytes_per_instr': [0-9]*" | grep -o '[0-9]*$')
  echo "$v | $(HIP_VISIBLE_DEVICES=0 timeout 60 /tmp/lb/lb /tmp/lb/$n.co $W $it $U $bpi 5)"
done
