# b12.sh: stream-rate diagnostics with the fast compute loop (lrp=1 lgp=1): weights only / activations only / no loads
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 pre=3 la=3 lrp=1 lgp=1"
for d in A B AB; do $P k/dl11$d.s $X dno=$d; python3 patches/tstamp_asm.py k/dl11$d.s k/ts6_dl11$d.s ours6 >/dev/null; done
for la in 4 8; do $P k/dw$la.s $X dno=B la=$la pre=3; python3 patches/tstamp_asm.py k/dw$la.s k/ts6_dw$la.s ours6 >/dev/null; done
$P k/l11.s $X; python3 patches/tstamp_asm.py k/l11.s k/ts6_l11.s ours6 >/dev/null
