#!/bin/bash
cd /workspace
m() { bash patches/mk.sh "$@" | tail -1 | cut -c1-150; }
m dgq_same emitq.py DGSAME
m dgq_samenomf emitq.py DGSAME DGNOMF
