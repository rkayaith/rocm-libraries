#!/usr/bin/env python3
"""errmap.py SHAPE A.bin B.bin [TM TN]: compare two dumped BF16 outputs Y[T, H2] (PyTorch layout: token rows, weight-row columns);
print the fraction of mismatching elements per (token tile, weight tile) block and per token / weight row residue."""
import sys
import numpy as np
T, H1, H2 = map(int, sys.argv[1].split('_'))
a = np.fromfile(sys.argv[2], dtype=np.uint16).reshape(T, H2); b = np.fromfile(sys.argv[3], dtype=np.uint16).reshape(T, H2)
TN, TM = (int(sys.argv[4]), int(sys.argv[5])) if len(sys.argv) > 5 else (128, 256)
bad = a != b
print('bad fraction', bad.mean())
blk = bad.reshape(T // TN, TN, H2 // TM, TM).mean(axis=(1, 3))
np.set_printoptions(linewidth=250, precision=2)
print('per (token tile, weight tile):'); print(blk)
print('per token mod TN:', bad.reshape(T // TN, TN, H2).mean(axis=(0, 2)))
print('per weight row mod TM:', bad.reshape(T, H2 // TM, TM).mean(axis=(0, 1)))
