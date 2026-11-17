push bp, bp to [sp]
bp = sp + 0001

sp -= 01
r3 =- 01
r4 = sp + 0001
[r4] = r3

call 052d99
sp += 01

call 052e37
call 052f71
r1 = 00
pop bp, pc from [sp]
