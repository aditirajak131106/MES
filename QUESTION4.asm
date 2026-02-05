ORG 0000H

; -------- Clear Accumulator --------
CLR A                  ; A = 00H

; -------- Construct lower byte (B6H) --------
ORL A, #0A0H           ; A = A0H
ORL A, #016H           ; A = B6H  (1011 0110)

; -------- Store lower byte temporarily --------
MOV R0, A              ; R0 = B6H

; -------- Construct higher byte (09H) --------
CLR A                  ; A = 00H
ORL A, #08H            ; A = 08H
ORL A, #01H            ; A = 09H

; -------- Combine to form 09B6H --------
MOV B, A               ; B = 09H
MOV A, R0              ; A = B6H

; -------- Final Result --------
; Accumulator A = lower byte (B6H)
; Register B     = higher byte (09H)

HERE:
SJMP HERE

END