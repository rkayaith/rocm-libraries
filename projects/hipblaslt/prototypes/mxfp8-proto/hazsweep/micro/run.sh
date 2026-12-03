#!/bin/bash
# run.sh (in the container, micro/, dev GPU 7 = HIP 1): negative controls, then long runs of the hazardous pattern.
cd "$(dirname "$0")"; export HIP_VISIBLE_DEVICES=1
for v in dw1_neg dw4_neg; do ./$v 10 16 512; done
./dw1_n0 20000 64 2048; ./dw1_n1 2000 64 2048
./dw4_n0 10000 64 2048; ./dw4_n1 1000 64 2048
