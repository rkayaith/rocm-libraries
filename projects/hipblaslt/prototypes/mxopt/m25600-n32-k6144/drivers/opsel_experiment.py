# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native compact-scale selectors matching the duplicated hand byte layout."""
from pathlib import Path
import sys,runpy,os
sys.path.insert(0,str(Path('checkout/projects/hipblaslt/tensilelite').resolve()))
from tensilelite.Components.Subtile import InstructionEmitter as i,mxopt
from tensilelite.Components.Subtile.mxopt import aihpblas_5999_compact_scales as c
original=i.emitMfmaInstruction
def emit(writer,kernel,*args,**kwargs):
 if c.aihpblas_5999_compact_scales_mt128_packed_mfma(type('Context',(),{'kernel':kernel,'writer':writer})()) and 'C[1,' in kwargs.get('comment',''):
  kwargs['scaleAsel']+=1
 return original(writer,kernel,*args,**kwargs)
i.emitMfmaInstruction=emit
bank=os.environ.get('CONV_OPSEL_BANK')=='1'
cycles=int(os.environ.get('CONV_REFILL_CYCLES','16'))
folder='generated-round2-opselbank'+str(cycles) if bank else 'generated-round2-opsel16'
if cycles==14:
 from tensilelite.Components.Subtile.mxopt import load_spread
 from rocisa.instruction import SNop
 def finish(module):
  module.add(SNop(6));module.add(SNop(6))
 load_spread.load_spread_mt128_finish=finish
if bank:
 os.environ['CONV_BANK_FOLDER']=folder
 runpy.run_path('drivers/bank_experiment.py',run_name='__main__')
else:
 sys.argv=['drivers/generate_chain.py','--output',folder,'--record','evidence/round2-opsel16-records.json','--no-manifest']
 runpy.run_path('drivers/generate_chain.py',run_name='__main__')
