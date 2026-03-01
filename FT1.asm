.model small
.stack 100h
.data
    msg db 'Enter a character: $'
    resultMsg db 13,10, 'Result: $'
    input db ?

.code
main proc
    mov ax, @data
    mov ds, ax

    ; Prompt user
    lea dx, msg
    mov ah, 09h
    int 21h

    ; Read character from user
    mov ah, 01h
    int 21h
    mov input, al         ; store input character

    ; Clear the most significant bit (bit 7)
    mov al, input
    and al, 01111111b     ; clear bit 7
    mov input, al

    ; Print result message
    lea dx, resultMsg
    mov ah, 09h
    int 21h

    ; Print the resulting character
    mov dl, input
    mov ah, 02h
    int 21h

    ; Exit program
    mov ah, 4Ch
    int 21h
main endp
end main
