# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
from generate import *
from tensilelite.Common.GlobalParameters import defaultSolution
chain=json.loads((W/'specs/chain.json').read_text());out=[];flags=[];updates={'ProblemType':dict(json.loads((W/'specs/config.json').read_text())['ProblemType'],ActivationType='none')}
for q in chain:
 updates.update(q.get('updates',{}))
 if not q.get('flag'):continue
 flags.append(q['flag']);assert defaultSolution[q['flag']] is False
 for bad in [{'DepthU':128},{'PrefetchGlobalRead':1},{'LocalSplitU':2},{'PrefetchLocalRead':0},{'SourceSwap':True},{'MatrixInstruction':[16,16,128,1,1,1,2,4,1]}]:
  capture=io.StringIO();u=copy.deepcopy(updates);u.update(bad)
  with contextlib.redirect_stdout(capture),contextlib.redirect_stderr(capture):asm,k=build(flags,1,u)
  assert asm is None,(q,bad,k)
  out.append(dict(flag=q['flag'],flags=list(flags),updates=bad,reason=k,diagnostic=capture.getvalue()))
 capture=io.StringIO()
 with contextlib.redirect_stdout(capture),contextlib.redirect_stderr(capture):asm,k=build([q['flag']],1,updates)
 if q['flag'] not in ['Mxfp8GenSpecializedGenerated','Mxfp8GenFullUnroll']:
  assert asm is None,(q,k)
  out.append(dict(flag=q['flag'],missing_dependency=True,reason=k,diagnostic=capture.getvalue()))
(W/'results/rejections.json').write_text(json.dumps(out,indent=2)+'\n');print('REJECTIONS_PASS',len(out))
