push bp, bp to [sp]
sp -= 02
bp = sp + 0001

r4 = 00
[bp+00] = r4

; disable bit 5 in IOD_Dir
r3 = 787a
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 & ffef
r3 = 787a
r4 = 00
ds = r4
ds:[r3] = r2

r4 = 00
[bp+01] = r4

877ce:
r4 = [bp+01]
cmp r4, 07
ja 8780a

r4 = [bp+00]
r4 = r4 lsl 1
[bp+00] = r4

; enable bit 4 of IOD_Buffer
r3 = 7879
r4 = 00
ds = r4
r4 = ds:[r3]
r4 |= 08
r2 = 7879
r3 = 00
ds = r3
ds:[r2] = r4

sp -= 01
r3 = 01
r4 = sp + 0001
[r4] = r3
call 08765a ; arbitrary wait
sp += 01

; check bit 5 in IOD_Data
r3 = 7878
r4 = 00
ds = r4
r4 = ds:[r3]
r4 &= 10
cmp r4, 00
je 877f2

r4 = [bp+00]
r4 |= 01
[bp+00] = r4

877f2:
; disable bit 4 in IOD_Buffer
r3 = 7879
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 & fff7
r3 = 7879
r4 = 00
ds = r4
ds:[r3] = r2

sp -= 01
r3 = 01
r4 = sp + 0001
[r4] = r3
call 08765a ; arbitrary wait
sp += 01

r4 = [bp+01]
r4 += 01
[bp+01] = r4
jmp 877ce

8780a:
; enable bit 4 in IOD_Buffer
r3 = 7879
r4 = 00
ds = r4
r4 = ds:[r3]
r4 |= 08
r2 = 7879
r3 = 00
ds = r3
ds:[r2] = r4

r4 = 03e8
[bp+01] = r4

87818:
r4 = [bp+01]
r4 -= 01
[bp+01] = r4
r4 = [bp+01]
cmp r4, ffff
je 87822
jmp 87821
jmp 87822

087821:
jmp 87818

; disable bit 4 in IOD_Buffer
087822:
r3 = 7879
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 & fff7
r3 = 7879
r4 = 00
ds = r4
ds:[r3] = r2

; enable bit 5 in IOD_Dir
r3 = 787a
r4 = 00
ds = r4
r4 = ds:[r3]
r4 |= 10
r2 = 787a
r3 = 00
ds = r3
ds:[r2] = r4

; disable bit 5 in IOD_Buffer
r3 = 7879
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 & ffef
r3 = 7879
r4 = 00
ds = r4
ds:[r3] = r2

sp -= 01
r3 = 01
r4 = sp + 0001
[r4] = r3
call 08765a ; arbitrary wait

r3 = 7879
r4 = 00
ds = r4
r4 = ds:[r3]
r4 |= 08
r2 = 7879
r3 = 00
ds = r3
ds:[r2] = r4

r3 = 01
r4 = sp + 0001
[r4] = r3
call 08765a ; arbitrary wait

r3 = 7879
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 & fff7
r3 = 7879
r4 = 00
ds = r4
ds:[r3] = r2

r3 = 01
r4 = sp + 0001
[r4] = r3
call 08765a ; arbitrary wait
sp += 01

r3 = 7879
r4 = 00
ds = r4
r4 = ds:[r3]
r4 |= 10
r2 = 7879
r3 = 00
ds = r3
ds:[r2] = r4

r1 = [bp+00]
sp += 02
pop bp, pc from [sp]
