# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native refill issue-spacing diagnostic."""
from pathlib import Path
import sys,runpy,os
sys.path.insert(0,str(Path('checkout/projects/hipblaslt/tensilelite').resolve()))
from tensilelite.Components.Subtile.mxopt import load_spread
from rocisa.instruction import SNop
cycles=int(os.environ['CONV_REFILL_CYCLES'])
def finish(module):
 for _ in range(2):module.add(SNop(cycles//2-1))
load_spread.load_spread_mt128_finish=finish
folder=os.environ.get('CONV_REFILL_FOLDER','generated-round2-refill'+str(cycles))
sys.argv=['drivers/generate_chain.py','--output',folder,'--record','evidence/'+folder.replace('generated-','')+'-records.json','--no-manifest']
runpy.run_path('drivers/generate_chain.py',run_name='__main__')
