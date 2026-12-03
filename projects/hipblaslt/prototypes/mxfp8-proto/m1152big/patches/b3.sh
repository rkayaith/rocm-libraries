#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1; }
m dgnmt_wv emitm.py DGNOMF DGNOT DGNOST DGWV
m dgwv emitm.py DGWV
m dgnmt_s6 emitm.py DGNOMF DGNOT DGNOST S=6
