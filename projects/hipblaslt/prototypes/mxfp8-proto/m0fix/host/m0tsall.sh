#!/bin/bash
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m0fix
until grep -q ALLDONE all.log; do sleep 30; done
while read s b mode g; do
  R=../$s; C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-$s; O=$R/m0fix/results/ts; mkdir -p $O/idle
  [[ -f $O/$b.json ]] && continue
  avail=$(df --output=avail -B1 / | tail -1); [[ $avail -lt 107374182400 ]] && { echo DISK; break; }
  for a in 1 2 3; do
    for i in 1 2 3 4 5 6; do bash $R/patches/idle.sh m0fix-$b-ts-before >/dev/null && break; sleep 20; done
    sm=$O/idle/$b-a$a.jsonl; : > $sm; python3 $R/patches/gate.py sample $sm & mon=$!
    docker exec -w /workspace $C bash -lc "export HIP_VISIBLE_DEVICES=0 ASMLAB_LIB=/opt/rocm; source asmlab/scripts/env.sh >/dev/null 2>&1; cd patches; python3 paired.py ../m0fix/man/$b.json --mode $mode $g --out ../m0fix/results/ts/$b.json" > $O/$b-a$a.log 2>&1; rc=$?
    kill $mon; wait $mon 2>/dev/null; gl=$(python3 $R/patches/gate.py check $sm | tail -1)
    echo "TS $s $b a$a rc=$rc $gl"
    [[ $rc != 0 ]] && break
    echo "$gl" | grep -q FAIL || break
    rm -f $O/$b.json
  done
done < tsbatches.txt
echo TSDONE
