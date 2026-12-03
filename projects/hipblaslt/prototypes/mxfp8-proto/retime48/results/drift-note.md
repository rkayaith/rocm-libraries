# M=25600 N=32 K=6144 drift observation

The initial tuned FlyDSL median was 28.060 µs. Four attempts at order 2 were rejected for tuned drift above 2% (medians 27.275, 27.445, 27.428 and 27.489 µs). Order 2 attempt 5 passed at 27.548 µs (1.823% drift); order 3 passed on attempt 3 at 27.253 µs (1.983% drift against the preceding paired median). Foreign VRAM/GFX activity gates passed during these retries. No gate threshold or benchmark warmup was changed.

Per-pass measurements show order-dependent variation; mixed-run clock medians were approximately 2.09–2.14 GHz near the 1000 W cap. The existing telemetry does not resolve each variant’s loaded clock, so it does not establish the cause. Only accepted gated runs enter the table; the paired median delta is -0.305 µs (-0.805 to -0.161). Rejected raw records and sampling evidence remain available.
