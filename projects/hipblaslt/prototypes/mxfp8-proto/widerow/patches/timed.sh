#!/bin/bash
# timed.sh TAG SHAPE RT-ARGS... (host side): relaxed idle gate, paired timing (rt.py time) on GPU 5 with amd-smi process
# sampling every 2 s (foreign VRAM / GFX activity), idle record after. Prints GATE line; discard runs with GATE FAIL.
# Env RT_XROT / RT_SLOTS / RT_PASSES are passed into the container.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/widerow
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-widerow
tag=$1; sh=$2; shift 2
for i in 1 2 3 4 5 6; do bash $R/patches/idle.sh $tag-before && break; [[ $i == 6 ]] && { echo "GPU5 not idle"; exit 2; }; sleep 20; done
s=$R/results/idle/$tag-during.jsonl; : > $s
python3 $R/patches/gate.py sample $s & mon=$!
docker exec -e RT_PT_SEC=${RT_PT_SEC:-3} -e RT_XROT=${RT_XROT:-} -e RT_TS=${RT_TS:-} -e RT_SLOTS=${RT_SLOTS:-} -e RT_ORDER=${RT_ORDER:-} -e RT_STRESS=${RT_STRESS:-} -e RT_PASSES=${RT_PASSES:-4} $C bash /workspace/patches/in.sh $sh ${TMODE:-time} results/$tag.json "$@"
kill $mon; wait $mon 2>/dev/null
sleep 4
bash $R/patches/idle.sh $tag-after
python3 $R/patches/gate.py check $s | tee $R/results/idle/$tag-gate.txt
