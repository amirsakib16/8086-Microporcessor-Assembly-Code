.MODEL SMALL
.STACK 100H

.DATA
    number1 DB "ENTER THE FIRST NUMBER: $"
    number2 DB 0DH, 0AH, "ENTER THE SECOND NUMBER: $"
    SPACE DB 0DH, 0AH, "$"
    A DB "* $"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    ; Get first number
    LEA DX, number1
    MOV AH, 09H
    INT 21H
    
    MOV AH, 1
    INT 21H
    SUB AL, 30H
    MOV BH, AL
    
    ; Get second number
    LEA DX, number2
    MOV AH, 09H
    INT 21H
    
    MOV AH, 1
    INT 21H
    SUB AL, 30H
    
    ; Multiply
    MUL BH
    MOV BX, AX      ; BX = total count (result of multiplication)
    
    ; Print newline
    LEA DX, SPACE
    MOV AH, 09H
    INT 21H
    
    ; Outer loop - rows
    MOV DI, BX      ; DI = outer loop counter (number of rows)
    
PRINT:
    MOV CX, BX      ; CX = inner loop counter (asterisks per row)
    
NESTED:
    LEA DX, A
    MOV AH, 09H
    INT 21H
    LOOP NESTED     ; Inner loop decrements CX
    
    ; Print newline after each row
    LEA DX, SPACE
    MOV AH, 09H
    INT 21H
    
    DEC DI          ; Decrement outer loop counter
    DEC BX
    JNZ PRINT       ; Jump if DI is not zero
    
EXIT:
    MOV AH, 4CH
    INT 21H
    
MAIN ENDP
END MAIN