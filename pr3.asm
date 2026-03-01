.MODEL SMALL
.STACK 100H
.DATA   
MSG1 DB "ENTER A CHARACTER: $"
.CODE
MAIN PROC 
    
    MOV AX,@DATA
    MOV DS,AX
    
    MOV AH,9
    LEA DX,MSG1
    INT 21H
    
    MOV AH,1
    INT 21H
     
    
    CMP AL,'Y'
    JE PRINT
    
    CMP AL,'y'
    JE PRINT 
    JMP EXIT
    
    PRINT: 
   
    MOV AH,2
    MOV DL,AL
    INT 21H
    JMP EXIT
    
    EXIT:
    MOV AH,4CH
    INT 21H
    
    
    
    MAIN ENDP
END MAIN