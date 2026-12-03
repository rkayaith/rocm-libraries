#!/bin/bash
# bld.sh LIST (GEN=64 for gen64.py, default gen128.py) (local or container, cwd = task root): each line "NAME GRID OPTS..." -> kernels/NAME.s from gen128.py on base/l128-prod.s,
# then hazfix.py; prints the rt.py --v spec of every built kernel (one line). Lines starting with # are skipped.
# Shape options per line: M= N= K= (gen128 options; see its docstring).
set -e
specs=()
while read -r name grid opts; do
  [[ -z $name || $name == \#* ]] && continue
  python3 patches/gen${GEN:-128}.py base/l128-prod.s kernels/${KD:-}$name.s $opts > /dev/null
  python3 patches/hazfix.py kernels/${KD:-}$name.s | grep -v "m0-ldsdma=0 valu-sgpr-vmem=0 valu-vgpr-readlane=0 label-entry-m0-consumers=0" >&2 || true
  python3 patches/hazscan.py scan kernels/${KD:-}$name.s | grep -v " sites=0 " >&2 || true
  lay=p; [[ " $opts " == *" CS=1 "* ]] && lay=pc
  specs+=("--v $name=$lay:kernels/${KD:-}$name.s:$grid:${INFO:-0}")
done < "$1"
echo "${specs[*]}"
