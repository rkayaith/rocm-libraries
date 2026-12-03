# b3.sh: lookahead / early-tile sweep at c6 (2-wave, compact scales, scale panel, plain stores, epilogue trim)
cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="cs=1 sp=1 st=plain nops=0 a1=1 vacc=1"
for pl in 1:1 1:2 2:2 1:3 2:3 3:3 2:4 4:5 3:5; do p=${pl%%:*}; l=${pl##*:}
$P k/e$p$l.s $X pre=$p la=$l
python3 patches/tstamp_asm.py k/e$p$l.s k/ts7_e$p$l.s ours7 >/dev/null
done
python3 patches/tstamp_asm.py k/d6B.s k/ts_d6B.s ours6 >/dev/null
python3 patches/tstamp_asm.py k/d6AB.s k/ts_d6AB.s ours6 >/dev/null
python3 patches/tstamp_asm.py k/d6A.s k/ts_d6A.s ours6 >/dev/null
