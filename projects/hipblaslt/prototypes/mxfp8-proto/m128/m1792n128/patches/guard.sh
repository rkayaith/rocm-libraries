#!/bin/bash
# guard.sh SHAPE ROLES PAD TAG VARIANT-ARGS... (host side): out-of-bounds read probe on timing GPU 5 (fault tests only there). Every slot's tensors of
# ROLES (comma list of X,SX,W,SW) are copied to buffers ending PAD bytes before an unmapped reserved virtual range (rt.py
# RT_GUARD; RT_GUARD_HEAD=1: starting PAD bytes after an unmapped range), full rotation, rt.py check (strict probe,
# determinism) without FlyDSL. Prints fault=0/1, the fault reason and address, and where the address lies relative to
# the guarded tensors (tail+D = D bytes past a tensor's end, head-D = D bytes before its start, other = unrelated).
C=rkayaith-aiter-custom-hipblaslt-image-proto-r7-m1792n128
sh=$1; roles=$2; pad=$3; tag=$4; shift 4
IFS=_ read T H1 H2 <<< "$sh"
out=$(docker exec -e RT_GUARD_HEAD=${RT_GUARD_HEAD:-} -e RT_XROT=1 -e RT_REPEAT=4 -e RT_GUARD=$roles:$pad -w /workspace $C bash -c "export ASMLAB_T=$T ASMLAB_H1=$H1 ASMLAB_H2=$H2 RT_BUS=e8; source asmlab/scripts/env.sh >/dev/null 2>&1; HIP_VISIBLE_DEVICES=${GUARD_HIP:-0} timeout 600 python3 patches/rt.py check results/cap/hipbmm-$sh --out results/guard/$tag.json --no-real $* 2>&1")
f=$(echo "$out" | grep -c "Memory access fault")
where=$(echo "$out" | python3 -c "
import sys, re
t = sys.stdin.read(); m = re.search(r'on address (0x[0-9a-f]+)\. Reason: ([^\n]*)', t)
if not m: sys.exit()
a = int(m.group(1), 16); best = None
for g in re.finditer(r'GUARD (\d+) bytes at (0x[0-9a-f]+), mapped end (0x[0-9a-f]+)', t):
    n, s = int(g.group(1)), int(g.group(2), 16); e = s + n
    if e <= a < e + (64 << 21): d = ('tail+%d' % (a - e))
    elif s - (64 << 21) <= a < s: d = ('head-%d' % (s - a))
    else: continue
    best = d if best is None else best
print(f'addr={m.group(1)} reason=\"{m.group(2).strip()}\" where={best or \"other\"}')")
echo "GUARDRUN $tag shape=$sh roles=$roles pad=$pad head=${RT_GUARD_HEAD:-0} fault=$f $where $(echo "$out" | grep -a -E "^[A-Za-z0-9_-]+ \{'ok'" | sed -E "s/'max_err.*'deterministic'/ det/; s/, 'repeat.*'out_sha256'/ sha/" | tr '\n' ' ' | cut -c1-300)"
