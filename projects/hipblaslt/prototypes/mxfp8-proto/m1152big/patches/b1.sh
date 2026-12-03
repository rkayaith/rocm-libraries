#!/bin/bash
# b1.sh (inside the container): first parameter / diagnostic set at M=1152 N=8192 K=5120
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1; }
m m0 emitm.py
m dgnm emitm.py DGNOMF
m dgnt emitm.py DGNOT
m dgnw emitm.py DGNOW
m dgnst emitm.py DGNOST
m dgld emitm.py DGNOMF DGNOST
m dgst emitm.py DGNOMF DGNOT DGNOW
m dgnmt emitm.py DGNOMF DGNOW DGNOST
m dgnmw emitm.py DGNOMF DGNOT DGNOST
m m_s6 emitm.py S=6
m m_d2 emitm.py D=2
m m_d4 emitm.py D=4 NW=5
m m_r2 emitm.py R=2 NS=4
m m_r4 emitm.py R=4
