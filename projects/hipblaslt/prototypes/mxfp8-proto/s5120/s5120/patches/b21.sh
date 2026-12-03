# b21.sh: start-up interplay - weights strictly first (gate), activation ramp, wave priority, fill split across waves/WGs
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
F="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 lgp=1"
X="$F pre=2 la=4"
$P k/z_g1.s $X agate=1
$P k/z_g2.s $X agate=2
$P k/z_g1w.s $X agate=1 agsel=w1
$P k/z_g2w.s $X agate=2 agsel=w1
$P k/z_g1o.s $X agate=1 agsel=odd
$P k/z_g2o.s $X agate=2 agsel=odd
$P k/z_r2.s $X bramp=2+2+4
$P k/z_r3.s $X bramp=3+5
$P k/z_r4.s $X bramp=4+4
$P k/z_r1.s $X bramp=1+3+4
$P k/z_r2p.s $X bramp=2+2+4 bo=pre
$P k/z_r2g.s $X bramp=2+6 agate=1
$P k/z_p3.s $X prio=3
$P k/z_p3w.s $X prio=3 wprio=3
$P k/z_g1p.s $X agate=1 prio=3
$P k/z_g1r.s $X agate=1 bramp=4+4
$P k/z_g1a3.s $F pre=2 la=3 agate=1
$P k/z_g2p3.s $F pre=3 la=4 agate=2
for n in g1 g2 g1w g2o r2 r3 p3; do $P k/zs_$n.s $X stamp=1 $(case $n in g1) echo agate=1;; g2) echo agate=2;; g1w) echo agate=1 agsel=w1;; g2o) echo agate=2 agsel=odd;; r2) echo bramp=2+2+4;; r3) echo bramp=3+5;; p3) echo prio=3;; esac) >/dev/null; python3 patches/tstamp_asm.py k/zs_$n.s k/ts8_z$n.s ours8 >/dev/null; done
