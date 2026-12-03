# b6.sh: arrival stamps (weight tile 0, scale panels, activation tile 0) for c6 and lb=1/2/4 variants
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 pre=3 la=3 stamp=1"
$P k/s_c6.s $X
$P k/s_g1.s $X lb=1
$P k/s_g2.s $X lb=2
$P k/s_g4.s $X lb=4
$P k/s_d6A.s $X dno=A
$P k/s_d6B.s $X dno=B
for n in c6 g1 g2 g4 d6A d6B; do python3 patches/tstamp_asm.py k/s_$n.s k/ts8_$n.s ours8 >/dev/null; done
