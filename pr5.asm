.MODEL SMALL
.STACK 100H
.DATA     
MSG1 DB "ENTER A CHARACTER: $"
MSG2 DB "IT IS A VOWEL $"
MSG3 DB "IT IS NOT A VOWEL $"
.CODE
MAIN PROC
    MOV AX,@DATA
    MOV DS,AX
    
    MOV AH,9
    LEA DX,MSG1
    INT 21H  
    
    MOV AH,1
    INT 21H
    MOV BL,AL
    
    CMP BL,'A'
    JE VOWEL
    CMP BL,'E'
    JE VOWEL
    CMP BL,'I'
    JE VOWEL
    CMP BL,'O'
    JE VOWEL
    CMP BL,'U'
    JE VOWEL
    CMP BL,'a'
    JE VOWEL
    CMP BL,'e'
    JE VOWEL
    CMP BL,'i'
    JE VOWEL
    CMP BL,'o'
    JE VOWEL
    CMP BL,'u'
    JE VOWEL  
      
    JMP NOT_VOWEL
    
    VOWEL:
    MOV AH,2
    MOV DL,10D
    INT 21H
    MOV DL,13D
    INT 21H
    
    MOV AH,9
    LEA DX,MSG2
    INT 21H
    JMP EXIT 
    
    NOT_VOWEL:
     MOV AH,2
    MOV DL,10D
    INT 21H
    MOV DL,13D
    INT 21H
    
    MOV AH,9
    LEA DX,MSG3
    INT 21H
    
    EXIT:
    MOV AH,4CH
    INT 21H
    
    
    
    MAIN ENDP
END MAIN