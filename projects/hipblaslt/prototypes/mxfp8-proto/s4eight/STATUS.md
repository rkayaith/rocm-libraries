# s4eight status

2026-12-08T18:02Z: Read brief, common rules, coordinator, fixlist and skills. Preparing GPU-free ports and separate owned resources on physical GPU 6. No GPU work begun.

Conductor active user reservations returned a complete empty set. MCP inline query failed argument validation; using direct conduct fallback. Checking the assigned host pool and overlap before SSH.
Measured s4eight-large: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.
Measured s4eight-small: 3 gated paired orders, full rotation, strict/determinism/stress/negative/head-tail validation; 3 s sustained.
2026-12-08 18:36Z: follow-up full-unroll and VGPR accumulator prototypes passed tail strict FP32/determinism/300 stress; single-buffer residency prototypes rejected with relL2 0.705 (generator emits double-buffer direct-to-LDS despite nominal single-buffer). Isolating valid candidates for complete guarded validation and paired sustained timing.

2026-12-08T19:15Z: Both requested shapes and all profiling-guided follow-ups accepted. Quarter tile reduces LDS and combined registers and reaches two actual waves/SIMD (mean 1.977), but remains around 1250 µs with MfmaUtil 47.589% versus FlyDSL 65.691%; operand issue dominates 41–44% of wave time. Four-wave retained final remains fastest. Completing immutable source/evidence links and delivery; deeper register lookahead and store/epilogue overlap remain unimplemented.
