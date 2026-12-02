#!/bin/bash
# usage: mkcap.sh NAME KERNEL.s  -> lib-NAME (develop install + this kernel as the only MX-F8 Bias_SAB solution), cap/NAME
set -e; n=$1; s=$2; cd /workspace/tile48
/opt/rocm/llvm/bin/clang -x assembler -target amdgcn-amd-amdhsa -mcpu=gfx950 -mcode-object-version=4 -c $s -o ${s%.s}.o
D=$(ls tl/t48/1_BenchmarkProblems/*/00_Final/caches/*/source/library/gfx950/TensileLibrary.dat.zlib)
rm -rf lib-$n; python3 import_lib.py /workspace/tile48/lib-$n 512:0:$D:MT64x48x256:/workspace/tile48/${s%.s}.o | tail -1
cd /workspace; rm -rf tile48/cap/$n
timeout 600 bash asmlab/scripts/capture.sh /workspace/tile48/cap/$n hipbmm ASMLAB_LIB=/workspace/tile48/lib-$n > tile48/results/capture-$n.log 2>&1 || echo capfail
tail -1 tile48/results/capture-$n.log
