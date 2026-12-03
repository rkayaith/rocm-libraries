# m128c: M=1152 N=128 K=5120 split-K epilogue beyond FlyDSL, 5.52 µs vs FlyDSL 7.81

Machine: `cv350-tnndh2-b04-2.tnn.dcgpu`, AMD Instinct MI350X (gfx950), timing GPU 5 (PCI 0000:98:00.0), development/validation GPU 7 (PCI 0000:f9:00.0). Software as round7/SETUP.md (rocm-libraries develop `e20e1a01` CI build, AITER `78f41670`, FlyDSL 0.4.0). Dimensions are hipBLASLt problem dimensions: M = H2 = 1152 (weight rows), N = T = 128 (tokens), K = H1 = 5120. PyTorch `Y[128, 1152] = X[128, 5120] @ W[1152, 5120].T`.

## Result

| M | N | K | Round-8 m128b final | m128c final | FlyDSL tuned | Final Δ vs FlyDSL tuned | FlyDSL best variant | Final Δ vs FlyDSL best |
|---:|---:|---:|---:|---:|---:|---:|---:|---:|
| 1152 | 128 | 5120 | 6.40 | **5.52** | 7.81 | −2.28 (−2.30 to −2.24) | 7.75 (`t64x64x256_w2x2_nb3_sk5`) | −2.229 (−2.235 to −2.225) |

µs medians of three repeated paired runs (chain-r1..3, GPU 5); Δ is the median (range) of the per-run paired Δs. FlyDSL's tuned config and its `nb4_sk4_bd1` / `nb3_sk5` variants were timed in the same runs on the same buffers.

All kernels are hand-patched assembly, built by [patches/spec128.py](patches/spec128.py) (the m128b builder extended) from the round-7 chain final `c128-x.s`; [patches/build_chain.sh](patches/build_chain.sh) builds every row (hashes in [kernels/chain/SHA256SUMS](kernels/chain/SHA256SUMS)). The round-7 kernel stays as the fallback behind the launch guards.

## M=1152 N=128 K=5120 chain (on top of the m128b final)

