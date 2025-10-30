section .data
    sum db 0

section .text
    global _start

_start:
    mov ecx, 15        ; starting number
    mov eax, 0         ; accumulator

loop_add:
    add eax, ecx       ; add current number to total
    inc ecx            ; increment number
    cmp ecx, 26        ; stop when we reach 26
    jne loop_add

    ; store result in sum
    mov [sum], al

    ; exit
    mov eax, 60        ; syscall: exit
    xor edi, edi
    syscall