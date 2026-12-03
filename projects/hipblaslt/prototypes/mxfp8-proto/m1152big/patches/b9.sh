#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-140; }
m dgl_nomf emitm.py TOK=lds DGNOMF
m dgl_nold emitm.py TOK=lds DGNOT DGNOW
m dgl_nost emitm.py TOK=lds DGNOST
m dgl_now emitm.py TOK=lds DGNOW
m dgl_not emitm.py TOK=lds DGNOT