| Kernel | µs | Δ vs previous row µs |
|---|---:|---:|
| m128b final (`wide-output-store` row, grid 192) | 6.404 | |
| + [`data-flag-split-exchange`](#data-flag-split-exchange) (new, beyond FlyDSL), 4 splits | 5.834 | −0.570 (−0.633 to −0.551) |
| + [`split-k-5`](#split-k-5): 5 splits, grid 240 | 5.692 | −0.143 (−0.144 to −0.127) |
| + [`plain-output-stores`](#plain-output-stores) | 5.570 | −0.128 (−0.137 to −0.122) |
| + [`epilogue-addresses-in-prologue`](#small-tail-steps) | 5.550 | −0.015 (−0.029 to −0.012) |
| + [`pipelined-polls`](#small-tail-steps) (new) | **5.524** | −0.029 (−0.032 to −0.017) |
| FlyDSL tuned `t64x64x256_w2x2_nb4_sk4` (production call) | 7.805 | |
| FlyDSL `t64x64x256_w2x2_nb4_sk4_bd1` | 7.809 | |
| FlyDSL `t64x64x256_w2x2_nb3_sk5` | 7.753 | |

Rows up to `data-flag-split-exchange` are bitwise equal to the round-7 output (sha `3c232e14…`, which FlyDSL's tuned output also matches). From `split-k-5` on the output is a different summation (5 partials instead of 4): sha `188b24f7…`, strict probe passes, deterministic.

## Steps

### `data-flag-split-exchange`

New, beyond FlyDSL. FlyDSL and the m128b chain exchange partials through a last-arrival protocol: every split stores its FP32 partial, waits for the store acknowledgement, does a returning arrival atomic, and the last arrival reloads all other partials of the tile and writes the output (FlyDSL [bmm_a8w8_mxscale_gfx950.py#L1035-L1094](https://github.com/ROCm/aiter/blob/78f416704fa989cc9db3765bcdccc10f89e8afb8/aiter/ops/flydsl/kernels/bmm_a8w8_mxscale_gfx950.py#L1035-L1094)). Critical path after the slowest split's last MFMA: store acknowledgement, atomic round trip, reload round trip (12 KB per wave on one CU), output.

Here there are no counters and no atomics; the partial data carries its own validity:

- The partial slots live in the StreamK flags buffer (zero at launch, hipBLASLt requires kernels to leave it zero), at offset 64 KB: tile × S × 16 KB + split × 16 KB + wave × 4 KB + group × 1 KB + lane × 16 B.
- Each wave's 64×64-tile quarter is 4 MFMA accumulator groups (16×16 each). Split j reduces group j of every wave; it stores the groups it does not reduce, encoded so that no stored word is 0: `stored = partial + 1` with unsigned saturation (`v_add_u32 … clamp`).
- Split j then polls group j of the other splits (TCP-bypassing `sc0 sc1` loads) until every loaded dword of every lane is non-zero, decodes (`− 1`), sums in split order with its own group from registers, writes its 16×16 BF16 output block (16-byte stores by half the lanes), and resets the slots it read to 0.
- With 5 splits, split 4 reduces nothing: it stores all 4 groups and exits.

The reduction is spread over the splits (each reloads 3-4 KB per wave instead of 12 KB on one CU), and the store acknowledgement and arrival round trips leave the critical path: a reader sees a peer's data one L2 round trip after it lands. The same distributed reduction with a counter barrier (atomic arrival, returning-atomic polls) is +0.06 to +0.19 vs the m128b final (sw1/sw2), so the gain comes from replacing the counter handshake with data polling.

### `split-k-5`

With a cheap exchange, 5 splits (4 K tiles of 256 per split, grid 240: per XCD 3 weight blocks × 2 token tiles × 5 splits = 30 ≤ 32 CUs) beat 4 splits by 0.14 (the m128b chain measured +0.02 to +0.14 for 5 splits with its last-arrival reduction). FlyDSL's `nb3_sk5` variant is its best on MI350X too (7.75 vs tuned 7.81). On the final tail, 4 splits are +0.19 (sw11, il4 vs il).

### `plain-output-stores`

The BF16 output stores lose `nt` (the m128b final kept `nt`; there it was −0.09 to +0.02). −0.13 here; consistent with round8/s4096b (nt output stores delay the next kernel).

### Small tail steps

`epilogue-addresses-in-prologue`: D offsets computed before the K loop (−0.015). `pipelined-polls` (new): two poll batches in flight, the second issued after `s_sleep 3` (~200 cycles), so a success is seen about half a round trip earlier (−0.03; without the sleep ±0, `s_sleep 6` same as 3).

## Limitations and hazards (with evidence)

1. **No zero codeword.** The stored word is `partial + 1` saturating: only partial bits 0xFFFFFFFF would wrap to 0, and saturation maps it to 0xFFFFFFFF instead (shared with 0xFFFFFFFE; both are NaN, decoded as 0xFFFFFFFE, BF16 NaN either way). A first version stored NOT(partial), where 0xFFFFFFFF encodes to 0 and waiters spin. Evidence (check-chain.json, check-sw5.json, check-sw7.json): NaN-injection builds (split 1 stores partial bits 0xFFFFFFFF in lane 5 of every group it stores): final encoding 0.042 ms per launch, exactly the expected 432 NaN outputs (36 tiles × 4 waves × 3 groups), every other output bitwise equal; NOT encoding: 38 ms per launch (spins to the 200000-poll limit; 4.8 ms at 20000). Real NaN/Inf-producing inputs (weight scales e8m0 0xFF / 0xFE in the first 128 bytes): 4096 NaN outputs, identical over repeated launches, and for the 4-split rows bitwise equal to the m128b final and to FlyDSL. The poll limit (200000) only bounds a pathological wait: on expiry the kernel continues with what it read (wrong result instead of a hang); a production kernel should trap or flag an error there.
2. **Forward progress needs co-residency.** Readers spin on peers, so all splits of a tile must be resident at once. Resources: 140304 B LDS per workgroup (1 workgroup per CU, 160 KB LDS per CU), 256 VGPRs per wave. Grid 240: workgroup w is dispatched to XCD w mod 8, so 30 workgroups per XCD (idle padding workgroups exit at once) ≤ 32 CUs per XCD on MI350X. The same mapping is a correctness requirement: a tile's splits must share an L2 (plain stores are visible through that L2 only; write-through `sc1` partial stores make the kernel +1.18). HW-ID diagnostic (`--hwid`, 8 launches, isolated and back to back, GPU 5; results/hw6-r1.json, check-chain.json): every tile's 5 splits on the same XCC, the 180 working workgroups on 180 distinct CUs, and in every tile all splits started before any split exited. Production must check before selecting this kernel: SPX mode with round-robin XCD dispatch and ≥ 30 available CUs per XCD (no CU masking, no CPX/partition mode with fewer CUs), and either exclusive use of the CUs or co-scheduled kernels that themselves terminate (a waiting workgroup holds its CU until the missing split is dispatched); otherwise fall back to the counter-based kernel.
3. **The flags buffer is shared.** In the `e20e1a01` build the kernel argument points to the per-handle 8 MB synchronizer, shared by all streams that use the handle; the exchange uses 2.9 MB of it (36 tiles × 5 splits × 16 KB at offset 64 KB). Two concurrent launches on different streams with the same handle would collide (the existing Stream-K counters in that build have the same exposure). A newer develop export (round5/rebase) gives Stream-K kernels per-(stream, problem) regions of 8 KB, too small for this exchange. Production needs a zero-invariant region of ≥ 2.9 MB per concurrently running launch (per stream and problem), or stream ordering. An aborted launch leaves the region non-zero (as with Stream-K counters).
4. **Every consumed dword is polled.** The check is the unsigned minimum over all 16 loaded dwords of a lane (4 peer splits × 4 dwords) and `v_cmp` over all 64 lanes; exactly the registers that passed are decoded and summed (with pipelined polls, the passing batch is the one used). No dword is trusted because another one is set, so the 16-byte store does not need to be atomic: each dword goes from 0 to its final value once per launch.

Validation added for this protocol ([patches/paired.py](patches/paired.py)): the flags buffer must be all zero after the launches (checked for every kernel); alternating-input test: consecutive launches alternate between the real and the rolled weight scales (different partials in consecutive launches), outputs must equal the reference kernel's bitwise (4-split rows) or be consistent and strict-pass (5-split rows); NaN-input and NaN-injection tests as above. A build without the slot reset fails the alternating test with 16 different outputs in 16 launches (stale peer data is consumed), so the test detects stale reads. Plus the round-5 checks: strict FP32 probe on all slots (4 check / 72 timing), 20-run determinism, rolled-weight-scale negative control fails, wrong-token-tile build (`pq-neg`) fails (rel L2 1.45), trap-on-fallback builds (`xf-trap`, `pq-trap`) pass.

## Remaining time (final, `pq`)

Diagnostics (wrong results, two paired runs each; sw8, sw9, sw12):

| Variant | µs | Δ vs final |
|---|---:|---:|
| final | 5.52 | |
| end after the last MFMA (no split-K epilogue) | 4.02-4.03 | −1.49 |
| encoded partial stores only, then end | 4.89-4.90 | −0.63 |
| same with write-through (`sc1`) partial stores (no dirty lines at kernel end) | 4.61 | −0.91 |
| partial stores + own-group output, no exchange | 5.00 | −0.52 |
| no slot reset | 5.37 | −0.15 |
| no weight loads | 4.74-4.77 | −0.77 |
| no activation loads | 5.09-5.11 | −0.42 |

So of the 1.49 µs epilogue: partial stores 0.87 (of which ≈ 0.28 is the end-of-kernel write-back of 2.3 MB of dirty partial lines), output 0.11, exchange 0.52 (waiting for the slowest peer, one reload round trip, and ≈ 0.15-0.18 for the slot reset). The loop (4.02) is memory latency (no weight loads −0.77).

Thread trace (per wave, median ns, one shader engine; results/att/pq, wd; FlyDSL from round8/m128b results/att/fly):

| Phase | m128c final | m128b final | FlyDSL tuned |
|---|---:|---:|---:|
| wave start → first load | 138 | 132 | 646 |
| first load → first MFMA | 2194 | 2074 | 2818 |
| first → last MFMA | 849 | 1258 | 1842 |
| last MFMA → wave end | 942 | 734 | 632 |
| last wave end (from first wave start) | 4497 | 5524 | 7142 |

Reducer tail (cycles from the last MFMA, median; results/att/pq/fpoll.txt): first partial store 356, first poll 568, first poll returns 1286 (one round trip ≈ 720 cycles), success 1462 (median 2 batches, max 4), output store 1816, wave end 2278. The store-only split ends at 1084. The per-wave tail is longer than the last-arrival tail because every reducer now waits for its slowest peer, but the tile completes earlier: last wave end −1.03 µs vs the m128b final.

## Tried without gain (paired Δ vs the same kernel without the change)

| Idea | Δ µs | Reason |
|---|---:|---|
| Distributed reduction with a counter barrier (atomic_inc arrival/departure, returning-atomic polls) | +0.06 to +0.19 | the atomic round trip stays and the polls add a second one |
| Counter polls with `sc1` loads | +1.28 | stale reads until write-back (m128b found the same) |
| Single poll batch with `s_sleep 1` between polls | +0.05 | |
| 8-byte output stores in the exchange (vs 16-byte, half the lanes) | +0.06 to +0.08 | |
| `nt` partial stores | +0.09 (with nt output) / ±0.01 (final) | |
| Write-through (`sc1`) partial stores | +1.18 | readers see the data later (it bypasses the shared L2) |
| Reset stores `nt` / `sc1` | +0.03 / +4.4 | |
| Reloads `sc1` / `nt sc0 sc1` (vs `sc0 sc1`) | +0.01 to +0.03 / +0.05 to +0.06 | |
| Output stores before the slot resets | +0.08 | |
| Encoding max(NOT(p), 1) vs p + 1 saturating | ±0.01 | (both have no zero codeword; NOT alone is unsafe, see above) |
| alpha × scales computed in the prologue | +0.01 | |
| Partial groups stored during the last K tile's MFMAs | −0.01 | within noise, not kept |
| BF16 partials (half the exchange volume) | −0.28 | fails the strict probe: 4122 outputs beyond the per-element bound (max 6.1× the bound), rel L2 2.2e-3; FP32 partials are required |

Not tried, with the reason:

- Partials in the LDS of a co-resident workgroup: gfx950 has no access to another workgroup's LDS, and a tile's splits run on different CUs (one workgroup per CU).
- 2-way split with an 8-stage ring: 8 × 33 KB stages exceed 160 KB of LDS; and with the cheap exchange more splits win (5 vs 4: −0.14 / −0.19), so fewer splits go the wrong way.
- More than 5 splits: splits must share an XCD and be co-resident (≤ 32 workgroups per XCD); 36 tiles put ≥ 5 tiles on some XCD, so S ≤ 6, and with 20 K tiles of 256 the S = 6 splits are 4,4,3,3,3,3 K tiles: the longest split is not shorter, with 20% more partial data. Splits across XCDs would need write-through partials (+1.18).
- No-split decomposition (e.g. 32×32 tiles, 144 workgroups): 320 KB of loads per workgroup vs 128 KB now, in a loop that is load-latency bound (no weight loads −0.77).
- Avoiding the slot reset (≈ 0.15): the zero-invariant buffer needs it; a producer-side reset at launch start races with early readers of the same launch, and per-dword epoch tags do not fit in FP32 data.

What is left is the loop's memory latency (first load → first MFMA 2.2 µs per wave, as in m128b) and the cost of writing 2.3 MB of partials plus their end-of-kernel write-back; the epilogue ideas in the brief are all measured above with ≤ 0.03 µs left in the ones that apply.

## Files

- patches/spec128.py: builder (m128c options: `--dred --fpoll --enc --splits 5 --pipe --psleep --edoff --hwid --naninj --noreset --bfp --filv --fdx`); patches/build_chain.sh: chain rows and validation builds; patches/sweep1.sh … sweep12.sh: experiments; patches/paired.py: validation/timing (flags-zero, alternating-input, NaN-input, NaN-injection, HW-ID checks added); patches/att_fpoll.py: exchange tail from the thread trace; patches/gate.py, timed.sh, gated.sh, idle.sh: GPU 5 gate.
- kernels/*/SHA256SUMS and kernels/chain/INPUT_SHA256: kernel hashes and their input (no `.s` committed).
- results/: chain-r1..3 and sweep timing JSONs, check-*.json, hw6-*.json (HW-ID), results/att/{pq,po,wd}/ thread-trace summaries, results/idle/ gate records, results/manifests/.

Timing gate: GPU 5 at 0% busy and baseline 298 MB VRAM before and after every run; `amd-smi process` sampled every 2 s during each run; foreign VRAM or GFX-time growth discards the run. Every run reported here has GATE PASS (foreign contexts 0-1, foreign VRAM 0, foreign GFX growth 0), FlyDSL stayed within 2% of its previous paired median (7.76-7.86). Power ≈ 590 W median (1000 W cap), sclk 2182-2187 MHz median.
