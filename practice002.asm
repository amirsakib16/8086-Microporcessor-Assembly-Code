.MODEL SMALL
.STACK 100H

.DATA
    number1 DB "ENTER THE FIRST NUMBER: $"
    number2 DB 0DH, 0AH, "ENTER THE SECOND NUMBER: $"
    result DB 0DH, 0AH, "THE RESULT IS: $"
    A DB 0DH, 0AH, "THE NUMBER IS GREATER THAN 30 $"
    B DB 0DH, 0AH, "THE NUMBER IS LESS THAN 30 $"
    C DB 0DH, 0AH, "THE NUMBER IS EQUAL TO 30 $"
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    LEA DX,number1
    MOV AH, 09H
    INT 21H

    MOV AH, 1
    INT 21H

    SUB AL,30H
    MOV BH,AL

    LEA DX,number2
    MOV AH, 09H
    INT 21H

    MOV AH, 1
    INT 21H
    
    SUB AL,30H

    MUL BH
    MOV CX,AX

    LEA DX, result
    MOV AH,09H
    INT 21H

    MOV BL, 10
    MOV AX,CX
    DIV BL

    MOV BH,AH
    MOV BL,AL


    MOV DL,BL
    ADD DL,30H
    MOV AH,2
    INT 21H

    MOV DL,BH
    ADD DL,30H
    MOV AH,2
    INT 21H

    CMP CX,30
    JG GREATER
    JL LESS
    JE EQUAL

    GREATER:
        LEA DX, A
        MOV AH,09H
        INT 21H
        JMP EXIT
    LESS:
        LEA DX, B
        MOV AH,09H
        INT 21H
        JMP EXIT
    EQUAL:
        LEA DX, C
        MOV AH, 09H
        INT 21H
        JMP EXIT

    EXIT:
        MOV AH, 4CH
        INT 21H

MAIN ENDP
END MAIN