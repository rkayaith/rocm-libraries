#!/bin/bash
# build_final.sh (inside the container): chain rows, finals and ablations for both shapes (kernels/*.s; hazscan fix + clean scan)
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-160; }
# M=1152 N=8192 K=5120
m c8_m0 emitm.py TOK=half                       # base: 144x256 tile, direct half-line token loads, weight LDS-DMA pairs (S=8)
m c8_m2 emitm.py TOK=lds                        # + whole-row token loads transposed through LDS
m c8_q emitq.py TT=128 N=8192 R=2 NS=4          # 288x128 tile, 2x2 waves, both operands LDS-DMA shared (S=3)
m a8_qlin emitq.py TT=128 N=8192 R=2 NS=4 MAP=lin
m a8_qs2 emitq.py TT=128 N=8192 R=2 NS=4 S=2
# M=1152 N=16384 K=5120
m c16_m2 emitm.py TOK=lds N=16384 GRID=512      # 144x256 tile, 512 workgroups
m c16_n3p emitn.py N=16384 GRID=256              # + persistent (2 tiles per workgroup, K stream continues)
m c16_q1 emitq.py R=3 NS=5                       # 288x256 tile, 2x2 waves of 144x128, both operands LDS-DMA (S=2)
m c16_q emitq.py R=1 NS=3                        # + late second barrier (weight read-ahead 1 block)
m a16_qlin emitq.py R=1 NS=3 MAP=lin
