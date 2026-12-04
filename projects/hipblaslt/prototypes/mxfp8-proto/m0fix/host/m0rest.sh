#!/bin/bash
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m0fix
until grep -q ALLDONE all.log; do sleep 20; done
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-m4096n128
avail=$(df --output=avail -B1 / | tail -1); [[ $avail -lt 107374182400 ]] && { echo DISK; exit 3; }
for i in $(seq 1 12); do bash ../m4096n128/patches/idle.sh m0fix-cap >/dev/null && break; sleep 20; done
docker exec -w /workspace $C bash -lc '
E3="ASMLAB_T=128 ASMLAB_H1=1280 ASMLAB_H2=4096 HIP_VISIBLE_DEVICES=0"
mkdir -p results/cap
timeout 900 bash asmlab/scripts/capture.sh /workspace/results/cap/prod hipbmm ASMLAB_LIB=prod $E3 > results/m0fix-capture-prod.log 2>&1; echo prod $?
timeout 900 bash asmlab/scripts/capture.sh /workspace/results/cap/flydsl flydsl $E3 > results/m0fix-capture-flydsl.log 2>&1; echo flydsl $?
for n in ga2d256n4 gb2d256n4; do bash patches/mkcap.sh $n $n MT HIP_VISIBLE_DEVICES=0 2>&1 | tail -2; done
ls results/cap/*/' 
echo CAPDONE
grep '^m4096n128' batches.txt | grep -v tune1 > batches3.txt; cat batches2.txt | grep -v '^m4096n128' >> batches3.txt
while read s b; do bash m0run.sh $s $b; echo "DONE3 $s $b rc=$?"; done < batches3.txt
cat tsbatches.txt tsbatches2.txt > tsbatches3.txt
sed -e 's/until grep -q ALLDONE all.log; do sleep 30; done//' -e 's/tsbatches.txt/tsbatches3.txt/' m0tsall.sh > m0tsall3.sh; bash m0tsall3.sh
sed -e 's/until grep -q TSDONE ts.log; do sleep 30; done//' m0diag.sh > m0diag3.sh; bash m0diag3.sh
echo RESTDONE
