# b5.sh: activations before weights (weights after the kernarg wait), at c6
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 la=3"
B="+B1+B2+B3+B4+B5+B6+B7"
$P k/h1.s $X pre=0 ord=P+B0+A0+A1+A2$B
$P k/h2.s $X pre=0 ord=P+B0+B1+A0+A1+A2+B2+B3+B4+B5+B6+B7
$P k/h3.s $X pre=0 ord=P+B0+B1+B2+B3+A0+A1+A2+B4+B5+B6+B7
$P k/h4.s $X pre=0 ord=P+B0+B1+B2+B3+B4+B5+B6+B7+A0+A1+A2
$P k/h5.s $X pre=1 ord=P+B0+A1+A2$B
$P k/h6.s $X pre=0 ord=P+B0+A0+A1+A2+B1+B2+B3 lb=4
$P k/h7.s $X pre=0 ord=A0+P+B0+A1+A2$B
$P k/h8.s $X pre=0 ord=P+A0+B0+A1+A2$B
for h in 1 2 3 4 5 6 7 8; do python3 patches/tstamp_asm.py k/h$h.s k/ts7_h$h.s ours7 >/dev/null; done
