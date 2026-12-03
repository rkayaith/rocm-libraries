#!/bin/bash
# padsweep.sh NAME SPECBASE LABEL STEP (in the container, /workspace): code-placement diagnostic. For the original and the
# fixed (hz) kernel, insert P bytes of `s_nop 0` (P = 0, STEP, ..., 64 - STEP; executed at most once) directly before LABEL
# and write specs/pad-NAME.txt with all variants (o<P> original, h<P> fixed), launched like specs/SPECBASE.txt.
set -e; cd /workspace; name=$1; base=$2; lab=$3; step=$4
k=$(sed -n '2,$p' specs/$base.txt | tr ' ' '\n' | grep -o "kernels/orig/[^:]*" | head -1 | sed 's#kernels/orig/##; s#\.s$##')
launch=$(sed -n '2,$p' specs/$base.txt | tr ' ' '\n' | grep "kernels/orig/$k.s" | head -1)
lay=${launch#*=}; lay=${lay%%:*}; tail=${launch#*kernels/orig/$k.s:}
mkdir -p kernels/pad; V=""
for v in orig hz; do for ((p = 0; p < 64; p += step)); do
  out=kernels/pad/$k-$v-p$p.s
  python3 - "$v" "$p" <<PY
import sys
src = open('kernels/' + sys.argv[1] + '/$k.s').read().split('\n'); p = int(sys.argv[2])
i = next(j for j, l in enumerate(src) if l.startswith('$lab:'))
src[i:i] = ['s_nop 0 // padsweep'] * (p // 4)
open('$out', 'w').write('\n'.join(src))
PY
  V="$V --v ${v:0:1}$p=$lay:$out:$tail"
done; done
{ head -1 specs/$base.txt; echo "$V"; } > specs/pad-$name.txt
echo "padsweep $name: $(ls kernels/pad/$k-* | wc -l) kernels, label $lab"
