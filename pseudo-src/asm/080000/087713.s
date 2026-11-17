push bp, bp to [sp]
sp -= 01
bp = sp + 0001

r4 = 0080
[bp+00] = r4

08771A:
r4 = [bp+00]
cmp r4, 00
jne 8771f
goto 08776d

08771F:
sp -= 01
r3 = 01
r4 = sp + 0001
[r4] = r3
call 08765a ; arbitrary wait
sp += 01

r4 = [bp+04]
r4 &= [bp+00]
cmp r4, 00
je 87737

; enable bit 5 in IOD_Buffer
r3 =
r4 = 00
ds = r4
r4 = ds:[r3]
r4 |= 10
r2 =
r3 = 00
ds = r3
ds:[r2] = r4

jmp 87743

; zero out bit 5 in IOD_Buffer
087737:
r3 =
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 & ffef
r3 = 7879
r4 = 00
ds = r4
ds:[r3] = r2

087743:
sp -= 01
r3 = 01
r4 = sp + 0001
[r4] = r3
call 08765a ; arbitrary wait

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

r3 = 01
r4 = sp + 0001
[r4] = r3
call 08765a ; arbitrary wait
sp += 01

; zero out bit 4 in IOD_Buffer
r3 = 7879
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 & fff7
r3 = 7879
r4 = 00
ds = r4
ds:[r3] = r2

r4 = [bp+00]
r4 = r4 lsr 1
[bp+00] = r4
goto 08771a

; zero out bit 5 in IOD_Dir
08776D:
r3 =
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 & ffef
r3 = 787a
r4 = 00
ds = r4
ds:[r3] = r2

sp -= 01
r3 = 01
r4 = sp + 0001
[r4] = r3
call 08765a ; arbitrary wait
sp += 01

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
[bp+00] = r4

08778F:
r4 = [bp+00]
r4 -= 01
[bp+00] = r4
r4 = [bp+00]
cmp r4, ffff
je 877a0

; check if bit 5 of IOD_Data is unset
r3 = 7878
r4 = 00
ds = r4
r4 = ds:[r3]
r4 &= 10
cmp r4, 00
jne 8779f
jmp 877a0 ; equal to 0, meaning bit 5 = 0

08779F:
jmp 8778f ; not equal to 0, meaning bit 5 = 1

; zero out bit 4 in IOD_Buffer
0877A0:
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

r1 = [bp+00]
sp += 01
pop bp, pc from [sp]
