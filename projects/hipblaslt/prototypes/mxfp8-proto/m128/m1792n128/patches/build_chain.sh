#!/bin/bash
# build_chain.sh (inside the container): M=1792 N=128 K=5120 chain rows and validation builds from the round-7 c128-x.s
# (spec1792.py = m128c spec128.py with M a parameter), then hazfix.py. kernels/chain/.
set -e
cd /workspace; K=base/c128-x.s; O=kernels/chain; mkdir -p $O
G='python3 patches/spec1792.py'
Q='A0,A1|P,B0,B1,B2,B3,A2,A3'
B="--plain --ring 4 --ahead 3 --spre --rfirst --m 1792"
X="$B --dred --dwide --fpoll --enc add1"
F="$X --obits= --edoff --pipe --psleep 3"
$G $K $O/wdpm.s $B --seq "$Q" --pairmap --pksum --ownreg --wide        # m128b final design (last-arrival), pair map, grid 256
$G $K $O/wd.s   $B --seq "$Q" --pksum --ownreg --wide                  # + balanced (linear) XCD map, grid 224
$G $K $O/xf.s   $X --seq "$Q"                                          # + data-flag split exchange
$G $K $O/po.s   $X --seq "$Q" --obits=                                 # + plain output stores
$G $K $O/ed.s   $X --seq "$Q" --obits= --edoff                         # + epilogue addresses in the prologue
$G $K $O/pq.s   $F --seq "$Q"                                          # + pipelined polls (final)
$G $K $O/pqpm.s $F --seq "$Q" --pairmap                                # LOO: final with the pair map (grid 256)
$G $K $O/pqnt.s $X --seq "$Q" --obits=nt --edoff --pipe --psleep 3     # LOO: final with nt output stores
$G $K $O/pqne.s $X --seq "$Q" --obits= --pipe --psleep 3               # LOO: final without epilogue addresses in the prologue
$G $K $O/xfpm.s  $X --seq "$Q" --pairmap                                # chain with the pair map kept: + data-flag split exchange
$G $K $O/popm.s  $X --seq "$Q" --pairmap --obits=                       #   + plain output stores
$G $K $O/edpm.s  $X --seq "$Q" --pairmap --obits= --edoff               #   + epilogue addresses in the prologue
$G $K $O/wdpo.s  $B --seq "$Q" --pksum --ownreg --wide --obits=        # LOO: final without the data-flag exchange (last arrival, plain output)
$G $K $O/pqs0.s  $X --seq "$Q" --obits= --edoff --pipe                  # LOO: pipelined polls without the s_sleep
$G $K $O/dg-noepi.s   $F --seq "$Q" --dx noepi                          # diagnostics (wrong results): end after the last MFMA
$G $K $O/dg-store.s   $F --seq "$Q" --fdx storeonly                     #   encoded partial stores, then end
$G $K $O/dg-storewt.s $F --seq "$Q" --fdx storeonly --pbits=sc1         #   same, write-through partial stores
$G $K $O/dg-nowait.s  $F --seq "$Q" --fdx nowait                        #   partial stores + own-group output, no exchange
$G $K $O/dg-noreset.s $F --seq "$Q" --noreset                           #   no slot reset
$G $K $O/dg-noa.s     $F --seq "$Q" --dx noa                            #   no weight loads
$G $K $O/dg-nob.s     $F --seq "$Q" --dx nob                            #   no activation loads
$G $K $O/pq-trap.s $F --seq "$Q" --trap
$G $K $O/pq-neg.s  $F --seq "$Q" --neg
$G $K $O/pq-nr.s   $F --seq "$Q" --noreset
$G $K $O/pq-inj.s  $F --seq "$Q" --naninj
$G $K $O/pq-hw.s   $F --seq "$Q" --hwid
$G $K $O/wd-trap.s $B --seq "$Q" --pksum --ownreg --wide --trap
for f in $O/*.s; do python3 patches/hazfix.py $f > /dev/null; python3 patches/hazscan.py fix $f ${f%.s}.hz.s > /dev/null && mv ${f%.s}.hz.s $f; python3 patches/hazscan.py scan $f | sed "s/^/  /"; done
(cd $O && sha256sum *.s > SHA256SUMS)
sha256sum $K > $O/INPUT_SHA256
python3 patches/spec1792.py $K /tmp/r.s --plain --ring 4 --ahead 3 --spre --rfirst --seq 'A0,A1|P,B0,B1,B2,B3,A2,A3' --dred --dwide --fpoll --enc add1 --pairmap --splits 5 --obits= --edoff --pipe --psleep 3 > /dev/null
echo "regression m128c pq: $(sha256sum /tmp/r.s | cut -c1-16) (expect 3847caee700e58f2)"
