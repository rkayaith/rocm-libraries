"""tstamp_asm.py IN.s OUT.s {ours|fly} : diagnostic per-workgroup timeline records (wrong output).

At the first instruction the wave reads s_memrealtime (100 MHz global clock); after its last result store it waits
vmcnt(0), reads s_memrealtime again plus HW_ID and XCC_ID, and lane 0 writes {start lo, start hi, end lo, end hi,
hw_id, xcc_id} (24 bytes) at output byte offset 32 * (16-row tile index) (token 0, its own 16 weight rows: no other
workgroup writes there).
ours: fast.py waves=1 kernels (record over the token-0 bytes of the WG's own rows; s96-s99, v120-v127 free).
fly:  FlyDSL t32x16 w1x1 assembly (D = s[12:13], row offset s8 = 16 * bid_y at the end; s96-s101 free; VGPR budget
      raised to 128 for v120-v127).
"""
import re, sys
src, dst, kind = sys.argv[1:4]
s = open(src).read()


def tail(addr_lines):
    return ['s_waitcnt vmcnt(0) // tstamp: result stores done', 's_memrealtime s[98:99]',
            's_getreg_b32 s94, hwreg(HW_REG_HW_ID)', 's_getreg_b32 s95, hwreg(HW_REG_XCC_ID)',
            's_waitcnt lgkmcnt(0)', 'v_mov_b32 v120, s96', 'v_mov_b32 v121, s97', 'v_mov_b32 v122, s98',
            'v_mov_b32 v123, s99', 'v_mov_b32 v124, s94', 'v_mov_b32 v125, s95'] + addr_lines + \
           ['s_mov_b64 exec, 1', 'global_store_dwordx4 v[126:127], v[120:123], off',
            'global_store_dwordx2 v[126:127], v[124:125], off offset:16', 's_waitcnt vmcnt(0)', 's_endpgm']


if kind == 'ours7':  # ours6 + stamp when weight tile 0 alone has landed (vmcnt = loads issued after it)
    i0 = s.index('/* weights K tile 0 ->')
    i1 = s.index('// weights + B/scales of K tile 0')
    seg = s[i0:i1].split('\n')
    after, seen = 0, 0
    for l in seg:
        if l.startswith('buffer_load'):
            seen += 1
            if seen > 4:
                after += 1
    j = s.rindex('\n', 0, i1)
    s = s[:j + 1] + f's_waitcnt vmcnt({after}) // tstamp: weight tile 0 only\ns_memrealtime s[8:9] // tstamp\n' + s[j + 1:]
    kind = 'ours6'
    EXTRA7 = True
else:
    EXTRA7 = False
EXTRA = []
if kind == 'flyw2':  # FlyDSL t32x32x512_w1x2_*_bd2 (2 waves, grid (1,160,1)): records like ours (record = 2*wg_y + wave),
    # phases = [weight tile 0 (256 K) landed, weight tiles 0-1 (first 512-K tile) landed, all of K tile 0 landed, end lo]
    L = s.split('\n')
    i0 = next(i for i, l in enumerate(L) if l.startswith('bmm_a8w8_mxscale') and l.endswith(':'))
    L[i0 + 1:i0 + 1] = ['\ts_memrealtime s[96:97] // tstamp start', '\ts_lshl_b32 s98, s9, 1', '\tv_readfirstlane_b32 s99, v0',
                        '\ts_lshr_b32 s99, s99, 6', '\ts_add_u32 s98, s98, s99', '\ts_lshl_b32 s98, s98, 5', '\tv_mov_b32 v207, s98 // record offset']
    loads = [i for i, l in enumerate(L) if 'buffer_load' in l]
    w = next(i for i, l in enumerate(L) if l.strip().startswith('s_waitcnt vmcnt') and i > loads[0])  # first data wait
    issued = [i for i in loads if i < w]
    after_a0 = len(issued) - 4
    after_a01 = len(issued) - 8
    L[w + 1:w + 1] = ['\ts_memrealtime s[100:101] // tstamp all of K tile 0', '\ts_waitcnt lgkmcnt(0)']
    L[w:w] = [f'\ts_waitcnt vmcnt({after_a0}) // tstamp weight tile 0', '\ts_memrealtime s[98:99]', '\ts_waitcnt lgkmcnt(0)',
              f'\ts_waitcnt vmcnt({after_a01}) // tstamp weight tiles 0-1', '\ts_memrealtime s[100:101]', '\ts_waitcnt lgkmcnt(0)',
              '\ts_mov_b32 s99, s100']
    s = '\n'.join(L)
    k = s.rindex('s_endpgm', 0, s.index('.Lfunc_end'))
    tail = ['s_waitcnt vmcnt(0) // tstamp', 'v_mov_b32 v0, s96', 'v_mov_b32 v1, s97', 'v_mov_b32 v8, s98', 'v_mov_b32 v9, s99',
            'v_mov_b32 v10, s100', 's_memrealtime s[96:97]',
            's_getreg_b32 s98, hwreg(HW_REG_HW_ID)', 's_getreg_b32 s99, hwreg(HW_REG_XCC_ID)', 's_waitcnt lgkmcnt(0)',
            'v_mov_b32 v2, s96', 'v_mov_b32 v3, s97', 'v_mov_b32 v4, s98', 'v_mov_b32 v5, s99',
            'v_mov_b32 v6, s12', 'v_mov_b32 v7, s13', 'v_add_co_u32 v6, vcc, v6, v207', 'v_addc_co_u32 v7, vcc, 0, v7, vcc',
            's_mov_b64 exec, 1', 'global_store_dwordx4 v[6:7], v[0:3], off', 'global_store_dwordx2 v[6:7], v[4:5], off offset:16',
            'v_mov_b32 v0, v8', 'v_mov_b32 v1, v9', 'v_mov_b32 v2, v10', 'v_mov_b32 v3, s96',
            'v_add_co_u32 v6, vcc, 0x2800, v6 // token 1 (2*M bytes)', 'v_addc_co_u32 v7, vcc, 0, v7, vcc',
            'global_store_dwordx4 v[6:7], v[0:3], off', 's_waitcnt vmcnt(0)', 's_endpgm']
    s = s[:k] + '\n\t'.join(tail) + s[k + len('s_endpgm'):]
    s = re.sub(r'\.amdhsa_next_free_sgpr \d+', '.amdhsa_next_free_sgpr 102', s)
    s = re.sub(r'(\.sgpr_count:\s+)\d+', r'\g<1>102', s)
    s = re.sub(r'(\.vgpr_count:\s+)\d+', r'\g<1>208', s)
    open(dst, 'w').write(s)
    print(dst, 'loads before first wait', len(issued))
    raise SystemExit
