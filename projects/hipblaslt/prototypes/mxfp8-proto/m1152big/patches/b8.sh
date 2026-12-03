#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-140; }
m m2 emitm.py TOK=lds
m m2_d2 emitm.py TOK=lds D=2
m m2_r4 emitm.py TOK=lds R=4
m m2_t2 emitm.py TOK=lds TFB=2 TRD=3
m dgtokl emitm.py TOK=lds DGNOMF DGNOW DGNOST
m dgldl emitm.py TOK=lds DGNOMF DGNOST
