# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Test larger cache-reuse groups against the unchanged final static-phase ISA."""
from pathlib import Path
import json
w=Path(__file__).resolve().parents[1];r=json.loads((w/'specs/grouping-manifest.json').read_text())[0];r['id']='s4trace-grouping3';r['variants']=[v for v in r['variants'] if v['label'] in ['prod','static_a_ring_phase','four_final']];base=next(v for v in r['variants'] if v['label']=='static_a_ring_phase')
for label,word in [(f'wg_positive{n}',n) for n in [24,48,64,80,100,128,256]]+[(f'xcd8_positive{n}',(256<<22)|(8<<16)|n) for n in [32,64]]:
 r['variants'].insert(-1,dict(base,label=label,spec=base['spec'].replace('static_a_ring_phase=',label+'=').replace(':8196:',':'+str(word)+':')))
r['path_rows']=[dict(label=v['label'],description=v['label'].replace('_',' '),produced_by='hook' if v['label'].startswith(('wg_','xcd8_')) else 'hand-patched assembly') for v in r['variants']];(w/'specs/grouping3-manifest.json').write_text(json.dumps([r],indent=2)+'\n');print('GROUPING3_PREPARED')
