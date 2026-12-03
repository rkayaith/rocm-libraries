# b10.sh: preload=12, scale panels + activation tile 0 issued before the early weight tiles (bfirst)
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1 pre=3 la=3 preload=12 ppre=1 bfirst=1"
for lb in 2 3 4 8; do
$P k/u$lb.s $X bpre=1 lb=$lb
$P k/us$lb.s $X bpre=1 lb=$lb stamp=1
python3 patches/tstamp_asm.py k/us$lb.s k/ts8_u$lb.s ours8 >/dev/null
python3 patches/tstamp_asm.py k/u$lb.s k/ts6_u$lb.s ours6 >/dev/null
done
$P k/v4.s $X bpre=0 lb=4
$P k/vs4.s $X bpre=0 lb=4 stamp=1
python3 patches/tstamp_asm.py k/vs4.s k/ts8_v4.s ours8 >/dev/null
