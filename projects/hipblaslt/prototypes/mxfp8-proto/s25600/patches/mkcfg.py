# mkcfg.py: write cfg/NAME.yaml for the M=25600 N=32 K=6144 (hipBLASLt m=25600 n=32 k=6144) TensileLite runs.
import os, sys
# header (GlobalParameters + MXFP8 problem type) taken from the m512 develop config (round5/t512/cfg/dev128.yaml)
hdr = open(os.environ.get('DEV128_YAML', 'cfg/dev128.yaml')).read().split('  - InitialSolutionParameters')[0]
def mk(name, fork, sizes='[25600, 32, 1, 6144]'):
    s = hdr + "  - InitialSolutionParameters: null\n    BenchmarkCommonParameters:\n    - KernelLanguage: [Assembly]\n    ForkParameters:\n"
    for k, v in fork.items():
        s += f"    - {k}: {v}\n"
    s += f"    BenchmarkJoinParameters: null\n    BenchmarkFinalParameters:\n    - ProblemSizes:\n      - Exact: {sizes}\n    - BiasTypeArgs: [S]\n"
    open(f'cfg/{name}.yaml', 'w').write(s)
base = {'MatrixInstruction': '\n      - [16, 16, 128, 1, 1, 2, 2, 4, 1]   # MT128x32, 4 waves (develop production)',
        'PrefetchLocalRead': '[1]', 'ScheduleIterAlg': '[3]', 'TransposeLDS': '[1]', 'DirectToLds': '[1]',
        'StreamK': '[3]', 'NonTemporalD': '[4]', 'WorkGroupMapping': '[16]', 'WorkGroupMappingXCC': '[2]',
        'MaxOccupancy': '[40]', 'StaggerU': '[0]', 'InnerUnroll': '[1]', 'UseSubtileImpl': '[true]',
        'DepthU': '[256]', 'PrefetchGlobalRead': '[1]', 'NonTemporalA': '[4]'}
mk('prod', base)
# small sweep around production: pipeline depth, non-temporal weights, DU, tiles (MT64x32 / MT256x32), PLR
sw = dict(base)
sw['MatrixInstruction'] = ('\n      - [16, 16, 128, 1, 1, 2, 2, 4, 1]   # MT128x32 w4x1'
                           '\n      - [16, 16, 128, 1, 1, 1, 2, 4, 1]   # MT64x32 w4x1'
                           '\n      - [16, 16, 128, 1, 1, 2, 2, 2, 1]   # MT64x32 w2x1'
                           '\n      - [16, 16, 128, 1, 1, 4, 2, 4, 1]   # MT256x32 w4x1')
sw['PrefetchGlobalRead'] = '[1, 2]'
sw['PrefetchLocalRead'] = '[1]'
sw['NonTemporalA'] = '[0, 4]'
sw['DepthU'] = '[256, 512]'
mk('sweep', sw)
