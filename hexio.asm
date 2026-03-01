.model small
.stack 100h
.data
msg1 db "Input:$"
msg2 db "Output:$"
.code
main proc
    
    mov ax,@data
    mov ds,ax
    
    mov ah,9
    lea dx,msg1
    int 21h
    
    mov bx,0
    mov cl,4
    
    Input:
    mov ah,1
    int 21h
    cmp al,13
    je Output
    jge Letter
    and al,0fh
    jmp shift
    
    Letter:
    sub al,37h
    shift:
    shl bx,cl
    or bl,al
    jmp Input
    
    Output:
    
    mov ah,2
    mov dl,10
    int 21h
    mov dl,13
    int 21h
    
    mov ah,9
    lea dx,msg2
    int 21h
    mov cx,4
    
    Output_0:
    mov ah,2
    mov dl,bh
    shr dl,4
    rol bx,4
    cmp dl,10
    jge Output_Letter
    add dl,48
    int 21h 
    jmp Output_1
    
    Output_Letter:
    add dl,55
    int 21h
    
    Output_1:
    loop Output_0
    
    
    main endp
end main