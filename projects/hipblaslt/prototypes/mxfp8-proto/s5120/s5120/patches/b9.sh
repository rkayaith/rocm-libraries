# b9.sh: preload=12 early panels + activation tile 0, later activation tiles staggered (lb)
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 pre=3 la=3 preload=12 ppre=1"
for lb in 1 2 3 4; do
$P k/q$lb.s $X bpre=1 lb=$lb
$P k/qs$lb.s $X bpre=1 lb=$lb stamp=1
python3 patches/tstamp_asm.py k/qs$lb.s k/ts8_q$lb.s ours8 >/dev/null
python3 patches/tstamp_asm.py k/q$lb.s k/ts6_q$lb.s ours6 >/dev/null
done
$P k/qb2l4.s $X bpre=2 lb=4
$P k/qb2l3.s $X bpre=2 lb=3
$P k/qp2l4.s $X bpre=1 lb=4 pre=2
