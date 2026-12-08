# Attribution and dependencies

All dimensions here are hipBLASLt descriptor dimensions: M is output features, N is tokens and K is input features. PyTorch computes Y[N,M] = X[N,K] @ W[M,K].T. The tables report conditional, adjacent-chain effects of concrete assembly edits; their values depend on the stated ordering and prerequisite schedules.

<a id="attribution-priority"></a>

## M=4096 N=128 K=1280 and M=5120 N=32 K=2048

The frozen bundled children contain direct register weight loads, a launch-specialized prologue, a fully unrolled K body, three-tile weight lookahead, a whole-K activation/scale LDS fill and a direct BF16 epilogue. The seven replacement rows expose those changes individually, with an explicit direct-register schedule prerequisite. The prerequisite gathers row-major weights into the correct MFMA registers, retains a rolled K loop, the generated prologue and the stock epilogue. It includes the operand/schedule adapter needed to compare these implementations, so its Δ is the cost of that concrete prerequisite rather than a pure instruction-substitution estimate.

The generic-prologue prerequisite reuses the arguments that the generated prologue already loaded; it does not reload those argument panels. Register adapters connect the generated and custom allocations. The specialized-prologue row removes the generated processing and this adapter. The stock-epilogue adapter restores generated tile and whole-K completion state before entering the original epilogue. These adapters are visible in the committed diffs and are part of their rows' conditional costs.

Whole-K unrolling uses distinct operand stages/registers and removes the barrier needed before reusing the rolled loop's single LDS stage. The next row replaces raw weight gathers with coalesced COL16_4R16 loads while keeping one-tile lookahead. Three-tile weight lookahead follows as its own row. The LDS fill then moves every activation/scale tile before the first MFMA; this is a whole-K staging schedule, despite the historical “lds-ring” label. The lean-epilogue row ends at the exact original bundled source bytes. All original descendants and the original final kernel remain unchanged.

The old bundled “lds-read-prefetch” description is inaccurate: alternating register buffers still load and wait for each tile's LDS data before that tile's own MFMAs. There is no next-tile LDS-read overlap across MFMAs in these two bundled children, so no separate value can be assigned to that claim. Actual later LDS/MFMA interleaving and cross-tile LDS prefetch remain their own measured descendant rows. “Prologue-trim” in the original bundle names the same generated-prologue removal as “specialized-prologue”; it is not a second independent edit.

<a id="attribution-split-k"></a>

## M=1152 N=32 K=5120 and M=1792 N=32 K=5120

The early-partial-store split retains the original serial peer reload path; the following parallel-reload row is byte-identical to the old combined child. The specialized bundle also changes the K schedule and reduction entry. Its prerequisite retains the parent's prologue/offset setup, introduces the child's fixed five-tile body and reduction arithmetic, retains epilogue-domain guards and computes reduction/output addresses after the MFMAs. Specialized-prologue replaces the parent's setup with the child's launch/tile/split setup. Direct-epilogue-entry then hoists the reduction/store addresses into that prologue and removes the repeated epilogue guards, reaching the exact original specialized child.

The final reduction bundle separates padded tile mapping, partial-store scope, staged packed sums, scale panels, compact LDS layout and five-way split-K where applicable. M=1152 needs padding first: its 36 row tiles give 18 workgroups per XCD in the unpadded four-way mapping, so some tiles' four splits span XCDs. Plain partial stores plus device-scope arrival fail correctness/determinism there. Padding to 40 row tiles gives 20 workgroups per XCD and keeps every tile's splits together; all accepted scope intermediates use this prerequisite. The failed unpadded scope experiments are excluded from all timing tables. M=1792 already has 28 workgroups per XCD, a multiple of four, so its scope step does not require extra row tiles. Its final padded-map arithmetic still has a separate row even though its 56 row tiles require no numerical padding.

Scale-preload first loads whole-split scale panels while retaining the original LDS pitch. Compact LDS is a separate prerequisite. M=1152 then changes to five splits, four 256-K tiles per split, grid 200, and the corresponding initial fill order. M=1792 retains four splits. The old M=1792 combined description also claimed an output-store hint change that is absent from this bundle: the exact child uses plain partial stores, while the following original output-store-hint row changes partials to non-temporal. The actual edits, rather than that old label, determine the attribution.

<a id="attribution-short-k"></a>

## M=4096 N=32 K=1280 and M=8192 N=32 K=1280

The preshuffle-to-registers intermediate retains generated prologue/epilogue processing and the child's fixed five-tile, three-weight-tile-ahead schedule, but issues each activation/scale tile just before its own barrier/read. The LDS-ring row moves all five fills into distinct LDS stages before MFMAs and reaches the exact original DTV child. The first row includes the fixed schedule needed for the direct-register implementation; the second measures the change in activation/scale staging, including the waits required by that global-load ordering. All later source bytes and the final remain unchanged.

<a id="attribution-large-m"></a>

## M=25600 N=32 K=6144

Specialized-prologue uses the original child's closed-form setup after early weights, restores the generated whole-tile/argument state and retains the parent's late epilogue argument loads and guards. Direct-epilogue-entry removes those loads, guards and their state adapter, reaching the exact original specialized child. The original load-spread descendant remains the final.
