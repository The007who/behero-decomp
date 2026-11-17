; summary:
; enable bit 4 in IOD_Buffer
; arbitrary wait
; enable bit 5 in IOD_Buffer
; arbitrary wait
; zero out bit 5 in IOD_Buffer
; arbitrary wait
; zero out bit 4 in IOD_Buffer
; arbitrary wait
push bp, bp to [sp]
bp = sp + 0001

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

sp -= 01
r3 = 01
r4 = sp + 0001
[r4] = r3
call 08765a ; arbitrary wait

; enable bit 5 in IOD_Buffer
r3 = 7879
r4 = 00
ds = r4
r4 = ds:[r3]
r4 |= 10
r2 = 7879
r3 = 00
ds = r3
ds:[r2] = r4

r3 = 01
r4 = sp + 0001
[r4] = r3
call 08765a ; arbitrary wait

; zero out bit 5 in IOD_Buffer
r3 = 7879
r4 = 00
ds = r4
r4 = ds:[r3]
r2 = r4 & ffef
r3 = 7879
r4 = 00
ds = r4
ds:[r3] = r2

r3 = 01
r4 = sp + 0001
[r4] = r3
call 08765a ; arbitrary wait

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

r3 = 01
r4 = sp + 0001
[r4] = r3
call 08765a ; arbitrary wait

sp += 01
pop bp, pc from [sp]
