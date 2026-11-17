; [48104] = [bp+3]
; [48103] = 1
push bp, bp to [sp]
bp = sp + 0001

r3 = [bp+03]
ds = 04
r4 = 8104
ds:[r4] = r3 ; [48104] = [bp+3]

r3 = 01
ds = 04
r4 = 8103
ds:[r4] = r3 ; [48103] = 1

pop bp, pc from [sp]
