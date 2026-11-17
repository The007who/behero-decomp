r1 = 00
r2 = 004a
[r2] = r1 ; [004a] = 0
sp = 6fdf
ds = 04
r1 = 0062
r2 = ds:[r1++]
jmp 4002d

04000B:
push sr, sr to [sp]
push r2, r2 to [sp]
r3 = ds:[r1++]
r4 = ds:[r1++]
r2 = ds:[r1++]
bp = ds:[r1++]
push r1, r1 to [sp]
r1 = ds:[r1]

cmp r1, 00
je 40028

r2 = r2 lsl 4
r2 = r2 lsl 4
r2 = r2 lsl 2
r3 = r3 lsl 4
r3 = r3 lsl 4
r3 = r3 lsl 2
sr &= 3f
sr |= r2

04001D:
r2 = ds:[bp++]
push sr, sr to [sp]
sr &= 3f
sr |= r3
ds:[r4++] = r2
r3 = sr & fc00
r1 -= 01
pop sr, sr from [sp]

cmp r1, 00
jne 4001d

040028:
pop r1, r1 from [sp]
r1 += 01
pop r2, r2 from [sp]
pop sr, sr from [sp]
r2 -= 01

04002D:
cmp r2, 00
jne 4000b

call 0019fc

ds = 04
r1 = 004c
r2 = 6fea
r3 = 0016

040038:
r4 = ds:[r1++]
[r2++] = r4
r3 -= 01
jne 40038

r1 = [7820]
r1 = r1 & 00ff
r1 = r1 | fd00
[05] = r1
r1 = 4750
[00] = r1
call 040fef

infinite:
jmp infinite
nop
nop
reti
