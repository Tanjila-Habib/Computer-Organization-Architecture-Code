.model small
.stack 100h
.data
msg1 db "Input: $"
msg2 db "Output:$"
.code
main proc
    
   mov ax,@data
   mov ds,ax
   
   ; --- Display Input message ---
   mov ah,9
   lea dx,msg1
   int 21h
   
   ; --- Read 16 hex digits ---
   mov bx,0
   mov cx,16
Input:
   mov ah,1
   int 21h
   cmp al,13       ; Enter key ends input early
   je Output
   and al,0Fh      ; convert ASCII hex to 4-bit number
   shl bx,1
   or bl,al
   loop Input
   
Output:
   ; --- New line ---
   mov ah,2  
   mov dl,10
   int 21h
   mov dl,13
   int 21h
   
   ; --- Display Output message ---
   mov ah,9
   lea dx,msg2
   int 21h

   ; --- Count zeros in BX ---
   xor ax,ax       ; AX = zero counter
   mov cx,16
CountZeros:
   rol bx,1        ; rotate BX left through CF
   jnc IncZero     ; if bit was 0, increment AX
   loop CountZeros
   jmp PrintBits

IncZero:
   inc ax
   loop CountZeros

PrintBits:
   ; --- Print 16 bits of BX ---
   mov cx,16
PrintLoop:
   rol bx,1
   jnc Print0
   ; print 1
   mov dl,'1'
   mov ah,2
   int 21h
   jmp NextBit
Print0:
   mov dl,'0'
   mov ah,2
   int 21h
NextBit:
   loop PrintLoop

   ; --- Print zero count ---
   mov dl, al       ; low byte of AX has zero count
   add dl,'0'       ; convert to ASCII
   mov ah,2
   int 21h

   ; --- End program ---
   mov ah,4Ch
   int 21h

main endp
end main
