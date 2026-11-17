push bp, bp to [sp]
sp -= 01
bp = sp + 0001

r4 =- 01
[bp+00] = r4
call 087674 ; param: -1

sp -= 01
r4 = [bp+04]
r4 = r4 lsr 4
r4 = r4 lsr 4
r4 = r4 lsl 1
r3 = r4 | 00a0
r4 = sp + 0001
[r4] = r3
call 087713
sp += 01

cmp r1, 00
je 87910

sp -= 01
r4 = [bp+04]
r3 = r4 & 00ff
r4 = sp + 0001
[r4] = r3
call 087713
sp += 01

cmp r1, 00
je 878f9

call 087674

sp -= 01
r4 = [bp+04]
r4 = r4 lsr 4
r4 = r4 lsr 4
r4 = r4 lsl 1
r3 = r4 | 00a1
r4 = sp + 0001
[r4] = r3
call 087713
sp += 01

cmp r1, 00
je 878f8

call 0877ba
[bp+00] = r1

0878F8:
jmp 87910

0878F9:
sp -= 05
r2 = 5fb1
r3 = 05
r4 = sp + 0001
[r4++] = r2
[r4] = r3
r3 = 00c7
r4 = sp + 0003
[r4] = r3
r2 = 5ffd
r3 = 05
r4 = sp + 0004
[r4++] = r2
[r4] = r3
call 0897c1
sp += 05

087910:
call 0876c0
r1 = [bp+00]
sp += 01
pop bp, pc from [sp]
