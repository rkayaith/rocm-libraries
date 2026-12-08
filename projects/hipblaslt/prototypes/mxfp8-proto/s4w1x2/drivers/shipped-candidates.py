# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Find and scan additional shipped symbols for exact baseline opcode pairs."""
from pathlib import Path
from collections import deque
import bisect, hashlib, json, os, re, subprocess, sys
W = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(W / 'patches'))
sys.path.insert(0, str(W / 'asmlab/scripts'))
import hazscan
from lab import unbundle
identity = json.loads((W / 'specs/default-kernel-identity.json').read_text())[0]
cap = W / f"results/cap/hipbmm-{identity['N']}_{identity['K']}_{identity['M']}"
elf = unbundle(cap / 'co' / Path(identity['metadata']['code_object']).name)
assert hashlib.sha256(elf.read_bytes()).hexdigest() == identity['elf_sha256']
desired = {('v_perm_b32', 'v_mfma_scale_f32_16x16x128_f8f6f4', 0),
           ('v_readfirstlane_b32', 'v_cvt_f32_u32_e32', 1)}
candidates = {q: set() for q in desired}
symbol = None
recent = deque(maxlen=3)
table = subprocess.check_output(['/opt/rocm/llvm/bin/llvm-objdump', '-t', str(elf)], text=True)
functions = sorted({int(m[1],16):m[2] for m in re.finditer(r'^([0-9a-f]{16})\s.*\sF\s+\.text\s+[0-9a-f]+\s+(?:\.\w+\s+)?(\S+)$', table, re.M)}.items())
starts = [q[0] for q in functions]
proc = subprocess.Popen(['/opt/rocm/llvm/bin/llvm-objdump', '-d', '--mcpu=gfx950', str(elf)],
                        stdout=subprocess.PIPE, text=True)
try:
    for line in proc.stdout:
        instruction = hazscan.INS.match(line)
        if not instruction:
            continue
        index = bisect.bisect_right(starts, int(instruction[3],16))-1
        current = functions[index][1] if index>=0 else None
        if current != symbol:
            symbol = current
            recent.clear()
        opcode = instruction[1]
        for previous, distance in zip(reversed(recent), range(len(recent))):
            pair = (previous, opcode, distance)
            if pair in desired and symbol and len(candidates[pair])<12:
                candidates[pair].add(symbol)
        recent.append(opcode)
        if all(len(q) >= 12 for q in candidates.values()):
            break
finally:
    proc.terminate()
    proc.wait()
scans = []
for symbol in sorted(set().union(*candidates.values())):
    os.environ['HZ_SYM'] = symbol
    report = hazscan.scan(elf)
    scans.append(dict(symbol=symbol, elf_sha256=identity['elf_sha256'], scan=report))
os.environ.pop('HZ_SYM', None)
(W / 'results/additional-shipped-hazard-scans.json').write_text(json.dumps(dict(
    candidates=[dict(signature=q, symbols=sorted(v)) for q, v in candidates.items()],
    elf_sha256=identity['elf_sha256'], scans=scans), indent=2) + '\n')
print('ADDITIONAL_SHIPPED_SCANS', len(scans), flush=True)
