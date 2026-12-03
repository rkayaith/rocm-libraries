#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-150; }
m dgq_nomf emitq.py DGNOMF
m dgq_nomfsc emitq.py DGNOMF DGNOSC
m dgq_nosc emitq.py DGNOSC
m dgq_nold emitq.py DGNOW
m dgq_nost emitq.py DGNOST
