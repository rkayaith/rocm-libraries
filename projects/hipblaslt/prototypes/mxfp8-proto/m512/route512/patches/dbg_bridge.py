"""Dump prod capture kernarg vs bridged t48 kernarg, by argument name. usage: dbg_bridge.py CAPDIR CODE.s GRID WORD"""
import sys, struct, yaml
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import lab
from launch_bridge import adapt, elf_metadata
cap = lab.Capture(sys.argv[1]); code = sys.argv[2]
c = adapt(cap, code, {'block': [256, 1, 1], 'grid': [int(sys.argv[3]), 1, 1], 'args': {'numWG': int(sys.argv[3]), 'kernel info1': int(sys.argv[4], 0)}})
old = next(k for k in elf_metadata(cap.elf)['amdhsa.kernels'] if k['.name'] == cap.meta['name'])
src = Path(code).read_text().split('.amdgpu_metadata', 1)[1].split('.end_amdgpu_metadata', 1)[0]
new = yaml.safe_load(src)['amdhsa.kernels'][0]
def val(ka, a):
    b = ka[a['.offset']:a['.offset'] + a['.size']]
    return b.hex() if a['.size'] not in (4, 8) else hex(int.from_bytes(b, 'little'))
print('old size', len(cap.kernarg), 'new size', len(c.kernarg), 'old args', len(old['.args']), 'new args', len(new['.args']))
on = {a['.name']: a for a in old['.args']}
for a in new['.args']:
    o = on.get(a['.name'])
    print(f"{a['.offset']:4d} {a['.size']} {a['.name']:28s} new={val(c.kernarg, a):>20s} old@{o['.offset'] if o else '-'}={val(cap.kernarg, o) if o else '-'}")
print('old-only', [a['.name'] for a in old['.args'] if a['.name'] not in {x['.name'] for x in new['.args']}])
print('words', c.words[:40])
