# b17.sh: combinations around the best (lb=4 + partial lgkm waits)
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1"
$P k/n1.s $X pre=3 la=3 lb=4
$P k/n2.s $X pre=4 la=4 lb=4
$P k/n3.s $X pre=3 la=4 lb=4
$P k/n4.s $X pre=3 la=3 lb=5
$P k/n5.s $X pre=3 la=3 lb=3
$P k/n6.s $X pre=3 la=3 lb=4 lrp=2
$P k/n7.s $X pre=3 la=3 lb=4 preload=12 ppre=1 bpre=1
$P k/n8.s $X pre=3 la=3 lb=4 aw=post
$P k/n9.s $X pre=3 la=3 lb=4 bo=pre
$P k/n10.s $X pre=4 la=4 lb=5
$P k/n11.s $X pre=2 la=3 lb=4
