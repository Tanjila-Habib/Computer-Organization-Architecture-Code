.MODEL SMALL
.STACK 100H
.DATA
NUM1 DB ? 
MSG1 DB "ENTER THE NUMBER:$"
.CODE
MAIN PROC  
    
    MOV AX,@DATA
    MOV DS,AX 
    
    MOV AH,9
    LEA DX,MSG1
    INT 21H
    
    MOV AH,1
    INT 21H
    SUB AL,30H 
    MOV NUM1,AL
    
    
    MOV AH,2
    MOV DL,10D
    INT 21H
    MOV DL,13D
    INT 21H
    
    MOV AL,NUM1
    CMP AL,1
    JE PRINT_O
    CMP AL,3
    JE PRINT_O
    
    
    CMP AL,2
    JE PRINT_E 
    CMP AL,4
    JE PRINT_E 
    
    
    PRINT_O:
    MOV AH,2
    MOV DL,'O'
    INT 21H 
    JMP EXIT
    PRINT_E:
    MOV AH,2
    MOV DL,'E'
    INT 21H  
    
    
    EXIT:
    MOV AH,4CH
    INT 21H
    
    
    
    
    
    MAIN ENDP
END MAIN