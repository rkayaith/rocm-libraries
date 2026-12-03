# b22.sh: stamps separating issue time from arrival (stamp=2: prologue issue done; stamp=3: gate release = weight tile 0 arrival)
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1 pre=2 la=4"
$P k/y_fin.s $X stamp=2
$P k/y_g1.s $X stamp=3 agate=1
$P k/y_g1x.s $X stamp=3 agate=1 dno=B
$P k/y_r2.s $X stamp=2 bramp=2+2+4
$P k/y_l4.s $X stamp=2 lb=4
for n in fin g1 g1x r2 l4; do python3 patches/tstamp_asm.py k/y_$n.s k/ts8_y$n.s ours8 >/dev/null; done
