#!/bin/bash
# fin_runs.sh SHAPE RUN: final paired runs (host side via tm.py), three different orders, FlyDSL tuned + neighbourhood sweep
# in every run on the same buffers; sacrificial copies of the final flank prod.
cd "$(dirname "$0")/.."; sh=$1; r=$2
K="0x40010001:block=128,sk=5120/32/2048/32/32/256/0"; S=kernels/fin
case $sh in
32_2048_5120)
  V="base=pc:$S/n32_0_base.s:160:$K alook=pc:$S/n32_1_alook.s:160:$K xlds=pc:$S/n32_2_xlds.s:160:$K looal=pc:$S/n32_loo_alook.s:160:$K"
  FIN=xlds; FLY="$(docker exec rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk python3 /workspace/patches/flysweep.py 32 2048 5120 8 2>/dev/null) --flyk fs20=flydsl_bmm_mxfp8_mfma_t32x32x512_w1x2_nb5_sk1_bd2_nt_xcd_sps --flyk fs21=flydsl_bmm_mxfp8_mfma_t32x32x512_w1x2_nb4_sk1_bd2_nt_sps"
  OURS="base alook xlds looal" ;;
4_2048_5120|4_1280_8192)
  [[ $sh == 4_2048_5120 ]] && { p=n4a; G=640; } || { p=n4b; G=1024; }
  X=":$G:0:relayout=2,block=64,p32=40/$G"
  V="base=plain:$S/${p}_0_base.s$X csa=plc:$S/${p}_1_csa.s$X repi=plc:$S/${p}_2_repi.s$X loocsa=plain:$S/${p}_loo_csa.s$X"
  FIN=repi; IFS=_ read T H1 H2 <<< "$sh"; FLY="$(docker exec rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk python3 /workspace/patches/flysweep.py $T $H1 $H2 8 2>/dev/null)"
  OURS="base csa repi loocsa" ;;
esac
FL="flydsl $(echo $FLY | grep -o 'fs[0-9]*=' | tr -d '=' | tr '\n' ' ')"
ARGS=""; for v in $V; do ARGS="$ARGS --v $v"; done
SAC="$(echo $V | tr ' ' '\n' | grep "^$FIN=")"
case $r in
  1) ORD="prod $OURS $FL" ;;
  2) ORD="$(echo $OURS | tr ' ' '\n' | tac | tr '\n' ' ') $FL prod" ;;
  3) ORD="$(echo $FL | tr ' ' '\n' | tac | tr '\n' ' ') prod $(echo $OURS | tr ' ' '\n' | sort -r | tr '\n' ' ')" ;;
esac
ORD=$(echo $ORD | tr -s ' ' | tr ' ' ',')
python3 patches/tm.py fin$r-$sh $sh $SAC $ORD $ARGS $FLY
