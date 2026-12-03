#!/bin/bash
cd /home/rkayaith/aiter-custom-hipblaslt-image/tmp/gap-prototype-20261201/round7/rotgap
while ! grep -q Q5DONE results/hlogs/q5.log; do sleep 15; done
s=o-l512; date -u; RT_STRESS=20 bash patches/hz.sh check $s chk-$s 2>&1 | grep -o "^[a-z0-9]* {.ok.: [A-Za-z]*\|bitwise_equal_capture.: [A-Za-z]*" | paste -sd' '
for r in 1 2; do for t in timex times; do bash patches/hz.sh $t $s ${t}$r-$s 2>&1 | grep -E "^\{|GATE"; done; done; echo Q6DONE
