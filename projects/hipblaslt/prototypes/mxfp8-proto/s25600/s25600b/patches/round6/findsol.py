import yaml, sys
f = sys.argv[1]
d = yaml.load(open(f), Loader=yaml.CSafeLoader)
sols = d['Solutions'] if isinstance(d, dict) else next(x for x in d if isinstance(x, list) and x and isinstance(x[0], dict) and 'MacroTile0' in x[0])
keys = ['MatrixInstruction', 'DepthU', 'PrefetchGlobalRead', 'PrefetchLocalRead', 'StreamK', 'NonTemporalA', 'NonTemporalB', 'NonTemporalD',
        'WorkGroupMapping', 'WorkGroupMappingXCC', 'StaggerU', 'DirectToLds', 'TransposeLDS', 'ScheduleIterAlg', 'UseSubtileImpl', 'GlobalSplitU',
        'MaxOccupancy', '1LDSBuffer', 'ClusterLocalRead', 'WaveSeparateGlobalReadA', 'WaveSeparateGlobalReadB', 'StoreRemapVectorWidth',
        'InnerUnroll', 'SourceSwap', 'ExpandPointerSwap', 'StreamKXCCMapping', 'SolutionIndex', 'MIWaveTile', 'MIWaveGroup']
mt = tuple(int(x) for x in sys.argv[2].split('x'))
for s in sols:
    if (s['MacroTile0'], s['MacroTile1'], s['DepthU']) == mt:
        print({k: s.get(k) for k in keys if k in s})
