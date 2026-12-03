#!/bin/bash
# build_l512.sh NAME EMIT-OPTS... (inside the container): l512 final c6 options + overrides -> kernels/e/NAME.s (+ hazard fix)
cd /workspace; n=$1; shift
python3 patches/emit_l512.py kernels/src/l512-template.s kernels/e/$n.g.s EPI=lds NW=4 FOLD=4 STNT TAILH=2 WPOL=nt "$@" > /dev/null || echo "gen fail $n"
python3 patches/hazscan.py fix kernels/e/$n.g.s kernels/e/$n.s | tail -1; rm -f kernels/e/$n.g.s
