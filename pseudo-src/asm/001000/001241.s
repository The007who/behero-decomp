push bp, bp to [sp]
sp -= 0b
bp = sp + 0001
; ? [?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?]
; sp bp
sp -= 02
; ? [!?, !?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?]
; sp         bp

r2 = bp + 0000
r3 = 00
r4 = sp + 0001
[r4++] = r2
[r4] = r3
; ? [&bp, 0, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?]
; sp        bp

call 0004a2

sp += 02
; ? [?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?]
; sp bp

r3 = 00
ds = 00
r4 = 0002
ds:[r4] = r3 ; [0002] = 0

r4 = [bp+00]
[bp+02] = r4
r4 = 00
cmp r4, 00
jne skip ; never jumps

r4 = [bp+02]
cmp r4, 58c2
jne skip

r3 = 01
ds = 00
r4 = 0002
ds:[r4] = r3 ; [0002] = 1
r1 = 00
sp += 0b
pop bp, pc from [sp]

skip:
r4 = [bp+00]
[bp+03] = r4
r4 = 00
cmp r4, 00
jne 126f
r4 = [bp+03]
cmp r4, 5ac2
je 1281

126f:
r4 = [bp+00]
[bp+04] = r4
r4 = 00
cmp r4, 00
jne 1278
r4 = [bp+04]
cmp r4, 76c2
je 1281

1278:
r4 = [bp+00]
[bp+05] = r4
r4 = 00
cmp r4, 00
jne 1289
r4 = [bp+05]
cmp r4, 79c2
jne 1289

1281:
r3 = 02
ds = 00
r4 = 0002
ds:[r4] = r3
r1 = 00
sp += 0b
pop bp, pc from [sp]

1289:
r4 = [bp+00]
[bp+06] = r4
r4 = 00
cmp r4, 00
jne 1292
r4 = [bp+06]
cmp r4, 7398
je 129b

1292:
r4 = [bp+00]
[bp+07] = r4
r4 = 00
cmp r4, 00
jne 12a3
r4 = [bp+07]
cmp r4, 7598
jne 12a3

129b:
r3 = 01
ds = 00
r4 = 0002
ds:[r4] = r3
r1 = 00
sp += 0b
pop bp, pc from [sp]

12a3:
r4 = [bp+00]
[bp+08] = r4
r4 = 00
cmp r4, 00
jne 12ac
r4 = [bp+08]
cmp r4, 7698
je 12b5

12ac:
r4 = [bp+00]
[bp+09] = r4
r4 = 00
cmp r4, 00
jne 12bd
r4 = [bp+09]
cmp r4, 7998
jne 12bd

12b5:
r3 = 02
ds = 00
r4 = 0002
ds:[r4] = r3
r1 = 00
sp += 0b
pop bp, pc from [sp]

12bd:
sp -= 02
r2 = [bp+00]
r3 = [bp+01]
r4 = sp + 0001
[r4++] = r2
[r4] = r3
call 000f05
sp += 02
[bp+0a] = r1
cmp r2, 00
jne 12cd
r4 = [bp+0a]
cmp r4, 00
je 12d1

12cd:
r1 = -00e1
sp += 0b
pop bp, pc from [sp]

12d1:
r1 = [bp+00]
r2 = [bp+01]

ds = 00
r4 = 0016
r3 = ds:[r4++]
r4 = ds:[r4]
ds = r4
ds:[r3++] = r1
ds:[r3] = r2
r2 = 5aa5
ds = 00
r4 = 0016
r3 = ds:[r4++]
r4 = ds:[r4]
r3 += 10
r4 += 00, carry
ds = r4
ds:[r3] = r2
r2 = 5aa5
ds = 00
r4 = 0016
r3 = ds:[r4++]
r4 = ds:[r4]
r3 += 11
r4 += 00, carry
ds = r4
ds:[r3] = r2
r2 = -5aa6
ds = 00
r4 = 0016
r3 = ds:[r4++]
r4 = ds:[r4]
r3 += 12
r4 += 00, carry
ds = r4
ds:[r3] = r2
r1 = 00

sp += 0b
pop bp, pc from [sp]
