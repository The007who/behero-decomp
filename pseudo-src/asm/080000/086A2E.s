; summary:
; disable bit 9 in IOB_Dir
; disable bit 9 in IOB_Attrib
; enable bit 9 in IOB_Data
; enable bit 8 in IOB_Dir
; enable bit 8 in IOB_Attrib
; enable bit 8 in IOB_Data
; disable bit 1 in MINT_Ctrl
; disable bit 5 in MINT_Ctrl
; 42a78 =
; 42a00 = 0
push bp, bp to [sp]
bp = sp + 0001

r3 = 786a ; IOB_Dir
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 & feff
r3 = 786a
r4 = 00
ds = r4
ds:[r3] = r2 ; disable bit 9 in IOB_Dir

r3 = 786b ; IOB_Attrib
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 & feff
r3 = 786b
r4 = 00
ds = r4
ds:[r3] = r2 ; disable bit 9 in IOB_Attrib

r3 = 7868 ; IOB_Data
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 | 0100
r3 = 7868
r4 = 00
ds = r4
ds:[r3] = r2 ; enable bit 9 in IOB_Data

r3 = 786a ; IOB_Dir
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 | 0080
r3 = 786a
r4 = 00
ds = r4
ds:[r3] = r2 ; enable bit 8 in IOB_Dir

r3 = 786b ; IOB_Attrib
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 | 0080
r3 = 786b
r4 = 00
ds = r4
ds:[r3] = r2 ; enable bit 8 in IOB_Attrib

r3 = 7868 ; IOB_Data
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 | 0080
r3 = 7868
r4 = 00
ds = r4
ds:[r3] = r2 ; enable bit 8 in IOB_Data

r3 = 78a8 ; MINT_Ctrl
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 & fffe
r3 = 78a8
r4 = 00
ds = r4
ds:[r3] = r2 ; disable bit 1 in MINT_Ctrl

r3 = 78a8 ; MINT_Ctrl
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 & ffef
r3 = 78a8
r4 = 00
ds = r4
ds:[r3] = r2 ; disable bit 5 in MINT_Ctrl

r3 =- 02 ;
ds = 04
r4 = 2a78
ds:[r4] = r3 ; 42a78 =
r3 = 00
ds = 04
r4 = 2a00
ds:[r4] = r3 ; 42a00 = 0

r1 = 00
pop bp, pc from [sp]
