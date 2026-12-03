#!/bin/bash
# build128.sh NAME GEN-OPTS... (inside the container): l128 final c6-sp options + overrides -> kernels/e/NAME.s (+ hazard fix)
cd /workspace; n=$1; shift
python3 patches/gen128.py kernels/src/l128-base.s kernels/e/$n.g.s S=5 D=2 LRP=1 SC=pre STORE=stage BL=row "$@" > /dev/null || echo "gen fail $n"
python3 patches/hazscan.py fix kernels/e/$n.g.s kernels/e/$n.s | tail -1; rm -f kernels/e/$n.g.s
