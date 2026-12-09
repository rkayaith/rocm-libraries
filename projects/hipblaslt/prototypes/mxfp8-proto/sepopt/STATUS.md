# sepopt status

2026-12-09: Read sepopt-BRIEF.md, s4common.md, coordinator and fix rules. Preparing independent resources for GPUs 5/6/7 until 23:15Z. SSH authenticated; all three authorized GPUs idle at initial rocm-smi probe. Splitting six chains with final-source parity gates. No report edits.

2026-12-09: Independent installations and shim builds passed on all three owned containers. All 100 sources regenerate byte-identically. Six new sources scan clean (preload entry sources require recorded padding); exact wide-store re-emission matches the existing wide child byte for byte. All chains are running complete validation and paired sets; large shape started on GPU5 first.

2026-12-09: First complete small-chain sets accepted, and first large sustained order accepted. Contract audit confirms the preload entry issues zero early weight tiles before the dedicated load step (which issues three), the wide child regenerates exactly from the lean emitter, and the full-unroll/coalesced staging prerequisites expose their own executable rows. Nine unchanged-chain loss/base annotations cover seven chains, including both MT16 paths with no beyond-noise losses.

2026-12-09: GPU6 completed both three-order sets, archived fresh default disassemblies and stopped its owned container. GPU7 completed both short-K sets; N=2048 triggered the 1330 W rule and is repeating all rows with sustained windows. GPU5 has accepted three of six sustained orders. Four inherited generated hazard scans have exact source/hash/count parity with the parent study’s accepted shipped patterns.
