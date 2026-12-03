#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1; }
m dgld_s6 emitm.py DGNOMF DGNOST S=6
m dgnm_s6 emitm.py DGNOMF S=6
m dgnmw_s6 emitm.py DGNOMF DGNOT DGNOST S=6
m dgnt_s6 emitm.py DGNOT S=6
m dgnw_s6 emitm.py DGNOW S=6
