# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Generate a typed native schedule without the optional hand refill nops."""
from pathlib import Path
import sys,runpy,os
sys.path.insert(0,str(Path('checkout/projects/hipblaslt/tensilelite').resolve()))
from tensilelite.Components.Subtile.mxopt import load_spread
load_spread.load_spread_mt128_finish=lambda module:None
folder=os.environ.get('CONV_NO_SPACING_FOLDER','generated-round2-fullspacingzero')
sys.argv=['drivers/generate_chain.py','--output',folder,'--record','evidence/'+folder.removeprefix('generated-')+'-records.json','--no-manifest']
runpy.run_path('drivers/generate_chain.py',run_name='__main__')
