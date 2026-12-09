s_mov_b32 s94, s13 // native remap input
s_mov_b32 s96, 128 // MT0 tiles
s_mov_b32 s97, 2 // MT1 tiles
s_mov_b32 s90, 8
s_mul_i32 s93, s96, s97                            // Compute total number of tiles
s_lshr_b32 s89, s94, 3                             // native XCC constant divisor
s_and_b32 s88, s94, 7                              // native XCC remainder
s_lshr_b32 s91, s93, 3                             // native XCC constant divisor
s_and_b32 s92, s93, 7                              // native XCC remainder
s_mul_i32 s94, s88, s91
s_cmp_lt_u32 s88, s92
s_cselect_b32 s93, s88, s92
s_add_u32 s94, s94, s93
s_add_u32 s94, s94, s89
