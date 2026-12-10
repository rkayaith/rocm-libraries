# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Shared native hook plumbing and stable emitted-symbol compatibility."""
from . import enabled, variant

def common_has_m25600_n32_output(kernel):
    """Descriptor shape shared by the MT128 ring and early-weight owners."""
    return kernel.get("MxDescriptorM") == 25600 and kernel.get("MxDescriptorN") == 32


def common_symbol_tokens(kernel):
    tokens = [
        ('activation-lookahead', 'MGAL1'),
        ('aligned-scale-reads', 'MGASH1'),
        ('AIHPBLAS-5999-compact-scales', 'MGCS1'),
        ('cross-tile-lds-prefetch', 'MGCTP1'),
        ('entry-fill', 'MGEF1'),
        ('epilogue-trim', 'MGET1'),
        ('k-loop-unroll4', 'MGFU1'),
        ('kernarg-preload-loads', 'MGKPL1'),
        ('lds-ring', 'MGLR1'),
        ('mfma-lds-interleave', 'MGMI1'),
        ('specialized-prologue', 'MGPE1'),
        ('AIHPBLAS-5998-preshuffle', 'MGP1'),
        ('preshuffle-to-registers', 'MGRW1'),
        ('scale-preload', 'MGSP1'),
        ('specialized-epilogue', 'MGSE1'),
        ('specialized-prologue', 'MGSG1'),
        ('prefetch-lookahead', 'MGWW1'),
    ]
    return [token for opt, token in tokens if enabled(kernel, opt) and not (token == 'MGPE1' and variant(kernel, opt) == 'geometry')]

import re
from rocisa.code import RegSet
from rocisa.container import RegisterContainer
from rocisa.instruction import Instruction, SNop

def common_issue_spacing(writer, module):
    symbols = {'sgpr'+n:i for n,i in writer.sgprs.items()}
    symbols['vgprSerial'] = writer.states.startVgprSerial
    out, producers, clock = [], [], 0

    def resolve(value):
        if isinstance(value, int):
            return value
        if not isinstance(value, str):
            return None
        if value in symbols:
            return symbols[value]
        m = re.fullmatch(r'([A-Za-z][A-Za-z0-9_]*)(?:\+(\d+))?', value)
        if m and m[1] in symbols:
            return symbols[m[1]] + int(m[2] or 0)
        try:
            return int(value, 0)
        except ValueError:
            return None

    def regs(value):
        if type(value).__name__.startswith("VCC"):
            return {("s","vcc")}
        if type(value).__name__.startswith("EXEC"):
            return {("exec",0)}
        if not isinstance(value, RegisterContainer):
            return set()
        typ, idx, name = value.regType, value.regIdx, value.regName
        if name is not None:
            name = str(name)
            if name.lower().startswith('exec'):
                return {('exec',0)}
            if name.lower().startswith('vcc'):
                return {('s','vcc')}
            idx = resolve(('sgpr' if typ == 's' else 'vgpr') + name)
            if idx is None:
                return {(typ,name)}
        return {(typ,idx+i) for i in range(value.regNum)}

    items = list(module.flatitems())
    for index, item in enumerate(items):
        if isinstance(item, RegSet):
            value = resolve(item.ref if item.ref is not None else item.value)
            if value is not None:
                symbols[item.name] = value + item.offset
            out.append(item)
            continue
        if not isinstance(item, Instruction):
            out.append(item)
            continue
        kind = type(item).__name__
        valu = kind.startswith('V') or kind.startswith('MXMFMA')
        mfma = 'MFMA' in kind
        salu = kind.startswith('S') and not kind.startswith(('SLoad','SBufferLoad'))
        vmem = kind.startswith(('Buffer','Global','Flat','Scratch'))
        defs = regs(getattr(item,'dst',None))
        uses = set()
        for src in getattr(item,'srcs',()):
            uses.update(regs(src))
        # Memory instructions expose their address operands separately.
        for attr in ('vaddr','saddr','soffset','src','a','b','acc2','mxsa','mxsb'):
            uses.update(regs(getattr(item,attr,None)))
        if kind.lower().startswith('vcmpx'):
            defs.add(('exec',0))
        mubuf = getattr(item,'mubuf',None)
        ldsdma = vmem and bool(getattr(mubuf,'lds',False))
        if ldsdma:
            uses.add(('m',0))
        readlane = kind.startswith(('VReadfirstlane','VReadlane','VWritelane'))
        if vmem and not uses:
            # Memory classes do not expose operands through the Python binding.
            # Conservatively cover a recent VALU-produced scalar address.
            for _, pvalu, _, _, pdefs in producers:
                if pvalu:
                    uses.update((t,i) for t,i in pdefs if t in ('s','m'))
        needed = 0
        for when, pvalu, pmfma, psalu, pdefs in producers:
            distance = clock-when-1
            if ldsdma and psalu and ('m',0) in pdefs:
                needed = max(needed,1-distance)
            if vmem and pvalu and pdefs & uses & {(t,i) for t,i in pdefs if t in ('s','m')}:
                needed = max(needed,5-distance)
            if valu and pvalu and not pmfma:
                if pdefs & uses & {(t,i) for t,i in pdefs if t == 's'}:
                    needed = max(needed,2-distance)
                if readlane:
                    if ('exec',0) in pdefs:
                        needed = max(needed,4-distance)
                    if pdefs & uses & {(t,i) for t,i in pdefs if t == 'v'}:
                        needed = max(needed,1-distance)
                if mfma and pdefs & uses:
                    needed = max(needed,2-distance)
                if kind.startswith('VPermlane') and pdefs & uses:
                    needed = max(needed,2-distance)
        if needed > 0:
            out.append(SNop(waitState=needed-1,comment='gfx950 pilot dependency issue spacing'))
            clock += needed
        out.append(item)
        if defs:
            producers.append((clock,valu,mfma,salu,defs))
        clock += getattr(item,'waitState',0)+1 if isinstance(item,SNop) else 1
        if salu and ('m',0) in defs and (index+1 == len(items) or not isinstance(items[index+1],SNop)):
            # M0 consumers are opaque memory objects; close the producer itself.
            out.append(SNop(waitState=0,comment='gfx950 pilot M0 issue spacing'))
            clock += 1
        producers = [p for p in producers if clock-p[0] <= 6]
    module.setItems(out)

def common_apply_issue_spacing(moduleKernelBody, self):
    from tensilelite.Components.Subtile.mxopt.common import common_issue_spacing
    common_issue_spacing(self, moduleKernelBody.body)
