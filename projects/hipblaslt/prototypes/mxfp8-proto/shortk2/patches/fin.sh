#!/bin/bash
# fin.sh TAGPREFIX [SHAPES...] (host): final paired runs, three orders per shape, variants from patches/final.txt
# ('SHAPE SAC V...': chain rows, final, leave-one-out; SAC = final, its copies flank prod). FlyDSL: tuned + flysweep
# neighbourhood + flyx.txt + flyref.txt (refinement around the wide-sweep best) in every run, same buffers.
cd "$(dirname "$0")/.."; p=$1; shift
while read sh sac vs; do
  [[ -z $sh || $sh == \#* ]] && continue
  [[ $# -gt 0 && " $* " != *" $sh "* ]] && continue
  for r in 1 2 3; do TX_FLYR=1 python3 patches/tx.py $p$r-$sh $sh $r $sac $vs | grep -E "PASS|DISCARD|FAILED" | cut -c1-200; done
done < patches/final.txt
