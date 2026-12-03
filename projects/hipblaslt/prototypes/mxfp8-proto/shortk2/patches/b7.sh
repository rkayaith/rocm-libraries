#!/bin/bash
# b7.sh: asymmetric-split-exchange kernels (consumer K tiles 2..7 + producer K tiles 0..1, data-flag exchange), N=32
set -e; cd /workspace; o=kernels/n32; mkdir -p $o kernels/tmp
P="python3 patches/fast.py ext/s5120-w2n4.s"
W2="m=5120 k=2048 pre=2 la=4 cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1"
hz() { python3 patches/hazfix.py $1 > /dev/null; cp $1 $1.m0.s; python3 patches/hazscan.py fix $1.m0.s $1 > /dev/null; rm $1.m0.s
       python3 patches/hazscan.py scan $1 | grep -q 'sites=0 ' || { echo "hazards in $1"; python3 patches/hazscan.py scan $1 | tail -2; exit 1; }; }
x() { local k=$1 cargs=$2 pargs=$3 st=$4
      $P kernels/tmp/$k-c.s $W2 xmode=c kofs=2 $cargs > /dev/null; $P kernels/tmp/$k-p.s $W2 xmode=p kofs=0 nkt=2 la=2 $pargs > /dev/null
      python3 patches/stitch.py kernels/tmp/$k-c.s kernels/tmp/$k-p.s $o/$k.s $st; hz $o/$k.s; echo built $k; }
x x62 "" "" lds=98304
x x62s "" "" ""
x x62e4 "pearly=4" "" lds=98304
x x62e3 "pearly=3" "" lds=98304
x x62e5 "pearly=5" "" lds=98304
x dgx62n "xnop=1" "" lds=98304
x dgcons "xnop=1" "xexit=1" lds=98304
x dgcons56 "xnop=1" "xexit=1" ""
x dgprod "xexit=1" "" lds=98304
(cd $o && sha256sum *.s > SHA256SUMS)
