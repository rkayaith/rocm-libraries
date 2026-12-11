# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native diagnostic retaining hand accumulator initialization."""
from pathlib import Path
import sys,runpy,os
sys.path.insert(0,str(Path('checkout/projects/hipblaslt/tensilelite').resolve()))
from tensilelite.Components.Subtile import mxopt
from tensilelite.Components.Subtile.mxopt import epilogue_trim,load_spread
original=epilogue_trim.epilogue_trim_initializes_c
def initializes(emitter,sub_iter_k):
 if mxopt.variant(emitter.kernel,'epilogue-trim')=='mt128' and getattr(emitter.writer,'_mxoptMt128NativeOwner',False):return False
 return original(emitter,sub_iter_k)
epilogue_trim.epilogue_trim_initializes_c=initializes
epilogue_trim.epilogue_trim_mt128_accumulator_clear=lambda writer,kernel,normal:normal
if os.environ.get('CONV_REFILL_NOP')=='0':load_spread.load_spread_mt128_finish=lambda module:None
folder=os.environ.get('CONV_CLEAR_FOLDER','generated-round2-tailclear')
sys.argv=['drivers/generate_chain.py','--output',folder,'--record','evidence/'+folder.removeprefix('generated-')+'-records.json','--no-manifest']
runpy.run_path('drivers/generate_chain.py',run_name='__main__')
