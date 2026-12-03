#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-120; }
m dgtok emitm.py DGNOMF DGNOW DGNOST S=6
m dgtokfl emitm.py DGNOMF DGNOW DGNOST S=6 DGTFL
m dgldfl emitm.py DGNOMF DGNOST S=6 DGTFL
m dgfl emitm.py S=6 DGTFL
