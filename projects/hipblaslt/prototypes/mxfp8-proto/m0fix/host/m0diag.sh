#!/bin/bash
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/m0fix
until grep -q TSDONE ts.log; do sleep 30; done
run(){ s=$1; shift; C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-$s; R=../$s
  for i in $(seq 1 12); do bash $R/patches/idle.sh m0fix-diag >/dev/null && break; sleep 20; done
  avail=$(df --output=avail -B1 / | tail -1); [[ $avail -lt 107374182400 ]] && { echo DISK; exit 3; }
  echo "DIAG $s $*"; docker exec -w /workspace $C bash -lc "bash /workspace/m0fix/$*" 2>&1 | tail -6; }
run s4096b att.sh c8 ../m0fix/man/att2.json c8 Cijk_ 4
run s5120 att.sh fin ../m0fix/man/att.json c8_fin Cijk_ 20
for l in c6 d6A dk5g256; do run s5120 pmc.sh $l ../m0fix/man/pmc1.json $l Cijk_ 48; done
run m4096n128 att.sh y0 ../m0fix/man/a1.json y0 Cijk_ 3
run m4096n128 att.sh g0 ../m0fix/man/a2.json g0 Cijk_ 3
run m4096n128 att.sh fin ../m0fix/man/a4.json c12_fin Cijk_ 3
run m4096n128 pmc.sh fin ../m0fix/man/p1.json c12_fin Cijk_ 48
run m4096n128 pmc.sh lin ../m0fix/man/p1.json a_xm Cijk_ 48
echo DIAGDONE
