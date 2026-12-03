#!/bin/bash
# prodstress.sh SHAPE TAG [NSETS] [LAUNCHES] (host side): prodstress.py on dev GPU 7 (HIP 1) in the hazsweep container.
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-hazsweep
IFS=_ read T H1 H2 <<< "$1"
docker exec -e PS_BG=${PS_BG:-} -e HIP_VISIBLE_DEVICES=1 -e ASMLAB_T=$T -e ASMLAB_H1=$H1 -e ASMLAB_H2=$H2 $C bash -c "cd /workspace; source asmlab/scripts/env.sh >/dev/null 2>&1; export HIP_VISIBLE_DEVICES=1; python3 patches/prodstress.py results/$2.json ${3:-8} ${4:-10000} 2>&1 | grep -a -E '^STRESS|Error|assert|Traceback' "
