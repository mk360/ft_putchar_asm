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
    mov rsp, rbp
    pop rbp
    ret

