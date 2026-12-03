"""diag_empty.py IN.s OUT.s MODE : launch-overhead diagnostics (empty kernels, wrong output).
MODE (comma list):
  e0     s_endpgm as the first instruction at the kernel entry (offset 0)
  e256   s_endpgm at the kernarg-preload entry (offset 0x100; hipBLASLt label_Preload_Offset_Start, or padded for FlyDSL)
  np     no kernarg preload (preload_length 0; user SGPR count reduced by the preload length)
  plN    add an N-dword kernarg preload to a kernel without one (FlyDSL): only the kernarg pointer + N preloaded user SGPRs,
         entry padded to 0x100
"""
import re, sys
src, dst, mode = sys.argv[1:4]
M = mode.split(',')
s = open(src).read()
fly = 'bmm_a8w8_mxscale' in s
if fly:
    lab = re.search(r'^(bmm_a8w8_mxscale\w+):\n', s, re.M)
else:
    lab = re.search(r'^(Cijk_\w+):\n', s, re.M)
assert lab
entry = lab.group(0)
ins = ''
if 'e0' in M:
    ins += '\ts_endpgm\n'
PL = [int(x[2:]) for x in M if x.startswith('pl')]
if PL:
    assert fly
    if 'e0' not in M:
        ins += '\ts_endpgm // non-preload entry (unused)\n'
    ins += '\t.p2align 8\n' + ('\ts_endpgm // preload entry 0x100\n' if 'e256' in M else '')
    for k in ('dispatch_ptr', 'queue_ptr', 'dispatch_id'):  # empty kernel: only the kernarg pointer + preload
        s = re.sub(rf'\.amdhsa_user_sgpr_{k} 1', f'.amdhsa_user_sgpr_{k} 0', s)
    s = re.sub(r'\.amdhsa_user_sgpr_count \d+', f'.amdhsa_user_sgpr_count {2 + PL[0]}', s)
    s = re.sub(r'\.amdhsa_user_sgpr_kernarg_preload_length \d+', f'.amdhsa_user_sgpr_kernarg_preload_length {PL[0]}', s)
elif 'e256' in M:
    assert not fly
    s = s.replace('label_Preload_Offset_Start:\n', 'label_Preload_Offset_Start:\ns_endpgm\n', 1)
if 'np' in M:
    assert not fly
    s = re.sub(r'\.amdhsa_user_sgpr_kernarg_preload_length \d+', '.amdhsa_user_sgpr_kernarg_preload_length 0', s)
    s = re.sub(r'\.amdhsa_user_sgpr_count \d+', '.amdhsa_user_sgpr_count 2', s)
s = s.replace(entry, entry + ins, 1)
open(dst, 'w').write(s)
print(dst, mode)
