cd /workspace
P="python3 patches/fast.py k/w2n4.s"
X="pre=3 aw=post cs=1 sp=1 st=plain nops=0 a1=1 vacc=1"
for w in 1 2; do
$P k/o${w}a.s waves=$w $X la=3
$P k/o${w}b.s waves=$w $X la=4
$P k/o${w}c.s waves=$w $X la=5 ord=P+B0+B1+B2+A3+B3+A4+B4+B5+B6+B7
$P k/o${w}d.s waves=$w $X la=8 ord=P+B0+B1+B2+A3+B3+A4+B4+A5+B5+A6+B6+A7+B7
$P k/o${w}e.s waves=$w $X la=6 ord=P+B0+B1+B2+A3+B3+A4+B4+A5+B5+B6+B7
$P k/o${w}f.s waves=$w $X la=4 ord=P+B0+B1+B2+A3+B3+B4+B5+B6+B7
done
