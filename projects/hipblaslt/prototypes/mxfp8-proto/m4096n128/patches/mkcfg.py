"""mkcfg.py NAME WT0 WT1 WG0 WG1 DU PGR NTA [NTD]: cfg/NAME.yaml for hipBLASLt M=4096 N=128 K=1280 (one TensileLite kernel),
from the s5120 sweep template (MatrixInstruction 16x16x128 with MIWaveTile [WT0,WT1], MIWaveGroup [WG0,WG1])."""
import re, sys
name, wt0, wt1, wg0, wg1, du, pgr, nta = sys.argv[1:9]
ntd = sys.argv[9] if len(sys.argv) > 9 else '4'
s = open('cfg/sweep.yaml').read()
head, rest = s.split('    ForkParameters:\n', 1)
fork = ("    ForkParameters:\n    - MatrixInstruction:\n      - - 16\n        - 16\n        - 128\n        - 1\n        - 1\n"
        + ''.join(f'        - {x}\n' for x in (wt0, wt1, wg0, wg1)))
rest = rest.split('    - PrefetchLocalRead:', 1)[1]
rest = '    - PrefetchLocalRead:' + rest
rest = re.sub(r'(    - DepthU:\n)(      - \d+\n)+', rf'\g<1>      - {du}\n', rest)
rest = re.sub(r'(    - PrefetchGlobalRead:\n)(      - \d+\n)+', rf'\g<1>      - {pgr}\n', rest)
rest = re.sub(r'(    - NonTemporalA:\n)(      - \d+\n)+', rf'\g<1>      - {nta}\n', rest)
rest = re.sub(r'(    - NonTemporalD:\n)(      - \d+\n)+', rf'\g<1>      - {ntd}\n', rest)
open(f'cfg/{name}.yaml', 'w').write(head + fork + rest)
