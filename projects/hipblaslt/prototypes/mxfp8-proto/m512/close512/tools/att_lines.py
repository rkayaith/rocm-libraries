# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""att_lines.py UI_DIR KERNEL.s [MIN_CYC]: prologue cycles of the median wave attributed to .s
source regions. Assembles KERNEL.s with -g, maps ATT PCs (relative to the first traced PC = kernel
entry) to .s lines, and sums issue-to-next cycles per enclosing label / comment section."""
import glob, json, subprocess, sys, tempfile, os, re
d, src = sys.argv[1], sys.argv[2]; mc = int(sys.argv[3]) if len(sys.argv) > 3 else 40
code = json.load(open(f"{d}/code.json"))["code"]
addr = {r[2]: r[5] for r in code}; text = {r[2]: r[0] for r in code}
tmp = tempfile.mkdtemp()
o = os.path.join(tmp, 'k.o')
subprocess.run(['/opt/rocm/llvm/bin/clang', '-x', 'assembler', '-target', 'amdgcn-amd-amdhsa', '-mcpu=gfx950', '-g', '-c', src, '-o', o], check=True)
dump = subprocess.run(['/opt/rocm/llvm/bin/llvm-dwarfdump', '--debug-line', o], capture_output=True, text=True).stdout
rows = []
for l in dump.splitlines():
    m = re.match(r'0x([0-9a-f]{16})\s+(\d+)\s', l)
    if m: rows.append((int(m.group(1), 16), int(m.group(2))))
a2l = dict(rows)
lines = open(src).read().split('\n')
sect = []; cur = 'start'
for l in lines:
    s = l.strip()
    if re.match(r'^[A-Za-z_][\w]*:', s): cur = s.split(':')[0]
    elif s.startswith('/*') and len(s) > 6 and not s.startswith('/* ='): cur = s[:60]
    sect.append(cur)
ws = []
for f in sorted(glob.glob(f"{d}/se*_sm*_sl*_wv*.json")):
    w = json.load(open(f))["wave"]; ins = w["instructions"]
    if not ins: continue
    k1 = next((k for k, i in enumerate(ins) if text.get(i[4], '').startswith('buffer_load') and text[i[4]].rstrip().endswith('lds')), None)
    if k1: ws.append((ins[k1][0] - w["begin"], ins, k1, w["begin"]))
ws.sort(key=lambda x: x[0]); tot, ins, k1, b = ws[len(ws) // 2]
base = addr[ins[0][4]]
agg = {}; order = []
for k in range(k1):
    ln = a2l.get(addr[ins[k][4]] - base)
    key = sect[ln - 1] if ln else '?'
    if not ln and os.environ.get('SHOWQ'): print('?', k, hex(addr[ins[k][4]] - base), ins[k + 1][0] - ins[k][0], text[ins[k][4]][:60])
    if key not in agg: agg[key] = [0, 0, ln]; order.append(key)
    agg[key][0] += ins[k + 1][0] - ins[k][0]; agg[key][1] += 1
print('prologue cycles', tot, 'instrs', k1, 'entry line', a2l.get(0))
for key in order:
    c, n, ln = agg[key]
    if c >= mc: print(f'{c:6d} cyc {n:4d} ins  L{ln}  {key}')
