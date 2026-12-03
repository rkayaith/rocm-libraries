# MXFP8 optimization prototypes

Linear prototype collection based on ROCm develop `e20e1a01de21200e6f926f13deddd8243dcd2d6c`. Each optimization has a separate commit and focused commands; the case-study harnesses assemble the existing scripts without changing their algorithms.

- [mx-scale-probe](mx-scale-probe/README.md)
- [tuned-kernels](tuned-kernels/README.md)
- [streamk-grid](streamk-grid/README.md)
- [streamk-min-iters](streamk-min-iters/README.md)
- [last-arrival-splitk](last-arrival-splitk/README.md)
- [partial-exchange](partial-exchange/README.md)
- [xcd-grouping](xcd-grouping/README.md)
- [fast-prologue](fast-prologue/README.md)
- [deeper-pipeline](deeper-pipeline/README.md)
- [lean-epilogue](lean-epilogue/README.md)
- [AIHPBLAS-5998-preshuffle](AIHPBLAS-5998-preshuffle/README.md)
- [AIHPBLAS-5999-compact-scales](AIHPBLAS-5999-compact-scales/README.md)
- [geko-mx](geko-mx/README.md)
- [rocroller-swizzle](rocroller-swizzle/README.md)
- [asmlab](asmlab/README.md)
- [m32](m32/README.md)
- [m128](m128/README.md)
- [m512](m512/README.md)
- [s25600](s25600/README.md)
- [n2048](n2048/README.md)
- [s4096](s4096/README.md)

The generator PGR3 experiment is still incorrect. Use [asmlab](asmlab/README.md) for dependencies and capture/replay setup.
