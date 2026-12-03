#!/bin/bash
# bsw.sh (in the container): geometry sweep at M=1152 and M=1792 K=5120 (gen3 rows=c, csa=1; repi+rpre when S=2):
# tag R S RC grid. -> kernels/d/m{M}_n{N}_{tag}.s + .grid
set -e; cd /workspace; o=kernels/d
hz() { python3 patches/hazfix.py $1 > /dev/null; cp $1 $1.m0.s; python3 patches/hazscan.py fix $1.m0.s $1 > /dev/null; rm $1.m0.s
       python3 patches/hazscan.py scan $1 | grep -q 'sites=0 ' || { echo "hazards in $1"; exit 1; }; }
mk() { local m=$1 n=$2 tag=$3 R=$4 S=$5 RC=$6 G=$7 xp=${8:-2}; local ex=""; [[ $S == 2 ]] && ex="repi=1 rpre=1"
  (( n * S > 16 )) && return 0
  python3 patches/gen3.py $o/m${m}_n${n}_$tag.s NT=$n K=5120 R=$R S=$S rows=c RC=$RC nt=1 xcd=1 xpos=$xp csa=1 $ex > /dev/null && hz $o/m${m}_n${n}_$tag.s && echo $G > $o/m${m}_n${n}_$tag.grid && echo built m${m}_n${n}_$tag; }
for n in 1 4; do
  mk 1152 $n ga 3 4 2 512;  mk 1152 $n gb 3 2 2 512;  mk 1152 $n gc 2 4 2 576;  mk 1152 $n gd 2 2 2 576
  mk 1152 $n ge 4 2 4 288;  mk 1152 $n gf 4 4 4 288;  mk 1152 $n gg 5 3 4 256
  mk 1792 $n ga 4 4 4 448;  mk 1792 $n gb 4 2 4 448;  mk 1792 $n gc 8 2 8 224;  mk 1792 $n gd 2 4 2 896
  mk 1792 $n ge 4 2 3 448;  mk 1792 $n gf 5 2 4 384;  mk 1792 $n gg 2 2 2 896
done
