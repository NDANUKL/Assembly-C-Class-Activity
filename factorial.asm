section .text
    global factorial     ; make function visible to C

factorial:
    ; expects integer n in rdi
    mov rax, 1           ; result = 1
    cmp rdi, 1
    jbe done

loop_fact:
    imul rax, rdi        ; multiply rax *= rdi
    dec rdi
    cmp rdi, 1
    jne loop_fact

done:
    ret