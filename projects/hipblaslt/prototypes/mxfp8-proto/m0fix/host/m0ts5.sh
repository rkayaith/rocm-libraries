#!/bin/bash
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m0fix
until grep -q FINALDONE final.log; do sleep 20; done
while read s b args; do
  R=../$s; C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-$s; O=$R/m0fix/results/ts
  for a in 1 2 3; do
    for i in 1 2 3 4 5 6; do bash $R/patches/idle.sh m0fix-$b-ts5 >/dev/null && break; sleep 20; done
    sm=$O/idle/$b-ts5-a$a.jsonl; : > $sm; python3 $R/patches/gate.py sample $sm & mon=$!
    docker exec -w /workspace $C bash -lc "export HIP_VISIBLE_DEVICES=0 ASMLAB_LIB=/opt/rocm; source asmlab/scripts/env.sh >/dev/null 2>&1; cd patches; python3 paired.py ../m0fix/man/$b.json $args --out ../m0fix/results/ts/$b.json" > $O/$b-ts5-a$a.log 2>&1; rc=$?
    kill $mon; wait $mon 2>/dev/null; gl=$(python3 $R/patches/gate.py check $sm | tail -1)
    echo "TS5 $s $b a$a rc=$rc $gl"; [[ $rc != 0 ]] && break; echo "$gl" | grep -q FAIL || break
  done
done <<'L'
s4096b ts1 --mode tstamp --iters 104
s4096b ts3 --mode tstamp --graph --iters 84
s4096b ts4 --mode tstamp --graph --iters 84
s4096b ts5 --mode tstamp --graph --iters 84
s4096b ts6 --mode tstamp --graph --iters 84
m4096n128 ts4 --mode tstamp2 --graph --iters 20
L
echo TS5DONE
