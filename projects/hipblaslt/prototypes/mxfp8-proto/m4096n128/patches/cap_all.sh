#!/bin/bash
# cap_all.sh: private library + hipb_mm capture of every generated cfg/g* kernel (dev GPU 7)
cd /workspace
for f in cfg/g*.yaml; do n=$(basename $f .yaml); ls tl/$n/1_BenchmarkProblems/*/00_Final/caches/*/source/library/gfx950/TensileLibrary.dat.zlib >/dev/null 2>&1 || continue; echo "== $n"; bash patches/mkcap.sh $n $n MT 2>&1 | tail -2; done
