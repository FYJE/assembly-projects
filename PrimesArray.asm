.MODEL SMALL
.DATA
X DB 9, 5, 11, 4, 7, 13, 6, -3, 8, 12
Y DB 10 DUP(?)
SIZE EQU 10

.CODE

CHECK_PRIME MACRO
    PUSH BX
    PUSH CX
    PUSH DX
    CMP AL, 1
    JLE not_prime
    MOV BL, AL
    MOV CL, 2
check_loop:
    MOV AX, 0
    MOV AL, BL
    DIV CL
    CMP AH, 0
    JE not_prime
    INC CL
    CMP CL, BL
    JL check_loop
    MOV AL, 1
    JMP finish_macro
not_prime:
    MOV AL, 0
finish_macro:
    POP DX
    POP CX
    POP BX
ENDM

PRINT_ARRAY PROC
    MOV SI, OFFSET Y
    MOV CX, SIZE
print_loop:
    MOV AL, [SI]
    ADD AL, 30h
    MOV DL, AL
    MOV AH, 02h
    INT 21h
    MOV DL, ' '
    MOV AH, 02h
    INT 21h
    INC SI
    LOOP print_loop
    RET
PRINT_ARRAY ENDP

MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV SI, OFFSET X
    MOV DI, OFFSET Y
    MOV CX, SIZE
next_element:
    MOV AL, [SI]
    CHECK_PRIME
    MOV [DI], AL
    INC SI
    INC DI
    LOOP next_element

    CALL PRINT_ARRAY

    MOV AH, 4Ch
    INT 21h
MAIN ENDP

END MAIN
