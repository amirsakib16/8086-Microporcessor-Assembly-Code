.MODEL SMALL
.STACK 100H
;   Write an implicit loop to display a row of 80 stars.
.DATA
    STAR DB "* $"
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    MOV CX, 5
    MOV AH, 09H
    PRINT:
        LEA DX, STAR
        INT 21H
        LOOP PRINT

    EXIT:
        MOV AH, 4CH
        INT 21H

MAIN ENDP
END MAIN