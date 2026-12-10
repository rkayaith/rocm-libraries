from generate import *
from tensilelite.Components.Subtile.InstructionEmitter import InstructionEmitter
old=InstructionEmitter.populate
def wrapped(self,emitted,unroll_iter=0):
 if getattr(self,'_mxfp8FixedTile',None)==0 or getattr(self,'_mxfp8Preloop',False):
  print('TRACE',getattr(self,'_mxfp8FixedTile',None),getattr(self,'_mxfp8Preloop',False))
  for p in emitted:
   for ki,g in enumerate(p):
    print('GROUP',ki)
    for e in g:
     if e.opType in ('lr','wait_gr','gr'):print(e.opType,repr(e.source))
 return old(self,emitted,unroll_iter)
InstructionEmitter.populate=wrapped
q=next(q for q in json.loads((W/'results/generation.json').read_text()) if q['label']=='epilogue_trim_final' and q['plsin']==1)
build(q['flags'],1,q['updates'])
