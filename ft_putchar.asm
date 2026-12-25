global ft_putchar
global ft_putstr

ft_putchar:
    push rbp
    mov rbp, rsp
    mov [rbp-8], rdi
    mov rax, 1
    mov rdi, 1
    mov rdx, 1
    mov rsi, [rbp-8]
    syscall
    pop rbp
    ret
    
ft_putstr:
    sub rsp, 8
    mov [rsp], rdi
    jmp .loop_str
    ret
    
.loop_str:
    mov rdi, [rsp]
    cmp byte [rdi], 0
    je .done
    call ft_putchar
    inc qword [rsp]
    jmp .loop_str


.done:
    add rsp, 8
    ret