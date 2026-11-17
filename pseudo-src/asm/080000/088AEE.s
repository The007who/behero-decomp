push bp, bp to [sp]
bp = sp + 0001

r2 = [bp+03]
r3 = [bp+04]

ds = 04
r4 = 6c00
ds:[r4++] = r2
ds:[r4] = r3
r3 = [bp+05]

ds = 04
r4 = 6c02
ds:[r4] = r3

call 087607

r4 = [bp+05]
r4 = r4 lsl 1
r4 += 05
cmp r4, 03ff
ja 88b06
jmp 88b1c

088B06:
sp -= 05
r2 = ff61
r3 = 06
r4 = sp + 0001
[r4++] = r2
[r4] = r3
r3 = 23
r4 = sp + 0003
[r4] = r3
r2 = ffb2
r3 = 06
r4 = sp + 0004
[r4++] = r2
[r4] = r3
call 0897c1
sp += 05

088B1C:
call 088be1

cmp r1, 00
jne 88b34

r3 = 00
ds = 04
r4 = 6c03
ds:[r4] = r3
ds = 04
r4 = 2b00
r4 = ds:[r4]
r4 |= 08
ds = 04
r3 = 2b00
ds:[r3] = r4

call 07aa95
call 088b35
call 088b35

088B34:
pop bp, pc from [sp]
