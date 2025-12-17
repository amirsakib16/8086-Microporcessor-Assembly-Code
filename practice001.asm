.MODEL SMALL
.STACK 100H

.DATA
    number1     DB "ENTER THE FIRST NUMBER: $"
    number2     DB 0DH, 0AH, "ENTER THE SECOND NUMBER: $"
    msg_result  DB 0DH, 0AH, "THE RESULT IS: $" 
    highest DB 0DH, 0AH, "HIGHEST RESULT $"
    nothighest DB 0DH, 0AH, "NOT THE HIGHEST RESULT $"
    
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; number1 = int(input("ENTER THE FIRST NUMBER: "))
    LEA DX, number1
    MOV AH, 09H
    INT 21H
    MOV AH, 1
    INT 21H
    SUB AL, 30H     ; Convert ASCII to Integer 
    MOV BH, AL      ; Store first number in BH






    ; number2 = int(input("ENTER SECOND NUMBER: "))
    LEA DX, number2
    MOV AH, 09H
    INT 21H
    MOV AH, 1
    INT 21H
    SUB AL, 30H     ; Convert ASCII to Integer
    





    ; result = number1*number2
    MUL BH          ; AL = AL * BH. Result is in AX.
    ; Assume result is stored in AL (since single digits max is 81)
    ; We need to move the result to a safe place or just convert it now.
    MOV CX, AX      ; Save the full result in CX just in case






    ; print(f"THE RESULT IS {result}")
    LEA DX, msg_result
    MOV AH, 09H
    INT 21H
    ; The result (e.g., 81) is in AX. We need to split 8 and 1.
    MOV AX, CX      ; Restore result to AX
    MOV BL, 10
    DIV BL          ; AX / 10. 
                    ; AL = Quotient (Tens place), AH = Remainder (Ones place)
    MOV BH, AH      ; Save Remainder (Ones) in BH
    MOV BL, AL      ; Save Quotient (Tens) in BL
    ; Print Tens Digit
    MOV DL, BL
    ADD DL, 30H     ; Convert back to ASCII
    MOV AH, 02H
    INT 21H
    ; Print Ones Digit
    MOV DL, BH      ; Move Remainder to DL
    ADD DL, 30H     ; Convert back to ASCII
    MOV AH, 02H
    INT 21H


    ; if result==81:
    CMP CX,81D
    JE line1




    ; else:
    LEA DX, nothighest
    MOV AH, 09H
    INT 21H
    JMP EXIT





    ; print("THE HIGHEST RESULT")
    line1:
        LEA DX, highest
        MOV AH,09H
        INT 21H
        JMP EXIT


    EXIT:
        MOV AH, 4CH
        INT 21H

MAIN ENDP
END MAIN