from pathlib import Path
import copy,json
W=Path(__file__).resolve().parents[1];rows=[];opts=[];params={};base=json.loads((W/'specs/config.json').read_text());base['PrefetchLocalRead']=1
sequence=[('base',None,None),('preshuffle','AIHPBLAS-5998-preshuffle',None),('registers','preshuffle-to-registers',None),('custom','custom-store-epilogue',None),('ring','lds-ring',None),('prologue','early-weight-loads',None),('whole','whole-line-output-store',None),('decoupled','ring-barrier-removal',None),('special','specialized-prologue',None),('direct','direct-epilogue-entry',None),('scale','scale-preload',None),('coalesced','coalesced-lds-reuse',None),('depth','activation-lookahead',None),('lookahead','prefetch-lookahead',None),('trim','epilogue-trim',None),('nt',None,{'NonTemporalD':4}),('grouped','grouped-activation-prefetch',None),('xcc','xcd-grouping',None),('wide','wide-row-activation-copies',None),('compact','AIHPBLAS-5999-compact-scales',None),('copy','copy-issue-order',None),('setup','prologue-trim',None)]
tuned=copy.deepcopy(base);tuned['MatrixInstruction']=[16,16,128,1,1,1,4,2,1]
rows.append(dict(name='tuned',opt=None,params={},config=tuned,layout='plain'))
for name,opt,param in sequence:
 if opt:opts.append(opt+'.n512')
 if param:params.update(param)
 c=copy.deepcopy(base);c.update(params,MxOpts=opts[:]);c['ProblemType']['MXBlockFreeA']=32 if 'AIHPBLAS-5999-compact-scales.n512' in opts else 1
 rows.append(dict(name=name,opt=opt,params=({'MatrixInstruction':base['MatrixInstruction']} if name=='base' else param or {}),config=c,layout='pc' if c['ProblemType']['MXBlockFreeA']==32 else 'p' if opts else 'plain'))
(W/'specs/generation.json').write_text(json.dumps(rows,indent=2)+'\n')
