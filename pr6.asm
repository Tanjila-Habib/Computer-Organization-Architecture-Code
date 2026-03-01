.model small
.stack 100h
.data   
num1 db ?
msg1 db "Enter a number:$"
.code
main proc
    
    mov ax,@data
    mov ds,ax
    
    mov ah,9
    lea dx,msg1
    int 21h
    
    mov ah,1
    int 21h
    
    
    cmp ax,0
    je zero
    jg pos
    jl nega
    
    zero:
    mov bx,0
    jmp exit
    
    pos:
    mov bx,1
    jmp exit
    
    nega:
    mov bx,-1
    jmp exit
    
    exit:
    mov ah,4ch
    int 21h 
    
    main endp
end main