if kind == 'ours8':  # fast.py stamp=1 build: slots = weight tile 0, all of tile 0, scale panels, activation tile 0
    i = s.index('// weights + B/scales of K tile 0')
    j = s.index('\n', i)
    s = s[:j + 1] + 's_memrealtime s[2:3] // tstamp\n' + s[j + 1:]
    kind = 'ours'
    EXTRA = ['v_mov_b32 v112, s10', 'v_mov_b32 v113, s2', 'v_mov_b32 v114, s4', 'v_mov_b32 v115, s6']
elif kind == 'ours6':  # + phase stamps (low dwords) at token-1 bytes: kernarg wait, tile 0 data, tile 4 data, last MFMA
    marks = [('s_waitcnt lgkmcnt(0) // kernargs', 's[10:11]'),
             ('// weights + B/scales of K tile 0', 's[2:3]'),
             ('// weights + B/scales of K tile 4', 's[4:5]')]
    for pat, reg in marks:
        i = s.index(pat)
        j = s.index('\n', i)
        s = s[:j + 1] + f's_memrealtime {reg} // tstamp\n' + s[j + 1:]
    i = s.index('v_cvt_pk_bf16_f32 v32')
    s = s[:i] + 's_memrealtime s[6:7] // tstamp last MFMA (+nops)\n' + s[i:]
    kind = 'ours'
    EXTRA = ['v_mov_b32 v112, s10', 'v_mov_b32 v113, s2', 'v_mov_b32 v114, s4', 'v_mov_b32 v115, s6']
    if EXTRA7:  # replace the kernarg-wait stamp slot by the weight-tile-0 stamp
        EXTRA[0] = 'v_mov_b32 v112, s8'
if kind == 'ours':
    head = '/* ===== m4096n128 fast path:'
    i = s.index(head)
    j = s.index('\n', i)
    s = s[:j + 1] + 's_memrealtime s[96:97] // tstamp start\n' + s[j + 1:]
    k = s.index('s_endpgm', max(s.find('tokens 16-31', j), s.find('whole 32-byte token rows', j)))
    assert 'tokens 16-31' in s[k - 200:k] or 'whole 32-byte token rows' in s[k - 200:k], s[k - 200:k]
    # record index = 16-row block = 2*wg + wave (2 waves; s93 = 1024*wave) or wg (1 wave; s93 = 0)
    two = 'waves=2' in s[i:j]
    addr = ['s_mul_i32 s94, s13, 64' if two else 's_mul_i32 s94, s13, 32', 's_lshr_b32 s95, s93, 5', 's_add_u32 s94, s94, s95',
            's_add_u32 s98, s48, s94', 's_addc_u32 s99, s49, 0', 'v_mov_b32 v126, s98', 'v_mov_b32 v127, s99']
    t = tail(addr)
    if EXTRA:
        t = t[:-2] + EXTRA + ['s_add_u32 s98, s98, 10240 // token 1 (2*M bytes)', 's_addc_u32 s99, s99, 0', 'v_mov_b32 v126, s98',
                              'v_mov_b32 v127, s99', 'global_store_dwordx4 v[126:127], v[112:115], off'] + t[-2:]
    s = s[:k] + '\n'.join(t) + '\n// tstamp end' + s[k + len('s_endpgm'):]
else:
    lab = re.search(r'^(bmm_a8w8_mxscale\w+):\n', s, re.M)
    s = s.replace(lab.group(0), lab.group(0) + '\ts_memrealtime s[96:97] // tstamp start\n', 1)
    k = s.rindex('s_endpgm', 0, s.index('.Lfunc_end'))
    addr = ['s_lshl_b32 s100, s8, 1', 's_add_u32 s100, s12, s100', 's_addc_u32 s101, s13, 0',
            'v_mov_b32 v126, s100', 'v_mov_b32 v127, s101']
    s = s[:k] + '\n\t'.join(tail(addr)) + s[k + len('s_endpgm'):]
    s = re.sub(r'\.amdhsa_accum_offset \d+', '.amdhsa_accum_offset 128', s)
    s = re.sub(r'\.amdhsa_next_free_vgpr \d+', '.amdhsa_next_free_vgpr 128', s)
    s = re.sub(r'(\.vgpr_count:\s+)\d+', r'\g<1>128', s)
open(dst, 'w').write(s)
print(dst)
