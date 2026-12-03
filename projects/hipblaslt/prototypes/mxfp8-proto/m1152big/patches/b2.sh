#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1; }
m m_row emitm.py MAP=row
m dgnmt_row emitm.py DGNOMF DGNOW DGNOST MAP=row
m dgnmw_row emitm.py DGNOMF DGNOT DGNOST MAP=row
m dgld_row emitm.py DGNOMF DGNOST MAP=row
