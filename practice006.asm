;   Read a five character password and overprint it by executing a carriage return
;   and displaying five X's. You don't need to store the input characters.

.MODEL SMALL
.STACK 100H
.DATA
    INPUT DB "ENTER YOUR PASSWORD: $"
    LINE DB 0DH, 0AH, "$"
    OUTPUT DB "X"
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    LEA DX, INPUT
    MOV AH,9
    INT 21H

    MOV AH,1
    MOV CX,8
    MOV BH,0
    PASS:
        INT 21H
        MOV DL, 020H
        INC BH
        LOOP PASS
    LEA DX,LINE
    MOV AH,9
    INT 21H
    MOV AH,2
    PRINT:
        MOV DL, OUTPUT
        INT 21H
        DEC BH
        CMP BH,0
        JE EXIT
        JMP PRINT


    
EXIT:
    MOV AH, 4CH
    INT 21H
    
MAIN ENDP
END MAIN