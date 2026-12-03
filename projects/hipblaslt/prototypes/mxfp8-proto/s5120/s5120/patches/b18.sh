# b18.sh: fewer early weight tiles (around n11: pre=2 la=3 lb=4 lgp=1)
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1"
$P k/o1.s $X pre=1 la=3 lb=4
$P k/o2.s $X pre=2 la=2 lb=4
$P k/o3.s $X pre=2 la=3 lb=5
$P k/o4.s $X pre=2 la=3 lb=3
$P k/o5.s $X pre=1 la=2 lb=4
$P k/o6.s $X pre=2 la=3 lb=4 ord=P+B0+A2+B1+B2+B3
$P k/o7.s $X pre=2 la=3 lb=4 ord=P+B0+B1+A2+B2+B3
$P k/o8.s $X pre=2 la=4 lb=4
$P k/o9.s $X pre=2 la=3 lb=4 lrp=2
$P k/o10.s $X pre=2 la=3 lb=4 preload=12 ppre=1 bpre=1
