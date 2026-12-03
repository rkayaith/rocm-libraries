#!/bin/bash
# q3: n2048b and m1792n512 grouped-prefetch screening, both bindings
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/rotgap
for s in b-n2048 g-m1792; do
  date -u
  RT_STRESS=20 bash patches/hz.sh check $s chk-$s 2>&1 | grep -o "^[a-z0-9]* {.ok.: [A-Za-z]*\|bitwise_equal_capture.: [A-Za-z]*" | paste -sd' '
  for t in timex times; do bash patches/hz.sh $t $s ${t}1-$s 2>&1 | grep -E "^\{|GATE"; done
done
