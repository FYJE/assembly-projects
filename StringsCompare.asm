.MODEL SMALL
.STACK 100h
.DATA

s1 DB 80,0,80 DUP(?)
s2 DB 80,0,80 DUP(?)

eq  DB 'Equal$'
neq DB 'Not Equal$'

.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX

    LEA DX, s1
    MOV AH,0Ah
    INT 21h

    LEA DX, s2
    MOV AH,0Ah
    INT 21h

    MOV SI, OFFSET s1+2
upper1:
    MOV AL,[SI]
    CMP AL,0
    JE end1
    CMP AL,'a'
    JB skip1
    CMP AL,'z'
    JA skip1
    SUB AL,20h
    MOV [SI],AL
skip1:
    INC SI
    JMP upper1
end1:

    MOV SI, OFFSET s2+2
upper2:
    MOV AL,[SI]
    CMP AL,0
    JE end2
    CMP AL,'a'
    JB skip2
    CMP AL,'z'
    JA skip2
    SUB AL,20h
    MOV [SI],AL
skip2:
    INC SI
    JMP upper2
end2:

    MOV SI, OFFSET s1+2
    MOV DI, OFFSET s2+2
cmp_loop:
    MOV AL,[SI]
    MOV BL,[DI]
    CMP AL,BL
    JNE not_equal
    CMP AL,0
    JE equal
    INC SI
    INC DI
    JMP cmp_loop

equal:
    LEA DX, eq
    MOV AH,9
    INT 21h
    JMP exit

not_equal:
    LEA DX, neq
    MOV AH,9
    INT 21h

exit:
    MOV AH,4Ch
    INT 21h
MAIN ENDP
END MAIN
