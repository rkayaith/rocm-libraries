#!/usr/bin/env python3
"""alignpad.py IN.s OUT.s LABEL TARGET_MOD64: insert `s_nop 0` lines (4 bytes each, executed once) directly before LABEL so
that LABEL's address modulo 64 becomes TARGET_MOD64 (diagnostic: separates the cost of the fix's wait states inside the
loop from the shift of the loop's code alignment)."""
import re, subprocess, sys, tempfile
src, dst, lab, tgt = sys.argv[1], sys.argv[2], sys.argv[3], int(sys.argv[4], 0)
L = open(src).read().split('\n')
def addr(lines):
    t = tempfile.mkdtemp(); open(f'{t}/k.s', 'w').write('\n'.join(lines))
    subprocess.run(['/opt/rocm/llvm/bin/clang', '-x', 'assembler', '-target', 'amdgcn-amd-amdhsa', '-mcpu=gfx950', '-mcode-object-version=5', '-c', f'{t}/k.s', '-o', f'{t}/k.o'], check=True)
    o = subprocess.run(['/opt/rocm/llvm/bin/llvm-objdump', '-t', f'{t}/k.o'], capture_output=True, text=True).stdout
    return int(re.search(r'^([0-9a-f]{16}).*\s' + re.escape(lab) + r'$', o, re.M).group(1), 16)
a = addr(L); n = ((tgt - a) % 64) // 4
i = next(k for k, l in enumerate(L) if l.startswith(lab + ':'))
L[i:i] = ['s_nop 0 // alignpad'] * n
open(dst, 'w').write('\n'.join(L))
print('ALIGNPAD', dst, f'{lab} {a:#x} -> {addr(L):#x} (+{n} s_nop)')
