# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Toggle only the live output or split-K partial store's nt modifier.

Run inside the task workspace after copying the five committed final kernels.
All other source bytes, including fallback code, flags and atomics, are retained.
"""
import hashlib
import json
import re
from pathlib import Path

ROOT = Path('/workspace')
CASES = {
    'm32-1152': ('16930c0490661d1c9dbe93d381dc69e3785fc09bf42f120e97c86077734e43eb', r'buffer_store_dwordx4 .*v92, s\[12:15\]', 2, r'buffer_store_dwordx4 .*v94, s\[56:59\]', 4),
    'm32-1792': ('d7ea6d5b096a5f1b40f5edd7f9b7460d24e1d195008789c20f742a48d50f9fa6', r'buffer_store_dwordx4 .*v92, s\[12:15\]', 2, r'buffer_store_dwordx4 .*v94, s\[56:59\]', 4),
    'm128': ('5e8b5df278ac0e6aa48f2e7366f366c4d6b53f31a81b7f856d3f4c03212821e7', r'buffer_store_dwordx4 .*v122, s\[64:67\]', 2, r'buffer_store_dwordx4 .*v132, s\[92:95\]', 4),
    's25600': ('c066b54e9b3afe6c932526b4ec7e13698dc5e2b801c92a230698539cb861a9a8', r'buffer_store_dwordx4 .*v21, s\[92:95\]', 2, None, 0),
    'n2048': ('a2d19960a6a0a3623e54c529217ae9764e03a4db4ae678b2203444d3d0e5eea6', r'buffer_store_dwordx4 .*v195, s\[12:15\]', 6, None, 0),
}


def sha(data):
    return hashlib.sha256(data).hexdigest()


def toggle(text, pattern, count):
    lines = text.splitlines(keepends=True)
    changed = []
    for i, line in enumerate(lines):
        if re.match(pattern, line):
            assert '//' not in line and 'sc0' not in line and 'sc1' not in line, line
            updated = re.sub(r' nt(?=\n?$)', '', line) if re.search(r' nt(?=\n?$)', line) else line.rstrip('\n') + ' nt\n'
            # Prove the only semantic edit is adding/removing nt.
            assert line.split() == [x for x in updated.split() if x != 'nt'] or updated.split() == [x for x in line.split() if x != 'nt']
            lines[i] = updated
            changed.append({'line': i + 1, 'before': line.rstrip(), 'after': updated.rstrip()})
    assert len(changed) == count, (pattern, len(changed), count)
    return ''.join(lines), changed


audit = {}
for name, (expected, dpat, nd, ppat, np) in CASES.items():
    src = ROOT / 'kernels' / f'{name}-final.s'
    data = src.read_bytes()
    assert sha(data) == expected, (name, sha(data), expected)
    text = data.decode()
    dout, dc = toggle(text, dpat, nd)
    variants = {'d-alt': (dout, dc)}
    if ppat:
        pout, pc = toggle(text, ppat, np)
        both, bc = toggle(pout, dpat, nd)
        variants.update({'p-alt': (pout, pc), 'both': (both, pc + bc)})
    audit[name] = {'final_sha256': expected, 'variants': {}}
    for variant, (updated, changes) in variants.items():
        dst = ROOT / 'kernels' / f'{name}-{variant}.s'
        dst.write_text(updated)
        audit[name]['variants'][variant] = {'sha256': sha(dst.read_bytes()), 'changes': changes}
(ROOT / 'results' / 'store-audit.json').write_text(json.dumps(audit, indent=2) + '\n')
print('Store audit PASS: source hashes match; only live D/partial nt bits toggled.')
