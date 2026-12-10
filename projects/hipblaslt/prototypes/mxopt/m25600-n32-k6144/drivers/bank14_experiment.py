# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Native bank alignment and fourteen-cycle refill comparator."""
from pathlib import Path
import sys,os,runpy
sys.path.insert(0,str(Path('checkout/projects/hipblaslt/tensilelite').resolve()))
from tensilelite.Components.Subtile.mxopt import load_spread
from rocisa.instruction import SNop
def finish(module):
 module.add(SNop(6));module.add(SNop(6))
load_spread.load_spread_mt128_finish=finish
os.environ['CONV_BANK_FOLDER']='generated-round2-bank14'
runpy.run_path('drivers/bank_experiment.py',run_name='__main__')
