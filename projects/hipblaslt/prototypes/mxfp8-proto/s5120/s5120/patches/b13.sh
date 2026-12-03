# b13.sh: cooperative L2 warm-up of the activations (xpf) with preload=12
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 pre=3 la=3 preload=12 xpf=1"
$P k/x1.s $X
$P k/x2.s $X lb=4
$P k/x3.s $X ppre=1 bpre=1 lb=4
$P k/x4.s $X ppre=1 bpre=1
$P k/x5.s $X lgp=1 lb=4
$P k/x6.s $X xpfs=0
for n in 1 2 3; do python3 patches/tstamp_asm.py k/x$n.s k/ts6_x$n.s ours6 >/dev/null; done
$P k/xs1.s $X stamp=1; python3 patches/tstamp_asm.py k/xs1.s k/ts8_x1.s ours8 >/dev/null
$P k/xs2.s $X stamp=1 lb=4; python3 patches/tstamp_asm.py k/xs2.s k/ts8_x2.s ours8 >/dev/null
