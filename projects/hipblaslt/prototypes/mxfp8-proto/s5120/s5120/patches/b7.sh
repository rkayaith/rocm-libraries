# b7.sh: preload=12 (dwords 4-15: sizes + all four addresses) -> scale panels / activation tiles before the kernarg wait
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 pre=3 la=3 preload=12"
$P k/p0.s $X
$P k/p1.s $X ppre=1
$P k/p2.s $X ppre=1 bpre=1
$P k/p3.s $X ppre=1 bpre=2
$P k/p4.s $X ppre=1 bpre=8
$P k/p5.s $X ppre=1 bpre=1 lb=4
$P k/p6.s $X ppre=1 bpre=3
for n in p1 p2 p3; do $P k/s_$n.s $X ppre=1 bpre=${n#p} stamp=1 >/dev/null; done
$P k/s_p1.s $X ppre=1 stamp=1
$P k/s_p2.s $X ppre=1 bpre=1 stamp=1
$P k/s_p3.s $X ppre=1 bpre=2 stamp=1
for n in p1 p2 p3; do python3 patches/tstamp_asm.py k/s_$n.s k/ts8_$n.s ours8 >/dev/null; done
