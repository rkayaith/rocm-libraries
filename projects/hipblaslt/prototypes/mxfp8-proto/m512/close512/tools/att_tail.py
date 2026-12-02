# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""att_tail.py UI_DIR [N] [MINGAP]: for the N latest-ending waves, every instruction after the last
MFMA with issue-to-next gap >= MINGAP cycles (default 40), time relative to the last MFMA."""
import glob, json, sys
d = sys.argv[1]; N = int(sys.argv[2]) if len(sys.argv) > 2 else 1
mg = int(sys.argv[3]) if len(sys.argv) > 3 else 40
rng = [int(x) for x in sys.argv[4].split(':')] if len(sys.argv) > 4 else None
code = {r[2]: r for r in json.load(open(f"{d}/code.json"))["code"]}
ws = []
for f in glob.glob(f"{d}/se*_sm*_sl*_wv*.json"):
    w = json.load(open(f))["wave"]
    if w["instructions"]: ws.append((w["end"], f, w))
t0 = min(w["begin"] for _, _, w in ws)
for end, f, w in sorted(ws)[-N:]:
    ins = w["instructions"]; asm = [code[i[4]][0] if i[4] in code else '?' for i in ins]
    mf = max(k for k, a in enumerate(asm) if a.startswith('v_mfma'))
    m0 = ins[mf][0]
    print(f'== {f.rsplit("/",1)[1]} begin {w["begin"]-t0} lastmfma {m0-t0} end {end-t0} (+{end-m0}) after-mfma {len(ins)-mf}')
    acc = 0
    for k in range(mf, len(ins) - 1):
        g = ins[k + 1][0] - ins[k][0]; acc += g
        if g >= mg or (rng and rng[0] <= k - mf < rng[1]): print(f'  +{ins[k][0]-m0:6d} [{k-mf:4d}] +{g:5d} {asm[k][:90]}')
    print(f'  end gap {end - ins[-1][0]}')
