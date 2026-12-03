#!/usr/bin/env python3
"""tx.py TAG SHAPE ORDNO SAC V1 [V2 ...] [-- extra rt.py args]   (host side; wraps tm.py: gated paired timing on GPU 6)
SHAPE T_H1_H2. Variants by kernel-file stem: decode shapes (T=1/4) kernels/d/m{M}_n{T}_{V}.s (layout plain for V=0 or
V ending in 'p', else plc); N=32 K=1280: kernels/n32/m{M}_{V}.s (layout pc). A V containing '/' is a path stem under
kernels/ (e.g. dx/foo; layout by the same suffix rule, or 'pc' under n32). SAC: variant whose copies flank prod.
FlyDSL: tuned call + flysweep.py neighbourhood (MAX 8) in every run. ORDNO 1: prod ours fly; 2: reversed ours, fly
reversed... ; 3: fly reversed, prod, ours sorted reverse."""
import subprocess as sp, sys, os
W = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
C = 'rkayaith-aiter-custom-hipblaslt-image-proto-r7-shortk2'
a = sys.argv[1:]
extra = a[a.index('--') + 1:] if '--' in a else []
a = a[:a.index('--')] if '--' in a else a
tag, shape, ordno, sac = a[:4]; vs = a[4:]
T, H1, H2 = shape.split('_'); M = int(H2)
G = {1152: 256, 1792: 256, 4096: 512, 5120: 640, 8192: 1024}
def spec(v):
    if T in ('1', '4'):
        lay = 'plain' if (v == '0' or v.endswith('p')) else 'plc'
        path = f'kernels/{v}.s' if '/' in v else f'kernels/d/m{M}_n{T}_{v}.s'
        gf = os.path.join(W, path[:-2] + '.grid')   # per-kernel grid sidecar (geometry sweep)
        g = int(open(gf).read()) if os.path.exists(gf) else G[M]
        return f'{lay}:{path}:{g}:0:relayout=2,block=64,p32=40/{g}'
    L = '256:0x40010001:block=64,sk=4096/32/1280/16/32/256/0' if M == 4096 else '256:0x40010001:block=128,sk=8192/32/1280/32/32/256/0'
    path = f'kernels/{v}.s' if '/' in v else f'kernels/n32/m{M}_{v}.s'
    return f'pc:{path}:{L}'
lab = lambda v: (v.replace('/', '_') if v.startswith('dg') else 'v' + v.replace('/', '_'))
fly = sp.run(['docker', 'exec', C, 'python3', '/workspace/patches/flysweep.py', T, H1, H2, os.environ.get('TX_FLYMAX', '8')],
             capture_output=True, text=True).stdout.split()
for l in open(os.path.join(W, 'patches/flyx.txt')):   # per-shape extra FlyDSL configs (best named configs of earlier rounds / wide sweep)
    if l.split() and l.split()[0] == shape:
        fly += ['--flyk', l.split()[1]]
if os.environ.get('TX_FLYR'):   # refinement neighbourhood of the wide-sweep best (flyref.py output)
    for l in open(os.path.join(W, 'patches/flyref.txt')):
        if l.split() and l.split()[0] == shape:
            fly += ['--flyk', l.split()[1]]
if os.environ.get('TX_FLYW'):
    fly += sp.run(['python3', os.path.join(W, 'patches/flywide.py'), T, H1, H2], capture_output=True, text=True).stdout.split()
pairs, seen = [], set()
for x in fly:
    if x != '--flyk' and x.split('=', 1)[1] not in seen:
        seen.add(x.split('=', 1)[1]); pairs.append(x)
fly = [y for x in pairs for y in ('--flyk', x)]
fls = ['flydsl'] + [x.split('=')[0] for x in pairs]
ours = [lab(v) for v in vs]
if ordno == '1': o = ['prod'] + ours + fls
elif ordno == '2': o = ours[::-1] + fls + ['prod']
else: o = fls[::-1] + ['prod'] + sorted(ours, reverse=True)
args = [x for v in vs for x in ('--v', f'{lab(v)}={spec(v)}')]
cmd = ['python3', 'patches/tm.py', tag, shape, f'{lab(sac)}={spec(sac)}', ','.join(o)] + args + fly + extra
print(' '.join(cmd), flush=True)
r = sp.run(cmd, cwd=W)
sys.exit(r.returncode)
