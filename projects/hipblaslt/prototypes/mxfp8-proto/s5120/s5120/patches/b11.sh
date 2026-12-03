# b11.sh: LDS-read prefetch placement (lrp) and partial lgkmcnt waits (lgp), at c6 and at lb=4
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 pre=3 la=3"
for r in 0 1 2; do for g in 0 1; do
$P k/l$r$g.s $X lrp=$r lgp=$g
$P k/m$r$g.s $X lrp=$r lgp=$g lb=4
done; done
$P k/dl11AB.s $X lrp=1 lgp=1 dno=AB
$P k/dl21AB.s $X lrp=2 lgp=1 dno=AB
