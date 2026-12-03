# b8.sh: diagnostic - activation K tiles rotated per WG (L2 channel spread), arrival stamps
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 pre=3 la=3"
$P k/r_c6.s $X brot=1
$P k/r_g4.s $X brot=1 lb=4
$P k/rs_c6.s $X brot=1 stamp=1
$P k/rs_g1.s $X brot=1 stamp=1 lb=1
$P k/rs_dA.s $X brot=1 stamp=1 dno=A
for n in c6 g1 dA; do python3 patches/tstamp_asm.py k/rs_$n.s k/ts8r_$n.s ours8 >/dev/null; done
