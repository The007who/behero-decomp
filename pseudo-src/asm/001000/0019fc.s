push bp, bp to [sp]

r1 = 0f58
[783c] = r1
r1 = 8418
[7807] = r1
r1 = 20
[7817] = r1

001A08:
r1 = [780f]
r1 &= 0f
cmp r1, 02
jne 1a08

r2 = 02
[782f] = r1
r1 = 0300
[783d] = r1
r1 = 2400
[783b] = r1
r1 = 02
[783e] = r1
r1 = 5013
[783a] = r1
r1 = 2492
[7874] = r1
[787c] = r1
[7888] = r1
[787e] = r1
r1 = 02
[7819] = r1
nop
nop

001A2E:
r1 = [7819]
test r1, 02
jne 1a2e
r1 = 1d
[7819] = r1
pop bp, bp from [sp]
retf
