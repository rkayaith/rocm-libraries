#!/bin/bash
# gated.sh TAG 'CMD' (host side): relaxed idle gate, run CMD inside the container (cwd /workspace, asmlab env, ASMLAB_T=16384 ASMLAB_H1=2048 ASMLAB_H2=5120)
# on GPU 5 (HIP 0) with process sampling.
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/big16k
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-big16k
tag=$1; cmd=$2
for i in 1 2 3; do bash $R/patches/idle.sh $tag-before && break; [[ $i == 3 ]] && { echo "GPU5 not idle"; exit 2; }; sleep 20; done
s=$R/results/idle/$tag-during.jsonl; : > $s
python3 $R/patches/gate.py sample $s & mon=$!
docker exec -w /workspace $C bash -lc "export HIP_VISIBLE_DEVICES=0 ASMLAB_T=16384 ASMLAB_H1=2048 ASMLAB_H2=5120; source asmlab/scripts/env.sh >/dev/null 2>&1; $cmd"
kill $mon; wait $mon 2>/dev/null
sleep 4
bash $R/patches/idle.sh $tag-after
python3 $R/patches/gate.py check $s | tee $R/results/idle/$tag-gate.txt
