#!/usr/bin/env python3
"""prodsrc.py CAPDIR SRC.s: is SRC.s (TensileLite source) the captured production kernel? Assembles SRC.s and compares
the production kernel's instruction encodings (disassembled from the captured code object) with SRC.s's, then scans the
production kernel for hazard sites. Prints PROD lines."""
import json, glob, os, re, subprocess, sys, tempfile
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent)); import hazscan
cap, src = Path(sys.argv[1]), sys.argv[2]
meta = json.load(open(glob.glob(str(cap / 'caps/*/meta.json'))[0])); name = meta['name']
elf = glob.glob(str(cap / 'co/*.gfx950.elf'))[0]
L = hazscan.LLVM
def enc(obj):
    d = subprocess.run([f'{L}/llvm-objdump', '-d', '--mcpu=gfx950', *hazscan.sym_range(obj, name), obj], capture_output=True, text=True, check=True).stdout
    return [re.sub(r'\s+', ' ', m.group(1)).strip() for m in re.finditer(r'//\s*[0-9A-F]+:\s*([0-9A-F ]+)$', d, re.M)]
tmp = tempfile.mkdtemp(); o = f'{tmp}/k.o'
subprocess.run([f'{L}/clang', '-x', 'assembler', '-target', 'amdgcn-amd-amdhsa', '-mcpu=gfx950', '-mcode-object-version=5', '-c', src, '-o', o], check=True)
a, b = enc(elf), enc(o)
os.environ['HZ_SYM'] = name
r = hazscan.scan(elf)
print('PROD', cap.name, 'kernel_instructions', len(a), 'src_instructions', len(b), 'identical_encoding', a == b and len(a) > 0)
print('PROD', cap.name, 'sites', r['sites'], json.dumps(r['counts']))
