# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build a private hipBLASLt install exposing exact-size TensileLite client kernels.

Adapted from round5/t512/import_lib.py (base: develop-install, e20e1a01). Usage (inside the container, cwd /workspace):
  python3 import_lib.py OUT_PREFIX T:INDEX:DAT:KERNEL_SUBSTRING[:OBJ] ...
Copies /rebase/develop-install to OUT_PREFIX, replaces the MX-F8 Bias_SAB shard with only
the listed solutions (EqualityMatching on (1152, T, 1, 5120)), links the given objects.
"""
import copy, hashlib, json, shutil, subprocess, sys, zlib
from pathlib import Path
import msgpack

out_prefix = Path(sys.argv[1])
base = Path('/rebase/develop-install')
lib = base / 'lib/hipblaslt/library/gfx950'
dat = next(lib.glob('*F8F8*Bias_SAB*.dat.zlib'))
old = msgpack.unpackb(zlib.decompress(dat.read_bytes()), raw=False)
out = copy.deepcopy(old)
rec, objs, prov, table = [], [], [], []
for spec in sys.argv[2:]:
    t, index, dpath, sub, *obj = spec.split(':')
    t, index = int(t), int(index)
    z = msgpack.unpackb(zlib.decompress(Path(dpath).read_bytes()), raw=False)
    sols = [s for s in z['solutions'] if sub in s['kernelName']]
    assert len(sols) == 1, (sub, [s['kernelName'][:200] for s in z['solutions']])
    q = copy.deepcopy(sols[0]); q['index'] = index; rec.append(q)
    if obj:
        o = Path(obj[0])
    else:  # find the .o whose sibling .s defines this kernel
        asm = Path(dpath).parents[2] / 'build_tmp/SOURCE/assembly'
        cands = [s for s in asm.glob('*.s') if ('.amdhsa_kernel ' + q['kernelName']) in s.read_text()]
        assert len(cands) == 1, cands
        o = cands[0].with_suffix('.o')
    if o not in objs:
        objs.append(o)
    table.append({'key': [1152, t, 1, 5120], 'index': index, 'speed': 1.0})
    prov.append({'T': t, 'index': index, 'dat': dpath, 'dat_sha256': hashlib.sha256(Path(dpath).read_bytes()).hexdigest(),
                 'kernel': q['kernelName'], 'object': str(o), 'object_sha256': hashlib.sha256(o.read_bytes()).hexdigest()})
    print(t, index, q['kernelName'][:140])
out['solutions'] = rec
out['library'] = {'type': 'Problem', 'rows': [{'predicate': {'type': 'EqualityMatching'}, 'library': {
    'type': 'Matching', 'properties': [{'type': 'FreeSizeA', 'index': 0}, {'type': 'FreeSizeB', 'index': 0},
                                       {'type': 'BatchSize', 'index': 0}, {'type': 'BoundSize', 'index': 0}],
    'table': table, 'distance': 'Equality'}}]}
shutil.copytree(base.resolve(), out_prefix, dirs_exist_ok=True, symlinks=True)
target = out_prefix / dat.relative_to(base)
target.write_bytes(zlib.compress(msgpack.packb(out, use_bin_type=True)))
co = target.with_name(target.name.replace('.dat.zlib', '.co'))
subprocess.run(['/opt/rocm/llvm/bin/ld.lld', '-shared', *map(str, objs), '-o', str(co)], check=True)
(out_prefix / 'import.json').write_text(json.dumps(prov, indent=1))
print('import done', co, hashlib.sha256(co.read_bytes()).hexdigest())
