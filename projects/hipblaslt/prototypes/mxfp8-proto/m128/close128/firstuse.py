# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Rough first-use scan: for each register, is its first textual occurrence after START a read or a write?
Usage: firstuse.py file.s START_PATTERN reg..."""
import re, sys
L = open(sys.argv[1]).read().split("\n")
st = next(i for i, l in enumerate(L) if l.startswith(sys.argv[2]))
NODST = ("s_cmp", "s_bitcmp", "buffer_store", "global_store", "ds_write", "s_cbranch", "s_branch", "v_cmp_", "buffer_atomic",
         "global_atomic", "s_waitcnt", "s_barrier", "s_store", "v_cmpx", "s_setprio", "s_nop", "s_endpgm", "s_trap")
def regs(op):
    out = set()
    for m in re.finditer(r"\b([sv])(\d+)\b|\b([sv])\[(\d+):(\d+)\]", op):
        if m.group(1): out.add(m.group(1) + m.group(2))
        else: out.update(f"{m.group(3)}{k}" for k in range(int(m.group(4)), int(m.group(5)) + 1))
    return out
syms = {}
for l in L:
    m = re.match(r"\.set (\w+), (\d+)$", l.strip())
    if m: syms[m.group(1)] = int(m.group(2))
def norm(l):
    l = l.split("//")[0]
    l = re.sub(r"s\[(sgpr\w+)(?:\+(\d+))?(?::(sgpr\w+)(?:\+(\d+))?)?\]",
               lambda m: (f"s[{syms.get(m.group(1),999)+int(m.group(2) or 0)}:{syms.get(m.group(3),0)+int(m.group(4) or 0)}]" if m.group(3)
                          else f"s{syms.get(m.group(1),999)+int(m.group(2) or 0)}"), l)
    l = re.sub(r"v\[(vgpr\w+)\]", lambda m: f"v{syms.get(m.group(1),999)}", l)
    return l
for r in sys.argv[3:]:
    res = "never"
    for i in range(st + 1, len(L)):
        l = norm(L[i]).strip()
        if not l or l.startswith(("/*", ".", "label_")): continue
        parts = l.split(None, 1)
        if len(parts) < 2: continue
        ops = [o.strip() for o in parts[1].split(",")]
        dst = set() if parts[0].startswith(NODST) else regs(ops[0])
        src = regs(",".join(ops[1:])) if dst else regs(parts[1])
        if r in src: res = f"READ  line {i+1}: {L[i].strip()[:90]}"; break
        if r in dst: res = f"write line {i+1}: {L[i].strip()[:90]}"; break
    print(r, res)
