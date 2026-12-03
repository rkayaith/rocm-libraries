#!/usr/bin/env python3
"""n2048b builder: build8.py B-SP-X4.s OUTDIR

B-SP-X4.s: round6/n2048 chain B final kernel (rebuilt byte for byte by round6/n2048 build.py from the develop
e20e1a01 TensileLite MT128x96x256 kernel). Emits every timed n2048b kernel (chain rows, diagnostics, sweeps).
"""
from pathlib import Path
import subprocess, sys

src, root = Path(sys.argv[1]).resolve(), Path(sys.argv[2]).resolve()
root.mkdir(parents=True, exist_ok=True)
P = Path(__file__).resolve().parent


def run(script, a, b, *args):
    subprocess.run([sys.executable, str(P / script), str(a), str(root / b), *args], check=True, stdout=subprocess.DEVNULL)
    return root / b


d = run('patch_direct.py', src, 'n8-d.s')                       # lean-epilogue completed (direct, no post-loop code)
run('patch_direct.py', src, 'n8-da.s', 'keepalpha')            # same, alpha multiply and +0.0 kept
ds = run('patch_direct.py', src, 'n8-ds2.s', 'stage')           # wide-output-store, LDS-staged whole lines
E = {  # emitted K loops (all on n8-ds2.s, epilogue staging moved past the loop's LDS)
    'e1': 'S=2 D=1', 'e1p': 'S=2 D=1 SC=pre', 'e31t': 'S=3 D=1', 'e31p': 'S=3 D=1 SC=pre',
    'e2t': 'S=2 D=2', 'e2d': 'S=2 D=2 SC=pre', 'e3t': 'S=3 D=2', 'e3': 'S=3 D=2 SC=pre',
    'e3v': 'S=3 D=2 SC=pre ACC=vgpr', 'e3w': 'S=3 D=2 SC=pre EARLYW', 'e3vw': 'S=3 D=2 SC=pre ACC=vgpr EARLYW',
    'f3-l': 'S=3 D=2 SC=pre ACC=vgpr EARLYW', 'f2-l': 'S=2 D=2 SC=pre ACC=vgpr EARLYW',
    'f3l0-l': 'S=3 D=2 SC=pre ACC=vgpr EARLYW LSTART=0', 'f3l4-l': 'S=3 D=2 SC=pre ACC=vgpr EARLYW LSTART=4',
    'f3ev-l': 'S=3 D=2 SC=pre ACC=vgpr EARLYW EVEN', 'f3ev0-l': 'S=3 D=2 SC=pre ACC=vgpr EARLYW EVEN LSTART=0',
    'f3r3-l': 'S=3 D=2 SC=pre ACC=vgpr EARLYW RPM=3', 'f2ev-l': 'S=2 D=2 SC=pre ACC=vgpr EARLYW EVEN',
    'f3e-l': 'S=3 D=2 SC=pre ACC=vgpr EARLYW FASTEPI',
    'd-nt16-l': 'S=3 D=2 SC=pre ACC=vgpr EARLYW NT=16', 'd-nt12-l': 'S=3 D=2 SC=pre ACC=vgpr EARLYW NT=12',
}
for n, a in E.items():
    run('emit_loop.py', ds, f'n8-{n}.s' if not n.startswith('d-') else f'{n}.s', 'STAGE', *a.split())
S = {  # specialized prologue
    'n8-e3s.s': ('n8-e3.s',), 'n8-e3ws.s': ('n8-e3w.s',), 'n8-e3vs.s': ('n8-e3v.s',), 'n8-e3vws.s': ('n8-e3vw.s',),
    'n8-f3.s': ('n8-f3-l.s',), 'n8-f2.s': ('n8-f2-l.s',), 'n8-f3l0.s': ('n8-f3l0-l.s',), 'n8-f3l4.s': ('n8-f3l4-l.s',),
    'n8-f3ev.s': ('n8-f3ev-l.s',), 'n8-f3ev0.s': ('n8-f3ev0-l.s',), 'n8-f3r3.s': ('n8-f3r3-l.s',), 'n8-f2ev.s': ('n8-f2ev-l.s',),
    'n8-f3e.s': ('n8-f3e-l.s',), 'd-nt16.s': ('d-nt16-l.s',), 'd-nt12.s': ('d-nt12-l.s',),
    'n8-f3g2.s': ('n8-f3-l.s', 'WGM=2'), 'n8-f3g4.s': ('n8-f3-l.s', 'WGM=4'), 'n8-f3g6.s': ('n8-f3-l.s', 'WGM=6'),
    'n8-f3g11.s': ('n8-f3-l.s', 'WGM=11'), 'n8-f3g22.s': ('n8-f3-l.s', 'WGM=22'), 'n8-f3x1.s': ('n8-f3-l.s', 'XCC=1'),
    'n8-f3x1g4.s': ('n8-f3-l.s', 'XCC=1', 'WGM=4'),
}
for dst, (s, *a) in S.items():
    run('spec_prologue.py', root / s, dst, *a)
run('emit_sk.py', ds, 'sk1.s')                                 # Stream-K, 256 workgroups, last-arrival fixup
run('emit_sk.py', ds, 'sk-nofix.s', 'NOFIX')                    # diagnostic: no partial exchange
print('built', len(list(root.glob('*.s'))))
