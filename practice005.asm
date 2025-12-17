;   Write a sequence of instructions to do each of the following:
;   a. Put the sum of 1 + 4 + 7+ .. + 148 in AX.


.MODEL SMALL
.STACK 100H

.DATA

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX


    MOV AX, 0
    MOV CX, 148
    SUM:
        ADD AX,CX
        SUB CX,3
        CMP CX,1
        JE DONE
        JMP SUM
    DONE:
        ADD AX,CX
        JMP EXIT
    EXIT:
        MOV AH, 4CH
        INT 21H

MAIN ENDP
END MAIN