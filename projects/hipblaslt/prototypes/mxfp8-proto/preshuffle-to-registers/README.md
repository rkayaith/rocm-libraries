# preshuffle-to-registers MXFP8 prototype (asm)

Question: do the final M=32 and M=128 chains gain from loading COL16_4R16 preshuffled weights straight
into VGPRs, as FlyDSL's `bd2` path does at M=512, instead of staging them through LDS? FlyDSL's tuned
configs at these sizes use LDS staging. PyTorch `Y[M,1152] = X[M,5120] · W[1152,5120]ᵀ`; hipBLASLt
descriptor m=1152 (A = weight), n=M, k=5120. MI355X GPU 7, asmlab graph replay, paired A/B against the
LDS kernel in the same process with shared X/SX and rotating preshuffled W/SW, and FlyDSL in the same
process. All rows are asm prototype results.

| Case | LDS staging µs | Registers µs | Δ µs (paired, per process) | FlyDSL µs |
|---|---:|---:|---|---:|
| M=32 N=1152 K=5120, 4 register buffers | 5.713–5.720 | 5.705–5.719 | −0.009, −0.003, −0.002 | 5.375–5.381 |
| M=32 N=1152 K=5120, 3 register buffers | 5.713–5.720 | 5.748–5.774 | +0.034, +0.050, +0.054 | |
| M=128 N=1152 K=5120 | 7.584–7.654 | 8.826–8.876 | +1.17 to +1.29 (5 processes) | 7.42–7.51 |
| M=128, equal-traffic timing diagnostic (wrong numerics) | 7.584–7.627 | 7.641–7.682 | +0.097, +0.014 | |

Result: register loading does not help at either size.

- **M=32:** neutral. Data arrival bounds the loop. ATT shows the removed LDS write/read work (about 380
  cycles per wave) reappearing as `vmcnt` wait. With 3 buffers, the refill must wait for the MFMAs and
  arrives later.
- **M=128:** slower, because the 2×2 wave layout makes two waves load each 32-row weight block.
  Per-tile traffic rises from 32 to 48 KB per workgroup, and VMEM instructions per wave rise from 10 to 14.
  VMEM issue back-pressure grows from about 3,000 to 5,600 cycles per wave, and the MFMA span grows by
  0.36 µs. With traffic held equal, register landing costs only +0.01 to +0.10 µs.
- A gain would need distinct weight rows per wave (FlyDSL `bd2`'s 4×1 waves at M=512; see
  `m512/close512/patches/patch_dtv44.py`).

## Files

| File | Input | Notes |
|---|---|---|
| `patch_dtv32.py SRC DST [r4\|r3]` | m32 DU256 chain `lean-p.s` (preshuffle stage) | The 8 existing A loads per tile are retargeted from `lds` to VGPRs. Per-tile VMEM count is unchanged (18), and so are the `vmcnt` waits. `r4`: 4 buffers, refill at the LDS refill point. `r3`: 3 buffers, A refill after the MFMAs. The loop is unrolled by the buffer count, with drains per phase. |
| `patch_dtv128.py SRC DST [nodup]` | m128 close128 row 16 `c128-xp.s` (and `c128-xp-neg.s` for the negative) | Wave `w` loads groups `2(w%2)` and `+1`: 8 loads per tile, in the fast prologue, the generic prologue and the refills. `v[108:203]` were previously unused, so the allocation is unchanged. `vmcnt(10)→vmcnt(14)`. `nodup` is the equal-traffic timing diagnostic and is numerically wrong. |
| `c128_chain_diag.py` | | `m128/close128/c128_chain.py` plus a `~LABEL=` spec, which is checked and recorded, then timed without output validation. |

```bash
# M=32 (devchain container layout; capture base256 = DU256 USO-off grid-144 develop capture)
python3 patch_dtv32.py <du256-out>/lean-p.s dtv4.s r4
LAYOUT_FEATURES=p python3 .../asmlab/scripts/layout_replay.py time <cap> <du256-out>/lean.s \
  --context "dtv4=<cap>:dtv4.s@p" --out t.json            # also: check, check --negative
# M=128 (close128 container layout; devm64g144 capture, launch grid 160)
python3 patch_dtv128.py <out>/c128-xp.s dtv.s
python3 c128_chain_diag.py time xp=$R/devm64g144:<out>/c128-xp.s@p#g160 dtv=$R/devm64g144:dtv.s@p#g160 \
  '~nodup='$R/devm64g144:nodup.s@p#g160 --fly $R/fly128 --out t.json
```

Validation: both register-loaded kernels pass the strict probe and 20-launch bitwise determinism. Their
outputs are bitwise identical to the LDS kernels (`e2b1b24c…` at M=32, `3c232e14…` at M=128). Negatives
fail: the wrong-scale control (M=32, rel L2 1.06), B from the other N tile (M=128, 1.41) and the wrong
weight row group (M=128, 1.00). Timed kernel sha256 prefixes: M=32 `r4` d61a1e55, `r3` 2152c190 (base
d81a3285); M=128 25c4b297 (base f826d5e3), `nodup` 0b7ac5f9.
