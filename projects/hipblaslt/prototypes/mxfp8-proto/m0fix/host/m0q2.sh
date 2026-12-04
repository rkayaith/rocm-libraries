#!/bin/bash
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m0fix
until grep -q DIAGDONE diag.log 2>/dev/null; do sleep 30; done
while read s b; do bash m0run.sh $s $b; echo "DONE2 $s $b rc=$?"; done < batches2.txt
sed -e 's/until grep -q ALLDONE all.log; do sleep 30; done//' -e 's/tsbatches.txt/tsbatches2.txt/' -e 's/TSDONE/TS2DONE/' m0tsall.sh > m0tsall2.sh
bash m0tsall2.sh
echo Q2DONE
