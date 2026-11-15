section .data
    arr db 1,2,3,4,5,6,7,8,9,0 ; 0 is the stopped so it is not part of the array

; Find the sum of that array and dispaly it using a syscall

section .text

global _start

_start:
    mov rbx, arr ; Mov the address of the first pointer to rbx
    xor rax, rax ; Clear out rax

    jmp loop

loop:
    cmp byte [rbx], 0
    je exit

    movzx rcx, byte [rbx]
    add rax, rcx

    inc rbx
    jmp loop

exit:
    mov rdi, rax
    mov rax, 60
    syscall