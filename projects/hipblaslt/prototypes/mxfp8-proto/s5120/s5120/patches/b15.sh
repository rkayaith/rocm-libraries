# b15.sh: L2 prefetch helper WGs on the 96 idle CUs (grid 256)
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 pre=3 la=3 grid=256"
for t0 in 2 3 4 5; do $P k/hp$t0.s $X help=$t0; done
$P k/hp3l4.s $X help=3 lb=4
$P k/hp3nt.s $X help=3 hpol=nt
$P k/hp0.s $X help=8
for n in hp3 hp4; do python3 patches/tstamp_asm.py k/$n.s k/ts6_$n.s ours6 >/dev/null; done
