# Measurement method

Dimensions are hipBLASLt descriptors: M is output features, N is tokens and K is reduction. PyTorch computes `Y[N,M] = X[N,K] @ W[M,K].T`.

Each shape's table uses one complete current paired set. The median paired per-order difference supplies every delta; it need not equal the difference between the displayed absolute medians. Spread is the maximum minus minimum paired difference across accepted orders. `results.json` also gives per-order values and sample standard deviations.

A removed row must show no gain larger than its paired spread when added to the selected final. The complete original terminal subsets and cross-tile combinations check interactions. Identical legacy aliases are reported with their actual timing noise and matching executable hashes. Restoration and replacement decisions are explained in `specs/decisions.json`.

Slower chain steps carry `required_by` where later steps depend on them. Small changes within noise stay on the path when the optimization is useful across kernels. No displayed optimization is a report-only fold or a silently combined delta. AIHPBLAS-5998-preshuffle and preshuffle-to-registers are separate built rows.

All accepted sets use full rotation, strict FP32 checks on every slot, 20 determinism repeats and 300 stress launches. Wrong-scale negatives and input head/tail guards are separate checked invocations. The runtime checks exact shared input bytes against FlyDSL and records clocks, power, selected default code-object identity and every assembly source/HSACO hash.

See [REPRODUCE.md](REPRODUCE.md) for environment setup, activity and power gates. See [RESULTS.md](RESULTS.md) for current numbers and the exact prior-final comparisons. This task covers only the three requested shapes.
