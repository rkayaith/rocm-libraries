#!/bin/bash
# build512.sh NAME EMIT512-OPTS... (inside the container): n512c chain from route512 r6-sps.s with emit512 options, then
# align512's aligned-scale-reads and hazsweep's hazard fix -> kernels/e/NAME.s (base options S=10 D=3 ORDER=BWL EPI=1 STNT=1,
# later options override). XMAP=map additionally applies xmap.py.
cd /workspace; n=$1; shift
python3 patches/emit512.py kernels/src/r6-sps.s kernels/e/$n.c5.s S=10 D=3 ORDER=BWL EPI=1 STNT=1 "$@" | tail -1
if [[ " $* " == *" CS=1 "* ]]; then cp kernels/e/$n.c5.s kernels/e/$n.c6.s; else python3 patches/align_scale.py kernels/e/$n.c5.s kernels/e/$n.c6.s > /dev/null; fi
python3 patches/hazscan.py fix kernels/e/$n.c6.s kernels/e/$n.s | tail -1
if [[ -n $XMAP ]]; then python3 patches/xmap.py kernels/e/$n.s kernels/e/$n.s $XMAP; python3 patches/hazscan.py scan kernels/e/$n.s | tail -1; fi
rm -f kernels/e/$n.c5.s kernels/e/$n.c6.s
