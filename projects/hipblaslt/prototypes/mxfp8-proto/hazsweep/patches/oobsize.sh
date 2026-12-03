#!/bin/bash
# oobsize.sh (host side, GPU 5): route512 chain rows (launched as route512's harness did: GSU = kernel info0 = 1) and
# the generated tile48 base. Per role: tail guard at pad 0; on a fault, pads 16..65536 until clean (the smallest clean pad
# bounds the overread past the end); head guard at pad 0 (reads before the start).
R=/home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/hazsweep; cd $R
for kw in base/t48-gen:0x40010006 r512/route512-t48-dl:0x40010006 r512/route512-t48-dl:0x80006 r512/route512-t48-d2r3l:0x80006 r512/route512-r6-early:0x80006 r512/route512-r6-ew:0x80006 r512/route512-r6-ewb:0x80006 r512/route512-r6-ewbs:0x80006 r512/route512-r6-sp:0x80006 r512/route512-r6-spp:0x80006 r512/route512-r6-sps:0x80006 r512/align512-r6-asr:0x80006 r512/route512-r6-ewbsb:0x80006 r512/route512-x-d2r4l-ewb:0x80006 fix/route512-r6-sps:0x80006 fix/route512-r6-asr:0x80006; do
  k=${kw%%:*}; w=${kw#*:}; t=$(echo $k | tr / _)_$w; V="--v k=p:kernels/$k.s:198:$w:info0=1"
  for ro in X SX W SW; do
    for p in 0 16 64 128 256 512 4096 65536; do
      r=$(bash patches/guard.sh 512_5120_1152 $ro $p sz-$t-$ro-$p $V 2>&1 | grep GUARDRUN); echo "SIZE $t $ro tail ${r#*pad=}" | cut -c1-260
      [[ $r == *fault=0* ]] && break
    done
    r=$(RT_GUARD_HEAD=1 bash patches/guard.sh 512_5120_1152 $ro 0 hd-$t-$ro $V 2>&1 | grep GUARDRUN); echo "SIZE $t $ro head ${r#*pad=}" | cut -c1-260
  done
done
