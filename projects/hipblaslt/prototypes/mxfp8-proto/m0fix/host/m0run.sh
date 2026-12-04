#!/bin/bash
# m0run.sh STUDY BATCH: re-time one original batch with fixed kernels (same paired.py command), GPU 6 gate, up to 3 attempts.
S=$1; B=$2
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/$S
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-$S
O=$R/m0fix/results; mkdir -p $O/idle
avail=$(df --output=avail -B1 / | tail -1); [[ $avail -lt 107374182400 ]] && { echo "DISK below 100 GiB"; exit 3; }
for a in 1 2 3; do
  tag=$B-a$a
  for i in 1 2 3 4 5 6; do bash $R/patches/idle.sh m0fix-$tag-before >/dev/null && break; [[ $i == 6 ]] && { echo "BUSY $S $tag"; continue 2; }; sleep 20; done
  s=$O/idle/$tag-during.jsonl; : > $s
  python3 $R/patches/gate.py sample $s & mon=$!
  docker exec -w /workspace $C bash -lc "export HIP_VISIBLE_DEVICES=0 ASMLAB_LIB=/opt/rocm; source asmlab/scripts/env.sh >/dev/null 2>&1; cd patches; python3 paired.py ../m0fix/man/$B.json --mode time --telemetry --out ../m0fix/results/$B.json" > $O/$tag.log 2>&1
  rc=$?
  kill $mon; wait $mon 2>/dev/null
  g=$(python3 $R/patches/gate.py check $s | tee $O/idle/$tag-gate.txt | tail -1)
  echo "$S $B a$a rc=$rc $g"
  [[ $rc != 0 ]] && exit 4
  echo "$g" | grep -q FAIL || exit 0
done
exit 5
