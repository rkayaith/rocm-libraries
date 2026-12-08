# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Archive complete selected ATT traces and decoded waves with their referenced code objects.

rocprofv3 also dumps every loaded code object, including large unprofiled torch/hipBLASLt libraries. Those objects are not referenced by any selected trace's code book. Preserve their identities in the archive manifest and retain their original remote files, while delivering the selected code objects and all raw ATT, metadata, databases and decoded wave data.
"""
from pathlib import Path
import json,re,hashlib,tarfile,sys
w=Path(__file__).resolve().parents[1];root=w/sys.argv[1];out=w/sys.argv[2];out.parent.mkdir(parents=True,exist_ok=True);ids=set();books=[]
for p in sorted(root.glob('ui_output*/code.json')):
 d=json.loads(p.read_text());assert d['header'].split(',')[4].strip()=='Codeobj';ids.update(int(r[4]) for r in d['code']);books.append(str(p.relative_to(root)))
assert len(books)==3,(root,books)
known={};omitted=[];selected=[]
for p in sorted(root.rglob('*')):
 if not p.is_file():continue
 m=re.search(r'_code_object_id_(\d+)\.out$',p.name)
 if m:
  k=int(m[1]);known[k]=p;row=dict(path=str(p.relative_to(root)),id=k,bytes=p.stat().st_size,sha256=hashlib.sha256(p.read_bytes()).hexdigest());(selected if k in ids else omitted).append(row)
assert ids<=set(known),(ids,known.keys());att=[str(p.relative_to(root)) for p in sorted(root.rglob('*.att'))];assert len(att)==3,att
manifest=dict(selected_trace_count=3,code_books=books,raw_att=att,selected_code_objects=selected,omitted_unprofiled_code_objects=omitted,note=__doc__)
manifest_path=out.with_name(out.name.removesuffix('.tar.gz')+'-manifest.json');manifest_path.write_text(json.dumps(manifest,indent=2)+'\n')
def filt(info):
 m=re.search(r'_code_object_id_(\d+)\.out$',info.name)
 return None if m and int(m[1]) not in ids else info
part=out.with_name(out.name+'.partial')
with tarfile.open(part,'w:gz',compresslevel=6) as t:t.add(root,arcname=root.name,filter=filt);t.add(manifest_path,arcname=root.name+'/ARCHIVE-MANIFEST.json')
part.replace(out)
with tarfile.open(out) as t:
 names=set(t.getnames());assert all(root.name+'/'+p in names for p in att+books);assert all(root.name+'/'+p['path'] in names for p in selected)
print('ATT_ARCHIVE',out.name,out.stat().st_size,'selected COs',sorted(ids),'omitted',len(omitted),flush=True)
