# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Extract the compiled FlyDSL comparator and static instruction/resource evidence."""
from pathlib import Path
import zlib,pickletools,subprocess as sp,json,sys,collections,re,hashlib
sys.path.insert(0,'patches');import hazscan
W=Path('/workspace');D=W/'kernels/disassembly';D.mkdir(parents=True,exist_ok=True)
def decode_mlir(v):
 out=bytearray();i=0
 while i<len(v):
  if v[i]=='\\':
   if i+2<len(v) and all(c in '0123456789abcdefABCDEF' for c in v[i+1:i+3]): out.append(int(v[i+1:i+3],16));i+=3
   else: out.append(ord(v[i+1]));i+=2
  else: out.append(ord(v[i]));i+=1
 return bytes(out)
for p in Path('/venv/cache/flydsl').rglob('*.pkl'):
 for op,arg,pos in pickletools.genops(p.read_bytes()):
  if not isinstance(arg,bytes) or not arg.startswith(b'x\x9c'):continue
  ir=zlib.decompress(arg);text=ir.decode()
  if 'mxfp8_8w_256x256x128' not in text or 'k6144' not in text:continue
  (D/'flydsl.mlir').write_bytes(ir)
  for v in re.findall(r'"((?:[^"\\]|\\.)*)"',text):
   if not v.startswith(r'\7FELF') and not v.startswith(r'\7fELF'):continue
   data=decode_mlir(v);assert data.startswith(b'\x7fELF');(D/'flydsl.elf').write_bytes(data)
   (D/'flydsl-origin.json').write_text(json.dumps(dict(cache=str(p),sha256=hashlib.sha256(data).hexdigest(),pickle_opcode=op.name),indent=2));print('FOUND_ELF',len(data),flush=True)
sources={'four_wave_final':W/'kernels/four-wave-final.s'}
for name in ['mfma-lds-interleave','coalesced-lds-reuse','cross-tile-lds-prefetch','k-loop-unroll4']:
 sources[name.replace('-','_')]=W/f'kernels/{name}.s'
if (D/'flydsl.elf').exists():sources['FlyDSL']=D/'flydsl.elf'
sources['eight_vgpr']=W/'kernels/vgpr-accum-fixed.s'
sources['four_full_unroll']=W/'kernels/four-full-unroll-fixed.s'
rows=[]
for name,p in sources.items():
 dis=hazscan.disassemble(p);out=D/(name+'.disasm');out.write_text(dis);ins,lab=hazscan.parse(dis);counts=collections.Counter(x['op'] for x in ins)
 # These are emitted static instructions, not dynamic execution counts.
 r=dict(name=name,source=str(p),source_sha256=hashlib.sha256(p.read_bytes()).hexdigest(),static_instructions=len(ins),counts=dict(counts),disassembly=str(out),mfma=sum(v for k,v in counts.items() if k.startswith('v_mfma')),barriers=counts['s_barrier'],waits=counts['s_waitcnt'],vmem=sum(v for k,v in counts.items() if k.startswith('buffer_load')),lds_reads=sum(v for k,v in counts.items() if k.startswith('ds_read')))
 if p.suffix=='.s':
  s=p.read_text();r['resources']={k:int(re.search(r'\.amdhsa_'+k+r'\s+(\d+)',s).group(1)) for k in ['next_free_vgpr','accum_offset','next_free_sgpr','group_segment_fixed_size']}
 else:
  meta=sp.check_output(['/opt/rocm/llvm/bin/llvm-readelf','--notes',str(p)],text=True);(D/(name+'.metadata.txt')).write_text(meta)
 rows.append(r)
(W/'results/static-counts.json').write_text(json.dumps(rows,indent=2)+'\n');print('STATIC_DONE',len(rows))
