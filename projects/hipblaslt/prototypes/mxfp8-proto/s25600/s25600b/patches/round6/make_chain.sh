#!/bin/bash
# Rebuild every s25600 chain kernel from the generated base (develop e20e1a01 TensileLite, cfg/sweep.yaml MT128x32x256 PGR2 NTA4 -> k/gen-pgr2.s).
set -eu
K=${1:-k}; P=${2:-patches}
python3 $P/ring.py       $K/gen-pgr2.s $K/r3.s 3               # lds-ring: 3 stages, 2 tiles ahead
python3 $P/ring.py       $K/gen-pgr2.s $K/r2.s 2               # 2-stage reference (not kept)
python3 $P/ring.py       $K/gen-pgr2.s $K/r3neg.s 3 neg        # negative control
python3 $P/preshuffle.py $K/r3.s $K/r3p.s                      # AIHPBLAS-5998-preshuffle (COL16_4R16 through the LDS ring)
for p in 2 3 4; do python3 $P/dtv.py $K/r3p.s $K/d$p.s $p 24; python3 $P/lean.py $K/d$p.s $K/d$p-l.s; done   # preshuffle-to-registers, lookahead p
python3 $P/dtv.py  $K/r3p.s $K/d3neg.s 3 24 neg
python3 $P/lean.py $K/d3.s $K/d3-lneg.s neg
python3 $P/dtv.py  $K/r3p.s $K/d3c.s 3 24 cs && python3 $P/lean.py $K/d3c.s $K/d3c-l.s       # AIHPBLAS-5999 compact weight scales
python3 $P/dtv.py  $K/r3p.s $K/d3cneg.s 3 24 cs neg
# tried, not kept
python3 $P/dtv.py  $K/r3p.s $K/d3s.s 3 24 sw0   && python3 $P/lean.py $K/d3s.s $K/d3s-l.s     # scale loads only where read
python3 $P/dtv.py  $K/r3p.s $K/d3x.s 3 24 split && python3 $P/lean.py $K/d3x.s $K/d3x-l.s     # per-K-half waits
python3 $P/dtv.py  $K/r3p.s $K/d4x.s 4 24 split && python3 $P/lean.py $K/d4x.s $K/d4x-l.s
python3 $P/dtv.py  $K/r3p.s $K/d3ci.s 3 24 cs ilv && python3 $P/lean.py $K/d3ci.s $K/d3ci-l.s # refill A K-half 1 between MFMA halves
python3 $P/dtv.py  $K/r3p.s $K/d3cf.s 3 24 cs ford && python3 $P/lean.py $K/d3cf.s $K/d3cf-l.s   # FlyDSL weight-load order
python3 $P/dtv.py  $K/r3p.s $K/d3cd.s 3 24 cs dec && python3 $P/lean.py $K/d3cd.s $K/d3cd-l.s     # decoupled weight waits
python3 $P/dtv.py  $K/r3p.s $K/d4cd.s 4 24 cs dec && python3 $P/lean.py $K/d4cd.s $K/d4cd-l.s
python3 $P/dtv.py  $K/r3p.s $K/d3cds.s 3 24 cs dec sbv && python3 $P/lean.py $K/d3cds.s $K/d3cds-l.s   # + B scales to VGPR
python3 $P/dtv.py  $K/r3p.s $K/d3cs.s 3 24 cs sbv && python3 $P/lean.py $K/d3cs.s $K/d3cs-l.s
for p in 2 3; do python3 $P/dtv.py $K/r3p.s $K/d${p}nb.s $p 24 cs dec sbv nobar && python3 $P/lean.py $K/d${p}nb.s $K/d${p}nb-l.s; done   # no per-tile barrier (wave-private activations)
for p in 2 3; do python3 $P/dtv.py $K/r3p.s $K/d${p}sp.s $p 24 cs dec spre && python3 $P/lean.py $K/d${p}sp.s $K/d${p}sp-l.s; done   # activation scales preloaded once per wave
for p in 2 3; do python3 $P/dtv.py $K/r3p.s $K/d${p}b2.s $p 24 cs dec sbv bar2 && python3 $P/lean.py $K/d${p}b2.s $K/d${p}b2-l.s; done   # one barrier per 2 K tiles
