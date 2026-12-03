"""dump_sol.py KERNEL_NAME OUT.json: find the solution record for a kernel in /opt/rocm's hipBLASLt library."""
import json, sys, zlib, glob
import msgpack
name, out = sys.argv[1], sys.argv[2]
for f in glob.glob('/opt/rocm/lib/hipblaslt/library/gfx950/*.dat.zlib'):
    z = msgpack.unpackb(zlib.decompress(open(f, 'rb').read()), raw=False, strict_map_key=False)
    for s in z.get('solutions', []):
        if s.get('kernelName') == name or s.get('name') == name:
            json.dump({'dat': f, 'solution': s}, open(out, 'w'), indent=1, default=str)
            sm = s.get('sizeMapping', {})
            print(f, s.get('index'))
            print({k: sm.get(k) for k in sorted(sm)})
            sys.exit(0)
print('not found')
