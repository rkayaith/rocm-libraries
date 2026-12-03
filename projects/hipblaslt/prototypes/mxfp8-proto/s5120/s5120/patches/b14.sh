# b14.sh: diagnostic (wrong output) - work spread over more CUs without the reduction: WG = UNITS K tiles of 32 rows
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 pre=3 la=3"
$P k/dk8g160.s $X units=8 grid=160
$P k/dk5g256.s $X units=5 grid=256
$P k/dk4g320.s $X units=4 grid=320
$P k/dk4g256.s $X units=4 grid=256
$P k/dk5g256l.s $X units=5 grid=256 lgp=1
for n in dk8g160 dk5g256 dk4g320; do python3 patches/tstamp_asm.py k/$n.s k/ts6_$n.s ours6 >/dev/null; done
