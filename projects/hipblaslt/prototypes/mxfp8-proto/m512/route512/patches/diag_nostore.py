#!/usr/bin/env python3
"""route512 diagnostic: s_endpgm right before the lean store's first global store (must FAIL the check;
shows the lean path is the one that writes D). usage: diag_nostore.py SRC.s DST.s"""
import sys
src, dst = sys.argv[1], sys.argv[2]
L = open(src).read().split('\n')
m = L.index('/* route512: LDS-staged full-line store */')
i = next(k for k in range(m, m + 80) if L[k].startswith('buffer_store_dwordx4'))
L.insert(i, 's_endpgm                                   // DIAG: no D store')
open(dst, 'w').write('\n'.join(L))
print(dst)
