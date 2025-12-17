.MODEL SMALL
.STACK 100H

.DATA
    INPUT DB "ENTER YOUR NAME: $"
    NEWLINE DB 0DH, 0AH, "$"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV CH, 0
    MOV AH, 1
    INT 21H
    SUB AL, 30H   ;<-------------
    MOV CL, AL
    PRINT:
        LEA DX, INPUT
        MOV AH, 9
        INT 21H
        LEA DX, NEWLINE
        INT 21H
    LOOP PRINT

MAIN ENDP
END MAIN
