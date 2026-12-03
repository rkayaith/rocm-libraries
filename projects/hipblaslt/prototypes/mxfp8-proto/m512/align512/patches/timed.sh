#!/bin/bash
# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
# timed.sh TAG RT-ARGS... (host side): relaxed idle gate, paired timing (rt.py time) on GPU 4 with amd-smi process
# sampling every 2 s (foreign VRAM / GFX activity), idle record after. Prints GATE line; discard runs with GATE FAIL.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/align512
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-align512
tag=$1; shift
for i in 1 2 3; do bash $R/patches/idle.sh $tag-before && break; [[ $i == 3 ]] && { echo "GPU4 not idle"; exit 2; }; sleep 20; done
s=$R/results/idle/$tag-during.jsonl; : > $s
python3 $R/patches/gate.py sample $s & mon=$!
docker exec $C bash /workspace/patches/in.sh time results/$tag.json "$@"
kill $mon; wait $mon 2>/dev/null
sleep 4
bash $R/patches/idle.sh $tag-after
python3 $R/patches/gate.py check $s | tee $R/results/idle/$tag-gate.txt
