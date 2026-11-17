; 0x047200 = [FFFF, FFFF, 0, ?, FFFF, ?, 0, 0, 0, 0]
push bp, bp to [sp]
bp = sp + 0001

r3 =- 01
ds = 04
r4 = 7200
ds:[r4] = r3 ; 47200 = -1(FFFF)

r3 =- 01
ds = 04
r4 = 7201
ds:[r4] = r3 ; 47201 = -1(FFFF)

r3 = 00
ds = 04
r4 = 7202
ds:[r4] = r3 ; 47202 = 0

r3 = 00
ds = 04
r4 = 7206
ds:[r4] = r3 ; 47206 = 0

r3 = 00
ds = 04
r4 = 7207
ds:[r4] = r3 ; 47207 = 0

r2 = 00
r3 = 00
ds = 04
r4 = 7208
ds:[r4++] = r2 ; 47208 = 0
ds:[r4] = r3 ; 47209 = 0

r3 =- 01
ds = 04
r4 = 7204
ds:[r4] = r3 ; 47204 = -1(FFFF)

r1 = 00
pop bp, pc from [sp]
