# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Diagnostic native leases matching the hand scale-operand bank alignment."""
from pathlib import Path
import sys,runpy,os
sys.path.insert(0,str(Path('checkout/projects/hipblaslt/tensilelite').resolve()))
from tensilelite.Components.Subtile import mxopt
from tensilelite.Components.Subtile.mxopt import preshuffle_to_registers as p, aihpblas_5999_compact_scales as c, scale_preload as s, lds_ring as l
from tensilelite.Components.Subtile.Kernel import RegisterTileInfo
allocate=p.preshuffle_to_registers_mt128_allocate
mfma=p.preshuffle_to_registers_mt128_mfmas
extract=c.aihpblas_5999_compact_scales_mt128_extract
read=s.scale_preload_mt128_read
emit=l.lds_ring_mt128_emit
def alloc(writer,state):
 allocate(writer,state)
 if not mxopt.enabled(writer.states.kernel,'load-spread'):return
 base=writer.vgprPool.checkOutAligned(4,4,tag='native hand scale banks',preventOverflow=False)
 state['scale_bank_lease']=base;writer._bankExperimentLease=base
 a=RegisterTileInfo(writer.vgprPool);a.append(base+3)
 b=RegisterTileInfo(writer.vgprPool);b.append(base)
 state['scale_bank_tiles']={'A':[a,a],'B':[b,b]}
def scoped(state,function,*args):
 if 'scale_bank_tiles' not in state:return function(*args)
 e=state['emitter'];old=e.vgprTilesSA,e.vgprTilesSB;e.vgprTilesSA=state['scale_bank_tiles']['A'];e.vgprTilesSB=state['scale_bank_tiles']['B']
 try:return function(*args)
 finally:e.vgprTilesSA,e.vgprTilesSB=old
p.preshuffle_to_registers_mt128_allocate=alloc
p.preshuffle_to_registers_mt128_mfmas=lambda scheduler,state:scoped(state,mfma,scheduler,state)
c.aihpblas_5999_compact_scales_mt128_extract=lambda module,state:scoped(state,extract,module,state)
s.scale_preload_mt128_read=lambda module,state:scoped(state,read,module,state)
def finish(scheduler,writer,kernel):
 module=emit(scheduler,writer,kernel)
 if hasattr(writer,'_bankExperimentLease'):
  writer.vgprPool.checkIn(writer._bankExperimentLease);del writer._bankExperimentLease
 return module
l.lds_ring_mt128_emit=finish
folder=os.environ.get('CONV_BANK_FOLDER','generated-round2-bank')
if os.environ.get('CONV_REFILL_NOP')=='0':
 from tensilelite.Components.Subtile.mxopt import load_spread
 load_spread.load_spread_mt128_finish=lambda module:None
sys.argv=['drivers/generate_chain.py','--output',folder,'--record','evidence/'+folder.removeprefix('generated-')+'-records.json','--no-manifest']
runpy.run_path('drivers/generate_chain.py',run_name='__main__')
