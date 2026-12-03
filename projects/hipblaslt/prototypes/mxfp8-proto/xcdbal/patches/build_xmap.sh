#!/bin/bash
# build_xmap.sh: static per-XCD tile counts (XMAP, diagnostic of the rebalancing value; the counts are calibrated for GPU 4) at M=25600 N=16384/8192 K=6144
set -e; cd $(dirname $0)/..
E="python3 patches/emit8.py kernels/tmpl.s"; N="CVP=3 LGP=1 QRB=4096 SBL=1 AW=1"
A16="M=25600 N=16384 K=6144 GRID=256 TAILH=2 WPOL= STNT=1 $N"; A8="M=25600 N=8192 K=6144 GRID=256 TAILH=2 WPOL= STNT=1 $N"
$E kernels/xm16u.s $A16 XMAP=800,800,800,800,800,800,800,800        # uniform (= x_new map)
$E kernels/xm16a.s $A16 XMAP=832,800,800,768,800,800,800,800        # XCD3 24 tiles per workgroup, XCD0 26
$E kernels/xm8u.s $A8 XMAP=400,400,400,400,400,400,400,400          # persistent grid 256, 12.5 tiles per workgroup
$E kernels/xm8a.s $A8 XMAP=416,384,416,384,416,384,416,384          # even XCDs 13, odd 12
for k in xm16u xm16a xm8u xm8a; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
$E kernels/ts_xm16u.s $A16 XMAP=800,800,800,800,800,800,800,800 TS=1
$E kernels/ts_xm16a.s $A16 XMAP=832,800,800,768,800,800,800,800 TS=1
$E kernels/ts_xm8u.s $A8 XMAP=400,400,400,400,400,400,400,400 TS=1
$E kernels/ts_xm8a.s $A8 XMAP=416,384,416,384,416,384,416,384 TS=1
$E kernels/ts_xm16ux.s $A16 XMAP=800,800,800,800,800,800,800,800 TS=1 XEXIT=256
$E kernels/ts_xm8ux.s $A8 XMAP=400,400,400,400,400,400,400,400 TS=1 XEXIT=256
$E kernels/dyn16.s $A16 DYN=1
$E kernels/dyn8.s $A8 DYN=1
$E kernels/ts_dyn16.s $A16 DYN=1 TS=1
$E kernels/ts_dyn8.s $A8 DYN=1 TS=1
for k in dyn16 dyn8 ts_dyn16 ts_dyn8; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
$E kernels/dyn16ns.s $A16 DYN=1 DYNNS=1
$E kernels/ts_dyn16ns.s $A16 DYN=1 DYNNS=1 TS=1
$E kernels/dyn16dg.s $A16 DYN=1 DYNNS=1 DYNDG=1
$E kernels/dyn16na.s $A16 DYN=1 DYNNS=1 DYNDG=1 DYNNA=1
$E kernels/dyn16s.s $A16 DYNS=1
$E kernels/dyn8s.s $A8 DYNS=1
$E kernels/ts_dyn16s.s $A16 DYNS=1 TS=1
$E kernels/ts_dyn8s.s $A8 DYNS=1 TS=1
for k in dyn16s dyn8s; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
$E kernels/dh16.s $A16 DYNS=1 DYNH=8
$E kernels/dh8.s $A8 DYNS=1 DYNH=8
$E kernels/ts_dh16.s $A16 DYNS=1 DYNH=8 TS=1
$E kernels/ts_dh8.s $A8 DYNS=1 DYNH=8 TS=1
for k in dh16 dh8; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
$E kernels/db16a.s $A16 DYNS=1 DYNH=8 DYNB=1
$E kernels/db16b.s $A16 DYNS=1 DYNH=16 DYNB=1
$E kernels/db8a.s $A8 DYNS=1 DYNH=8 DYNB=1
$E kernels/db8b.s $A8 DYNS=1 DYNH=16 DYNB=1
$E kernels/ts_db16b.s $A16 DYNS=1 DYNH=16 DYNB=1 TS=1
$E kernels/ts_db8b.s $A8 DYNS=1 DYNH=16 DYNB=1 TS=1
for k in db16a db16b db8a db8b; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
$E kernels/dw16a.s $A16 DYNS=1 DYNSW=16
$E kernels/dw16b.s $A16 DYNS=1 DYNSW=8
$E kernels/dw8a.s $A8 DYNS=1 DYNSW=16
$E kernels/dw8b.s $A8 DYNS=1 DYNSW=8
for k in dw16a dw16b dw8a dw8b; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
$E kernels/dt16.s $A16 DYNS=1 TB1=12
$E kernels/dt8.s $A8 DYNS=1 TB1=12
for k in dt16 dt8; do python3 patches/hazscan.py scan kernels/$k.s | tail -1; done
