#!/bin/bash
# crosscheck.sh: llc (ROCm 7.2.3) inserted wait states per MIR pair vs hazscan.py's computed need on the same pair without nops.
set -e; cd "$(dirname "$0")"; L=/opt/rocm/llvm/bin
python3 mk_mir.py | sed '$ d' > tests.mir
$L/llc -mtriple=amdgcn-amd-amdhsa -mcpu=gfx950 -run-pass=post-RA-hazard-rec tests.mir -o tests.out.mir
$L/llc -mtriple=amdgcn-amd-amdhsa -mcpu=gfx950 -start-after=post-RA-hazard-rec tests.out.mir -o with_nops.s
$L/llc -mtriple=amdgcn-amd-amdhsa -mcpu=gfx950 -start-after=post-RA-hazard-rec tests.mir -o no_nops.s
python3 - <<'PY'
import re, sys, json
sys.path.insert(0, '../patches'); import hazscan
def per_fn(path):
    txt = open(path).read(); out = {}
    for m in re.finditer(r'^(\w+):\s*;\s*@\1\n(.*?)s_endpgm', txt, re.M | re.S):
        out[m.group(1)] = m.group(2)
    return out
llc = {k: sum(int(n) + 1 for n in re.findall(r's_nop (\d+)', v)) for k, v in per_fn('with_nops.s').items()}
r = hazscan.scan('no_nops.s')
import bisect
fns = sorted((int(m.group(1), 16), m.group(2)) for m in re.finditer(r'^([0-9a-f]{16}) <(\w+)>:', hazscan.disassemble('no_nops.s'), re.M))
ours = {}
for h in r['hits']:
    k = bisect.bisect_right([a for a, n in fns], h['addr']) - 1
    ours[fns[k][1]] = max(ours.get(fns[k][1], 0), max(h['need'].values()))
bad = 0
for k in llc:
    o = ours.get(k, 0); ok = o == llc[k]; bad += not ok
    print(f'{k:42s} llc={llc[k]:2d} hazscan={o:2d} {"" if ok else "DIFF " + str([h["need"] for h in r["hits"] if 0])}')
print('pairs', len(llc), 'mismatches', bad)
PY
