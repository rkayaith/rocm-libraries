"""Build a private hipBLASLt prefix exposing exact-size TensileLite kernels (MI350X round7 version).

Adapted from round5/tile48/import_lib.py. Usage (inside the container):
  python3 import_lib.py OUT_PREFIX T:INDEX:DAT:KERNEL_SUBSTRING[:OBJ] ...
OUT_PREFIX/lib gets a copy of /opt/rocm's libhipblaslt (TheRock develop e20e1a01, 5a87cb01) and symlinks to every
device-library file except the F8 Alik_Bljk Bias_SAB shard, whose .dat is replaced by only the listed solutions
(EqualityMatching on (1152, T, 1, 5120)) and whose .co is linked from the given objects.
"""
import copy, hashlib, json, os, shutil, subprocess, sys, zlib
from pathlib import Path
import msgpack

out_prefix = Path(sys.argv[1])
base = Path('/opt/rocm/lib')
libdir = base / 'hipblaslt/library/gfx950'
shard = 'TensileLibrary_F8F8_BF8_HA_MXAE8B32_MXBE8B32_Bias_SAB_SAV_UA_Type_F8B_HPA_Contraction_l_Alik_Bljk_Cijk_Dijk_ID75a0_gfx950'
dat = libdir / (shard + '.dat.zlib')
old = msgpack.unpackb(zlib.decompress(dat.read_bytes()), raw=False, strict_map_key=False)
out = copy.deepcopy(old)
rec, objs, prov, table = [], [], [], []
for spec in sys.argv[2:]:
    t, index, dpath, sub, *obj = spec.split(':')
    t, index = int(t), int(index)
    z = msgpack.unpackb(zlib.decompress(Path(dpath).read_bytes()), raw=False, strict_map_key=False)
    sols = [s for s in z['solutions'] if sub in s['kernelName']]
    assert len(sols) == 1, (sub, [s['kernelName'][:200] for s in z['solutions']])
    q = copy.deepcopy(sols[0]); q['index'] = index; rec.append(q)
    if obj:
        o = Path(obj[0])
    else:  # the .o whose sibling .s defines this kernel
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
if out_prefix.exists():
    shutil.rmtree(out_prefix)
olib = out_prefix / 'lib'; odev = olib / 'hipblaslt/library/gfx950'; odev.mkdir(parents=True)
for f in base.glob('libhipblaslt.so*'):
    shutil.copy2(f.resolve(), olib / f.name)
for f in libdir.iterdir():
    if not f.name.startswith(shard):
        os.symlink(f.resolve(), odev / f.name)
(odev / dat.name).write_bytes(zlib.compress(msgpack.packb(out, use_bin_type=True)))
co = odev / (shard + '.co')
subprocess.run(['/opt/rocm/llvm/bin/ld.lld', '-shared', *map(str, objs), '-o', str(co)], check=True)
(out_prefix / 'import.json').write_text(json.dumps(prov, indent=1))
print('import done', co, hashlib.sha256(co.read_bytes()).hexdigest())
