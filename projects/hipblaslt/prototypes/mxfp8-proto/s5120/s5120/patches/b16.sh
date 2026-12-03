# b16.sh: diagnostic - 256 WGs x 5 K tiles with a split-K exchange chain (upper bound of a Stream-K tail)
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 pre=3 la=3"
$P k/dx5.s $X units=5 grid=256 xchg=1
$P k/dx8.s $X units=8 grid=160 xchg=1
$P k/dx5l.s $X units=5 grid=256 xchg=1 lgp=1
$P k/dk5p2.s $X units=5 grid=256 pre=2
$P k/dk5l4.s $X units=5 grid=256 la=4 pre=3
