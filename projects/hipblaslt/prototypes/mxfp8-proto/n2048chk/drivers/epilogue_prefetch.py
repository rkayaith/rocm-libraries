# Copyright Advanced Micro Devices, Inc., or its affiliates.
# SPDX-License-Identifier: MIT
"""Overlap raw-ABI epilogue argument reads with the penultimate K tile."""
import re
def prefetch(s):
 a=s.index('/* PLSKEEP restore raw launch state;')
 b=s.index('s_waitcnt lgkmcnt(0)',a)
 loads=s[a:b]
 assert len(re.findall(r'^s_load_',loads,re.M))==5
 # All B refills end at tile15, and all W refills at tile17. Tile18 uses
 # registers/LDS only. Argument destinations s16:55/s80:88 are then dead.
 s=s[:a]+'/* Epilogue arguments prefetched before K tile18. */\n'+s[b:]
 p=s.index('/* K tile 18 */')
 assert not re.search(r'^buffer_load',s[p:s.index('/* K tile 19 */')],re.M)
 return s[:p]+loads+s[p:]
