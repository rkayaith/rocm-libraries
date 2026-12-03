#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-140; }
m dgl_nold_notx emitm.py TOK=lds DGNOT DGNOW DGNOTX
m dgl_nold_nowr emitm.py TOK=lds DGNOT DGNOW DGNOWR
m dgl_nold_nol emitm.py TOK=lds DGNOT DGNOW DGNOWR DGNOTX
m dgl_notx emitm.py TOK=lds DGNOTX
