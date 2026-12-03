# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Build a private hipBLASLt install exposing exact-size TensileLite client kernels.

Adapted from round5/tile48/import_lib.py (base: develop-install, e20e1a01). Usage (inside the container, cwd /workspace):
  python3 import_lib.py OUT_PREFIX T:INDEX:DAT:KERNEL_SUBSTRING[:OBJ] ...
Copies /rebase/develop-install to OUT_PREFIX, replaces the MX-F8 Bias_SAB shard with only
the listed solutions (EqualityMatching on (ASMLAB_H2, T, 1, ASMLAB_H1); s4096: 4096, 32, 1, 1280), links the given objects.
"""
import copy, hashlib, json, os, shutil, subprocess, sys, zlib
from pathlib import Path
import msgpack

H1, H2 = int(os.environ.get('ASMLAB_H1', '1280')), int(os.environ.get('ASMLAB_H2', '4096'))
out_prefix = Path(sys.argv[1])
base = Path(os.environ.get('IMPORT_BASE', '/rebase/develop-install'))  # s4096: /rebase/prototype-install = develop + USO host override
lib = base / 'lib/hipblaslt/library/gfx950'
dats = sorted(lib.glob('TensileLibrary_F8F8_BF8_HA_MXAE8B32_MXBE8B32_Bias_SAB_SAV_UA_Type_F8B_HPA_Contraction_l_Alik_Bljk_Cijk_Dijk_*.dat.zlib'))
assert len(dats) == 1, dats  # round7: full CI library has many F8F8 shards; pick the hipb_mm MX TN one
dat = dats[0]
old = msgpack.unpackb(zlib.decompress(dat.read_bytes()), raw=False)
out = copy.deepcopy(old)
rec, objs, prov, table = [], [], [], []
for spec in sys.argv[2:]:
    t, index, dpath, sub, *obj = spec.split(':')
    t, index = int(t), int(index)
    z = msgpack.unpackb(zlib.decompress(Path(dpath).read_bytes()), raw=False)
    sols = [s for s in z['solutions'] if all(p in s['kernelName'] for p in sub.split('&'))]  # s4096: '&'-joined substrings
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
    table.append({'key': [H2, t, 1, H1], 'index': index, 'speed': 1.0})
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
target.unlink()  # round7: base may be a symlink farm to /opt/rocm; never write through the link
target.write_bytes(zlib.compress(msgpack.packb(out, use_bin_type=True)))
co = target.with_name(target.name.replace('.dat.zlib', '.co'))
co.unlink()
subprocess.run(['/opt/rocm/llvm/bin/ld.lld', '-shared', *map(str, objs), '-o', str(co)], check=True)
(out_prefix / 'import.json').write_text(json.dumps(prov, indent=1))
print('import done', co, hashlib.sha256(co.read_bytes()).hexdigest())
