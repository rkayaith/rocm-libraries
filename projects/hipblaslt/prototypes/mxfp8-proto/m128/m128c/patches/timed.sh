#!/bin/bash
# timed.sh TAG MANIFEST [paired.py args] (host side): relaxed idle gate, paired timing on GPU 5 with amd-smi process
# sampling every 2 s (foreign VRAM / GFX activity), idle record after. Prints GATE line; discard runs with GATE FAIL.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m128c
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-m128c
tag=$1; man=$2; shift 2
for i in 1 2 3; do bash $R/patches/idle.sh $tag-before && break; [[ $i == 3 ]] && { echo "GPU5 not idle"; exit 2; }; sleep 20; done
s=$R/results/idle/$tag-during.jsonl; : > $s
python3 $R/patches/gate.py sample $s & mon=$!
docker exec -w /workspace $C bash -lc "export HIP_VISIBLE_DEVICES=0 ASMLAB_LIB=/opt/rocm; source asmlab/scripts/env.sh >/dev/null 2>&1; cd patches; timeout -s KILL 900 python3 paired.py $man --mode time --telemetry --out ../results/$tag.json $* 2>&1 | grep -a -E '^(CHECK|PAIRED|TELEMETRY|RESULT)|Error|assert'"
kill $mon; wait $mon 2>/dev/null
bash $R/patches/idle.sh $tag-after
python3 $R/patches/gate.py check $s | tee $R/results/idle/$tag-gate.txt
