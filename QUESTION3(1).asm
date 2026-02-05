ORG 0000H

; -------- Initialize RAM --------
MOV 32H, #48H      ; RAM[32H] = 48H (pointer)
MOV 48H, #9AH      ; RAM[48H] = 9AH (actual data)

; -------- Direct Addressing --------
MOV A, 32H         ; A = RAM[32H] = 48H
MOV 62H, A         ; Store direct output

; -------- Indirect Addressing --------
MOV R0, #32H       ; R0 points to 32H
MOV A, @R0         ; A = RAM[32H] = 48H
MOV R0, A          ; R0 now points to 48H
MOV A, @R0         ; A = RAM[48H] = 9AH
MOV 63H, A         ; Store indirect output

HERE:
SJMP HERE

END