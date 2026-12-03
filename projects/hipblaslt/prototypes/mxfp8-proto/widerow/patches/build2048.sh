#!/bin/bash
# build2048.sh NAME EMIT-OPTS... (inside the container): n2048b final chain (emit_loop 'STAGE S=3 D=2 SC=pre EARLYW' on
# n2048b's n8-ds2.s, spec_prologue), hazsweep fix -> kernels/e/NAME.s; later options override the base ones.
cd /workspace; n=$1; shift
python3 patches/emit2048.py kernels/src/n8-ds2.s kernels/e/$n.l.s STAGE S=3 D=2 SC=pre EARLYW "$@" | tail -1
python3 patches/spec2048.py kernels/e/$n.l.s kernels/e/$n.p.s ${SPEC:-} > /dev/null
python3 patches/hazscan.py fix kernels/e/$n.p.s kernels/e/$n.s | tail -1
rm -f kernels/e/$n.l.s kernels/e/$n.p.s
