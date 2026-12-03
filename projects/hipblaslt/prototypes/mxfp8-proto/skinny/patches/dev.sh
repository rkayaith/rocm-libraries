#!/bin/bash
# dev.sh MANIFEST OUT [args] (host side): paired.py check on shared dev GPU 7 (HIP 1).
docker exec -w /workspace/patches rkayaith-aiter-custom-hipblaslt-image-proto-r7-skinny bash -lc "export HIP_VISIBLE_DEVICES=1 ASMLAB_LIB=/opt/rocm; source ../asmlab/scripts/env.sh >/dev/null 2>&1; python3 paired.py $1 --mode check --out ../results/$2.json ${@:3} 2>&1 | grep -a -E '^(CHECK|DIAG)|Error|assert|ok.:' | cut -c1-600 | tail -6"
