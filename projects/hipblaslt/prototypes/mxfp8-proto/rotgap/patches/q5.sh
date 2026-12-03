#!/bin/bash
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/rotgap
for s in e-n2048 f-n512 l-l128; do
  date -u; RT_STRESS=20 bash patches/hz.sh check $s chk-$s 2>&1 | grep -o "^[a-z0-9]* {.ok.: [A-Za-z]*\|bitwise_equal_capture.: [A-Za-z]*" | paste -sd' '
  for t in timex times; do bash patches/hz.sh $t $s ${t}1-$s 2>&1 | grep -E "^\{|GATE"; done
done; echo Q5DONE
