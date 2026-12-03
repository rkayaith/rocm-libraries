#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1; }
for p in nt sc0 sc1; do
  m dgld_w$p emitm.py DGNOMF DGNOST S=6 WPOL=$p
  m dgld_t$p emitm.py DGNOMF DGNOST S=6 TPOL=$p
  m m_w$p emitm.py S=6 WPOL=$p
  m m_t$p emitm.py S=6 TPOL=$p
done
