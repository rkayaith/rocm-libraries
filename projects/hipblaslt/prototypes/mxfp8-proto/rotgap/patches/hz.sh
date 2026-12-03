#!/bin/bash
# hz.sh MODE SPEC TAG (host side). SPEC = specs/SPEC.txt (line 1 shape, rest rt.py variant args; variants whose kernel
# file is byte-identical to kernels/orig/ are dropped by dedupe.py). FlyDSL tuned (real call) is always included.
#  check: dev GPU 7, full rotation (RT_XROT=1), RT_STRESS=300 bitwise stress, 20-launch determinism, strict probe
#  neg:   dev GPU 7, rolled weight scales
#  timex: GPU 5 gated, full rotation (activations + activation scales + weights + weight scales per slot, >= 400 MiB)
#  times: GPU 5 gated, shared activations, weight rotation only (RT_SLOTS, default 72) = the case studies' original binding
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/rotgap
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-rotgap
mode=$1; spec=$2; tag=$3
sh=$(head -1 $R/specs/$spec.txt)
V="$([[ -n $NOPROD ]] || echo --v prod=plain:prod:0:0) $(docker exec -w /workspace $C python3 patches/dedupe.py specs/$spec.txt)"
case $mode in
  check) docker exec -e RT_XROT=1 -e RT_STRESS=${RT_STRESS:-300} $C bash /workspace/patches/in.sh $sh check results/$tag.json $V ;;
  neg)   docker exec -e RT_XROT=1 $C bash /workspace/patches/in.sh $sh neg results/$tag.json $V ;;
  timex|times)
    for i in 1 2 3 4 5 6; do bash $R/patches/idle.sh $tag-before && break; [[ $i == 6 ]] && { echo "GPU5 not idle"; exit 2; }; sleep 20; done
    s=$R/results/idle/$tag-during.jsonl; : > $s
    python3 $R/patches/gate.py sample $s & mon=$!
    if [[ $mode == timex ]]; then X=1; SL=${RT_SLOTS:-}; else X=; SL=${RT_SLOTS:-72}; fi
    docker exec -e RT_XROT_KEYS=${RT_XROT_KEYS:-X,SX} -e RT_ORDER=${RT_ORDER:-} -e RT_XROT=$X -e RT_SLOTS=$SL -e RT_PASSES=${RT_PASSES:-4} $C bash /workspace/patches/in.sh $sh time results/$tag.json $V
    kill $mon; wait $mon 2>/dev/null
    sleep 4
    bash $R/patches/idle.sh $tag-after
    python3 $R/patches/gate.py check $s | tee $R/results/idle/$tag-gate.txt ;;
esac
