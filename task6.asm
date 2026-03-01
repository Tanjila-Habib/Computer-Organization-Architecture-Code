.MODEL SMALL
.STACK 100h
.DATA
.CODE
MAIN PROC 
    MOV CH,0
    
    MOV AH,1
    INT 21H
    MOV BH,AL 
    
    MOV AH,2
    MOV DL,10
    INT 21H
    MOV DL,13
    INT 21H
    
    PRINT:
    MOV AH,2
    MOV DL,BH
    INT 21H
    
    INC CH
    
    CMP CH,50
    JE EXIT
    JMP PRINT
    
    EXIT:
    MOV AH,4CH
    INT 21H
    
    
    
    MAIN ENDP
END MAIN



