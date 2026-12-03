#!/bin/bash
# final_runs.sh N: three paired runs of different composition (r1 full chain + LOO + FlyDSL best set, r2 final + FlyDSL
# sweep leaders + prod, r3 full chain in reverse order) on GPU 6 with the relaxed gate.
cd "$(dirname "$0")/.."; n=$1; sh=${n}_6144_25600
c() { echo "sk4:sk/m25600_n${n}_r4:6400:64 ring:chain/n${n}_2_ring:256:256 csa:chain/n${n}_3_csa:256:256:plc align:chain/n${n}_4_align:256:320:plc window:chain/n${n}_5_window:256:320:plc split:chain/n${n}_6_split:256:256:plc regepi:chain/n${n}_7_regepi:256:256:plc"; }
loo="loo_csa:chain/n${n}_loo_csa:256:256 loo_nt:chain/n${n}_loo_nt:256:256:plc loo_xcd:chain/n${n}_loo_xcd:256:256:plc loo_win:chain/n${n}_loo_win:256:256:plc"
F="--flyk=fw0=t16x128x512_w1x4_nb6_sk1_bd3_nt_xcd_sps --flyk=fw7=t16x128x256_w1x4_nb8_sk1_bd3_nt_xcd_sps --flyk=fw1=t16x128x512_w1x4_nb8_sk1_bd3_nt_xcd_sps"
F2="$F --flyk=fw2=t16x128x512_w1x4_nb7_sk1_bd2_nt_xcd_sps --flyk=fw18=t16x128x512_w1x4_nb5_sk1_bd3_nt_xcd_sps"
P="--v=prod=plain:prod:0:0"
case $2 in
  r1) patches/dec_t.sh fin2-r1-n$n $sh $P $(c) $loo $F ;;
  r2) patches/dec_t.sh fin2-r2-n$n $sh $F2 regepi:chain/n${n}_7_regepi:256:256:plc $P ;;
  r3) patches/dec_t.sh fin2-r3-n$n $sh $F $(echo $loo $(c) | tr ' ' '\n' | tac | tr '\n' ' ') $P ;;
esac
