s_mov_b32 s94, s13 // native remap input
s_mov_b32 s96, 128 // MT0 tiles
s_mov_b32 s97, 2 // MT1 tiles
s_mov_b32 s90, 8
s_mul_i32 s93, s96, s97                            // Compute total number of tiles
/* Start of pair-wise integer division. [s94 / s90, s93 / s90] */
v_mov_b32 v100, s90
v_writelane_b32 v100, s90, 1
v_mov_b32 v102, s94
v_writelane_b32 v102, s93, 1
v_mov_b32 v104, v100
v_mov_b32 v105, v102
v_cvt_f64_u32 v[100:101], v100
v_rcp_f64 v[100:101], v[100:101]
v_cvt_f64_u32 v[102:103], v102
v_mul_f64 v[100:101], v[100:101], v[102:103]
v_cvt_u32_f64 v100, v[100:101]
v_mul_lo_u32 v101, v100, v104
v_sub_u32 v102, v105, v101
v_cmpx_ge_u32 exec, v102, v104
v_add_u32 v100, v100, 1
s_mov_b64 exec, -1                                 // reset mask
v_mul_lo_u32 v101, v100, v104
v_sub_u32 v102, v105, v101
/* Store quotients to [s89, s91] */
v_readlane_b32 s89, v100, 0
v_readlane_b32 s91, v100, 1
/* Store remainders to [s88, s92] */
v_readlane_b32 s88, v102, 0
v_readlane_b32 s92, v102, 1
/* End of pair-wise integer division. [s94 / s90, s93 / s90] */
s_mul_i32 s94, s88, s91
s_cmp_lt_u32 s88, s92
s_cselect_b32 s93, s88, s92
s_add_u32 s94, s94, s93
s_add_u32 s94, s94, s89
