section .data
array db 0x01, 0x02, 0x03, 0x04 
n     db 4                       
sum   dw 0                       

section .text
global _start

_start:
    lea si, [array]    
    mov cl, [n]        
    xor ax, ax        

sum_loop:
    lodsb              
    add ax, al         
    loop sum_loop     

    mov [sum], ax     

    mov eax, 1         
    xor ebx, ebx       
    int 0x80
