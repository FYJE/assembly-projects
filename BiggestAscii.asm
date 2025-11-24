.MODEL SMALL
.DATA

MAX DB 0

.CODE

MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

read_loop:
    MOV AH, 1
    INT 21h
    CMP AL, '@'
    JE print_result
    CMP AL, MAX
    JBE read_loop
    MOV MAX, AL
    JMP read_loop

print_result:
    MOV DL, MAX
    MOV AH, 2
    INT 21h

    MOV AH, 4Ch
    INT 21h
MAIN ENDP

END MAIN
