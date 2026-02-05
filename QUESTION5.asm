ORG 0000H

; -------- Initialize Pointers --------
MOV R0, #40H        ; Source pointer (scan)
MOV R1, #40H        ; Destination pointer (compact)

; -------- Scan Loop --------
SCAN:
MOV A, @R0          ; Read current byte
CJNE A, #0FFH, COPY ; If not FFH, copy
SJMP NEXT           ; Else skip

; -------- Copy Valid Data --------
COPY:
MOV @R1, A          ; Store valid byte
INC R1              ; Move destination pointer

; -------- Move Source Pointer --------
NEXT:
INC R0              ; Move source pointer
CJNE R0, #60H, SCAN ; End at 5FH

; -------- Fill Remaining Memory with 00H --------
FILL:
MOV A, R1
CJNE A, #60H, ZERO
SJMP DONE

ZERO:
MOV @R1, #00H
INC R1
SJMP FILL

; -------- Stop --------
DONE:
SJMP DONE

END