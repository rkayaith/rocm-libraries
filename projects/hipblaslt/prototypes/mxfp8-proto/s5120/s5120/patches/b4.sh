# b4.sh: activation-tile lookahead (lb) at c6
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 pre=3 la=3"
for lb in 1 2 3 4 6; do for bo in pre post; do
$P k/g$lb$bo.s $X lb=$lb bo=$bo
python3 patches/tstamp_asm.py k/g$lb$bo.s k/ts7_g$lb$bo.s ours7 >/dev/null
done; done
