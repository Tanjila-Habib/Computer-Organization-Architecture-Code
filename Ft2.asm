.model small
.stack 100h
.data
msg db "Input:$"
resultmsg db "Modified Byte:$"
input db ?
.code
main proc
    mov ax,@data
    mov ds,ax
    
    mov ah,9
    lea dx,msg
    int 21h
    
    mov ah,1
    int 21h
    mov input,al
    
    mov al,input
    or al,00000100b
    mov input,al
    
    mov ah,2
    mov dl,10
    int 21h
    mov dl,13
    int 21h
              
    mov ah,9
    lea dx,resultmsg
    int 21h
    
    mov ah,2
    mov dl,input
    int 21h
    
    mov ah,4ch
    int 21h
    
    
    
    main endp
end main