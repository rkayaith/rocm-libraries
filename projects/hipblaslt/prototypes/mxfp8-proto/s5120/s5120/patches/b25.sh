# b25.sh: later weight tiles issued at the end of the prologue (after the activations) instead of at K-tile waits
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
F="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1 pre=2"
B="P+B0+B1+B2+B3+B4+B5+B6+B7"
$P k/v1.s $F la=8 ord=A2+A3+$B+A4+A5+A6+A7
$P k/v2.s $F la=6 ord=A2+A3+$B+A4+A5
$P k/v3.s $F la=5 ord=A2+A3+$B+A4
$P k/v4.s $F la=8 ord=A2+A3+P+B0+B1+B2+B3+A4+B4+A5+B5+A6+B6+A7+B7
$P k/v5.s $F la=8 ord=A2+A3+P+B0+B1+B2+B3+B4+B5+A4+B6+A5+B7+A6+A7
$P k/v6.s $F la=6 ord=A2+A3+P+B0+B1+B2+B3+B4+B5+A4+B6+A5+B7
