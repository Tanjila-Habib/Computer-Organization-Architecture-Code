.MODEL SMALL
.STACK 100H
.DATA
 NUM1 DB ?
 NUM2 DB ?
 SUM DB ?
 MSG1 DB "ENTER TWO NUMBER $"
 MSG2 DB "NUM1:$"
 MSG3 DB "NUM2:$"
 MSG4 DB "SUM: $"
.CODE  
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX
    
    MOV AH,9
    LEA DX,MSG1
    INT 21H
    
    MOV AH,2
    MOV DL,10D
    INT 21H
    MOV DL,13D
    INT 21H 
    
    MOV AH,9
    LEA DX,MSG2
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
    
    MOV AH,9
    LEA DX,MSG3
    INT 21H
              
              
    MOV AH,1
    INT 21H
    SUB AL,30H
    MOV NUM2,AL 
               
     MOV AH,2
    MOV DL,10D
    INT 21H
    MOV DL,13D
    INT 21H
               
    MOV BH,NUM1
    MOV CH,NUM2
    ADD BH,CH
    
    CMP BH,9
    JLE PRINTSUM  
    JG PRINTQUES
    JMP EXIT
    
    PRINTSUM:
     ADD BH,30H
     MOV AH,2
     MOV DL,BH
     INT 21H
     JMP EXIT
              
    PRINTQUES:
    MOV AH,2
    MOV DL,'?'
    INT 21H
    
    EXIT:
    MOV AH,4CH
    INT 21H          
    
    
    
    MAIN ENDP
END MAIN