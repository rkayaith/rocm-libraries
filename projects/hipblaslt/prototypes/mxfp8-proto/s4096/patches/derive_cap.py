# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Derive an asmlab capture for a TensileLite kernel that is not in the installed library.

Usage: derive_cap.py NEW_PROD_CAP OUT_CAP OLD_PROD_CAP OLD_KERNEL_CAP [--uso0]

Copies NEW_PROD_CAP (a fresh hipb_mm capture of the default kernel on this machine: buffers, roles,
reference, golden output, pointer words) and replaces the launch geometry and the non-pointer kernarg
words with those of OLD_KERNEL_CAP (an earlier real hipb_mm capture of the same problem through a
private library that contained the kernel; round6/s4096 MI355X captures). Sanity checks: the old and new
production kernargs agree on every non-pointer word, so the kernarg layout/values did not change.
--uso0 clears bit 29 of word 112 (uniform summation order flag): byte-identical to the USO-off host
override capture on MI355X (u0g128 vs d256p2n4 differ only there).
"""
import json, shutil, struct, sys
from pathlib import Path

new, out, oldp, oldk = map(Path, sys.argv[1:5])
uso0 = '--uso0' in sys.argv


def launch(c):
    roles = json.loads((c / 'roles.json').read_text())
    y = roles['Y']
    for d in sorted((c / 'caps').iterdir(), key=lambda p: int(p.name)):
        ka = (d / 'kernarg.bin').read_bytes()
        if any(y['ptr'] <= w < y['ptr'] + y['nbytes'] for w in struct.unpack_from(f'<{len(ka)//8}Q', ka)):
            chosen = d
    m = json.loads((chosen / 'meta.json').read_text())
    kab = (chosen / 'kernarg.bin').read_bytes()
    ptrs = set()
    for o in range(0, len(kab) - 7, 8):
        (w,) = struct.unpack_from('<Q', kab, o)
        if any(b['base'] <= w < b['base'] + b['size'] for b in m['buffers']) or \
           any(r['ptr'] <= w < r['ptr'] + r['nbytes'] for k, r in roles.items() if isinstance(r, dict) and 'ptr' in r):
            ptrs |= {o, o + 4}
    return chosen, m, kab, ptrs


nd, nm, nka, nptr = launch(new)
_, _, opka, optr = launch(oldp)
kd, km, kka, kptr = launch(oldk)
assert len(nka) == len(opka) == len(kka) and nptr == optr == kptr, (len(nka), len(opka), len(kka))
diff = [o for o in range(0, len(nka), 4) if o not in nptr and nka[o:o + 4] != opka[o:o + 4]]
assert not diff, f'production non-pointer kernarg words changed: {diff}'
ka = bytearray(nka)
changed = []
for o in range(0, len(ka), 4):
    if o not in nptr and ka[o:o + 4] != kka[o:o + 4]:
        ka[o:o + 4] = kka[o:o + 4]
        changed.append(o)
if uso0:
    (w,) = struct.unpack_from('<I', ka, 112)
    assert w & (1 << 29), hex(w)
    struct.pack_into('<I', ka, 112, w & ~(1 << 29))
    changed.append('112:uso0')
shutil.rmtree(out, ignore_errors=True)
shutil.copytree(new, out, symlinks=True)
od = out / 'caps' / nd.name
(od / 'kernarg.bin').write_bytes(bytes(ka))
m = dict(nm, grid=km['grid'], block=km['block'], shmem=km['shmem'], name=km['name'])
(od / 'meta.json').write_text(json.dumps(m, indent=1) + '\n')
info = json.loads((out / 'info.json').read_text())
info['derived'] = {'from_new_prod': str(new), 'old_prod': str(oldp), 'old_kernel_cap': str(oldk),
                   'changed_words': changed, 'grid': km['grid'], 'block': km['block'], 'kernel': km['name']}
(out / 'info.json').write_text(json.dumps(info, indent=1) + '\n')
print('derived', out, 'changed', changed, 'grid', km['grid'], 'block', km['block'])
