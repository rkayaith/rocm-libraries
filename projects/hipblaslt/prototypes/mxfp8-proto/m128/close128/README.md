# close128: closing the remaining T128 gap (asm prototypes)

PyTorch `Y[128,1152] = X[128,5120] @ W[1152,5120].T`, MXFP8, BF16 out, MI355X; hipBLASLt descriptor
m=1152, n=128, k=5120. Follow-up to the m128 chain (row 11 = `ek-p.s`, COL16_4R16 preshuffled weights).
All stages are hand-assembly post-processing, specialised to this launch and guarded (they fall back to
the generic path when the guard fails).

## Build

```sh
python3 projects/hipblaslt/prototypes/mxfp8-proto/m128/chain.py <m64-base.s> <out> 3p2i   # rows 13-16, 18
python3 projects/hipblaslt/prototypes/mxfp8-proto/m128/chain.py <m64-base.s> <out4> 4p3i  # row 17
```

| Row | Output | Script / flags | Launch grid | FlyDSL source |
|---:|---|---|---:|---|
| 13 | `c128-fpe.s` | `c128_fastpro.py` (early issue only) | 144 | FlyDSL issues loads as soon as their addresses exist |
| 14 | `c128-fpf.s` | `c128_fastpro.py full` | 144 | compile-time-constant prologue (~150 instructions to first load) |
| 15 | `c128-x.s` | `c128_fastpro.py full+xcd` | **160** | `pid % 8` XCD placement of a tile's splits, 160 WGs (AITER `78f41670` `bmm_a8w8_mxscale_gfx950.py` L415-418) |
| 16 | `c128-xp.s` | `c128_plain.py` on row 15 | 160 | plain partial stores, `sc0` arrival atomic, `sc0 sc1` reloads (L1045-1087) |
| 17 | `<out4>/c128-xp.s` | same stages on the 4-stage lookahead-3 ring | 160 | 3 K tiles in flight (`nb4`) |
| 18 | `c128-xpi.s` | `c128_ilv.py` on row 16 | 160 | refill loads between MFMAs |

`*-strict.s` traps if the fast path is not taken or the generic values differ; `*-neg.s` loads B from the
other N tile (must fail). Row 15 onward requires launching 160 workgroups with the kernargs unchanged
(`numWG` stays 144); WGs whose `wg' = (wg%8)*20 + wg/8 >= 144` exit at entry.

## Check and time

Inside the asmlab container (`ASMLAB_T=128`, asmlab modules and the layout fixture on `PYTHONPATH`):

```sh
P=projects/hipblaslt/prototypes/mxfp8-proto/m128/close128; R=<captures>
python3 $P/c128_chain.py check xs=$R/devm64g144:<out>/c128-xp-strict.s@p#g160 xp=$R/devm64g144:<out>/c128-xp.s@p#g160 \
  '!xneg='$R/devm64g144:<out>/c128-xp-neg.s@p#g160 --out check.json
python3 $P/c128_chain.py time r11=$R/devm64g144:<out>/ek-p.s@p xp=$R/devm64g144:<out>/c128-xp.s@p#g160 \
  --fly $R/fly128 --out time.json
```

Spec: `[!]LABEL=CAPDIR[:CODE][@plain|p|c|pc][#gGRID]`. Timer: asmlab graph replay (72 rotating weights,
2 traversals, 5 warmups, 30 x 5 replays, forward/reverse passes); FlyDSL = replay of the tuned launch
capture in the same process. ATT of a grid-160 variant: `ASMLAB_GRID=160 asmlab/scripts/att.sh ...`.
Debug helpers: `trace.py` (per-instruction ATT issue gaps), the `sd` flag plus `sdiff.py` (s0-s99 and
v0-v31 state diff at the ring entry between `x0+sd` and `full+sd`), `firstuse.py` (first read/write of a
register after a label).

## Result (one process, GPU 0, smci355-ccs-aus-m07-17)

Row 11 8.742, row 13 8.778, row 14 8.055, row 15 7.587, row 16 **7.580**, row 17 7.841, row 18 7.728 µs;
FlyDSL 7.421 µs. Every row: strict probe PASS, 20-launch bitwise determinism, identical output hash to
row 11; negatives FAIL. Plain partial stores without XCD placement FAIL (rel L2 0.62, nondeterministic).
