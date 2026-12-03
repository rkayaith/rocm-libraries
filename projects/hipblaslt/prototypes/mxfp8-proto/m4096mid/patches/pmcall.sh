#!/bin/bash
# pmcall.sh (container): counters (GPU 6) of the finals, their FlyDSL-grid-order leave-one-out and FlyDSL's best configs.
cd /workspace
PMC_ONLY="TCC_EA0_RDREQ_sum TCC_EA0_RDREQ_128B_sum TCC_EA0_RDREQ_64B_sum TCC_EA0_RDREQ_32B_sum" bash patches/pmc.sh x 512_1280_4096 --no-real --v n6=p:kernels/c512/n6.s:256:0 > /dev/null 2>&1
for v in "fin512 512 --v n6=p:kernels/c512/n6.s:256:0" "lomap512 512 --v lo_map=p:kernels/c512/lo_map.s:256:0" "fly512 512 --flyk fb=t128x64x128_w1x4_nb5_sk1_bd3" \
         "fin2048 2048 --v m7=p:kernels/c2048/m7.s:256:0" "lomap2048 2048 --v lo_map=p:kernels/c2048/lo_map.s:256:0" "fly2048 2048 --flyk fb=t128x256x128_w1x4_nb3_sk1_bd2"; do
  set -- $v; l=$1; sh=$2; shift 2
  echo "== $l"; PMC_RE="${PMC_RE:-Cijk_|bmm}" bash patches/pmc.sh $l ${sh}_1280_4096 --no-real "$@" 2>&1 | tail -40
done
