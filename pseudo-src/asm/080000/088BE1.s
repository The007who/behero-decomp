push bp, bp to [sp]
sp -= 09
bp = sp + 0001

r4 = 00
[bp+00] = r4
r4 = 00
[bp+01] = r4

sp -= 01
r3 = 00
r4 = sp + 0001
[r4] = r3
call 0878c1 ; param: 0
sp += 01

cmp r1, 2a
je 88bf6
r1 = 00
sp += 09
pop bp, pc from [sp]

088BF6:
sp -= 01
r3 = 01
r4 = sp + 0001
[r4] = r3
call 0878c1 ; param: 1
sp += 01

cmp r1, 2a
je 88c03
r1 = 00
sp += 09
pop bp, pc from [sp]

088C03:
sp -= 01
r3 = 02
r4 = sp + 0001
[r4] = r3
call 0878c1 ; param: 2
sp += 01

ds = 04
r4 = 6c03
ds:[r4] = r1
r4 = -4555
[bp+01] = r4

ds = 04
r4 = 6c03
r3 = ds:[r4]

ds = 04
r4 = 6c02
r4 = ds:[r4]
r4 = r4 lsl 1
r4 += 04
MR = r3*r4, uu
r4 = r3
r4 += 03
[bp+00] = r4

ds = 04
r4 = 6c00
r3 = ds:[r4++]
r4 = ds:[r4]
[bp+02] = r3
[bp+03] = r4
r4 = 00
[bp+04] = r4

088C29:
r3 = [bp+04]
ds = 04
r4 = 6c02
r4 = ds:[r4]
cmp r3, r4
jae 88c5f

r3 = [bp+00]
r4 = r3 + 0001
[bp+00] = r4
sp -= 01
r4 = sp + 0001
[r4] = r3
call 0878c1
[bp+05] = r1

r3 = [bp+00]
r4 = r3 + 0001
[bp+00] = r4
r4 = sp + 0001
[r4] = r3
call 0878c1
sp += 01

[bp+06] = r1
r4 = [bp+06]
r4 = r4 lsl 4
r4 = r4 lsl 4
r4 |= [bp+05]
[bp+07] = r4
r3 = [bp+02]
r4 = [bp+03]
r2 = [bp+07]
ds = r4
ds:[r3] = r2
r3 += 01
r4 += 00, carry
[bp+02] = r3
[bp+03] = r4
r3 = [bp+01]
r4 = 0d
MR = r3*r4, uu
r4 = r3
r4 += [bp+07]
r4 += 0d
[bp+01] = r4
r4 = [bp+04]
r4 += 01
[bp+04] = r4
jmp 88c29

088C5F:
r3 = [bp+00]
r4 = r3 + 0001
[bp+00] = r4
sp -= 01
r4 = sp + 0001
[r4] = r3
call 0878c1
[bp+08] = r1

r3 = [bp+00]
r4 = r3 + 0001
[bp+00] = r4
r4 = sp + 0001
[r4] = r3
call 0878c1
sp += 01

r4 = r1 lsl 4
r4 = r4 lsl 4
r4 |= [bp+08]
[bp+08] = r4
r3 = [bp+01]
r4 = [bp+08]
cmp r3, r4
jne 88c7f
r1 = 01
sp += 09
pop bp, pc from [sp]

088C7F:
r4 = 01
ds = 04
r3 = 6c03
r4 -= ds:[r3]
ds = 04
r3 = 6c03
ds:[r3] = r4
r4 = -4555
[bp+01] = r4
ds = 04
r4 = 6c03
r3 = ds:[r4]
ds = 04
r4 = 6c02
r4 = ds:[r4]
r4 = r4 lsl 1
r4 += 04
MR = r3*r4, uu
r4 = r3
r4 += 03
[bp+00] = r4
ds = 04
r4 = 6c00
r3 = ds:[r4++]
r4 = ds:[r4]
[bp+02] = r3
[bp+03] = r4
r4 = 00
[bp+04] = r4

088CA2:
r3 = [bp+04]
ds = 04
r4 = 6c02
r4 = ds:[r4]
cmp r3, r4
jae 88cd8

r3 = [bp+00]
r4 = r3 + 0001
[bp+00] = r4
sp -= 01
r4 = sp + 0001
[r4] = r3
call 0878c1
[bp+05] = r1

r3 = [bp+00]
r4 = r3 + 0001
[bp+00] = r4
r4 = sp + 0001
[r4] = r3
call 0878c1

sp += 01
[bp+06] = r1
r4 = [bp+06]
r4 = r4 lsl 4
r4 = r4 lsl 4
r4 |= [bp+05]
[bp+07] = r4
r3 = [bp+02]
r4 = [bp+03]
r2 = [bp+07]
ds = r4
ds:[r3] = r2
r3 += 01
r4 += 00, carry
[bp+02] = r3
[bp+03] = r4
r3 = [bp+01]
r4 = 0d
MR = r3*r4, uu
r4 = r3
r4 += [bp+07]
r4 += 0d
[bp+01] = r4
r4 = [bp+04]
r4 += 01
[bp+04] = r4
jmp 88ca2

088CD8:
r3 = [bp+00]
r4 = r3 + 0001
[bp+00] = r4
sp -= 01
r4 = sp + 0001
[r4] = r3
call 0878c1
[bp+08] = r1

r3 = [bp+00]
r4 = r3 + 0001
[bp+00] = r4
r4 = sp + 0001
[r4] = r3
call 0878c1

sp += 01
r4 = r1 lsl 4
r4 = r4 lsl 4
r4 |= [bp+08]
[bp+08] = r4
r3 = [bp+01]
r4 = [bp+08]
cmp r3, r4
jne 88cf8

r1 = 01
sp += 09
pop bp, pc from [sp]

088CF8:
r1 = 00
sp += 09
pop bp, pc from [sp]
