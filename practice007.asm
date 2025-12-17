; Print first 10 natural numbers using while loop
.MODEL SMALL
.STACK 100H
.DATA
NEWLINE DB 0DH, 0AH, "$"
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV BL, 0
    MOV CX, 10
    PRINT:
        MOV DL,BL
        ADD DL, 30H
        MOV AH,2
        INT 21H
        INC BL
        LEA DX, NEWLINE
        MOV AH,9
        INT 21H
    LOOP PRINT


    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
