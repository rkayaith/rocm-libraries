#!/bin/bash
# build_q.sh: M=1152 N=8192/16384 K=5120 finals (m1152big c8_q / c16_q) and bigload variants
cd /workspace
bash patches/mkq.sh q8 TT=128 N=8192 R=2 NS=4
bash patches/mkq.sh q8e TT=128 N=8192 R=2 NS=4 EPQ=1
bash patches/mkq.sh q16 R=1 NS=3
bash patches/mkq.sh q16e R=1 NS=3 EPQ=1
sha256sum kernels/q8.s kernels/q16.s
