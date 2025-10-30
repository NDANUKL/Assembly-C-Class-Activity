section .data
    sum db 0

section .text
    global _start

_start:
    mov ecx, 25        ; starting number
    mov eax, 0         ; accumulator

loop_dec:
    add eax, ecx       ; add current number
    dec ecx            ; decrement counter
    cmp ecx, 14        ; stop when below 15
    jne loop_dec

    mov [sum], al

    ; exit
    mov eax, 60
    xor edi, edi
    syscall