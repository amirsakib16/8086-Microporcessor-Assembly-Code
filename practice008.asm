; Print the following pattern
; 1 
; 1 2 
; 1 2 3 
; 1 2 3 4 
; 1 2 3 4 5


.MODEL SMALL
.STACK 100H

.DATA
NEWLINE DB 0DH, 0AH, '$'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV CX, 5        ; Total rows
    MOV BL, 1        ; Row counter

ROW_LOOP:
    MOV BH, 1        ; Column counter

COL_LOOP:
    MOV DL, BH
    ADD DL, 30H      ; Convert to ASCII
    MOV AH, 2
    INT 21H

    MOV DL, ' '      ; Print space
    INT 21H

    INC BH
    CMP BH, BL
    JLE COL_LOOP

    ; Print newline
    LEA DX, NEWLINE
    MOV AH, 9
    INT 21H

    INC BL
    LOOP ROW_LOOP

    MOV AH, 4CH
    INT 21H
MAIN ENDP
END MAIN
