; string.ams // strlen must be defined for print

; *string
print:
    call strlen ;get string len ( doesn't override rdi )
    mov rsi, rdi ;move args1 to args 2 for syscall
    mov rdi, 1 ;stdout
    mov rdx, rax

    mov rax, 1 ;write

    syscall
    ret

; *, int -> number of char/bytes (doesn't auto incldue null term)
input:
    mov rdx, rsi ; mov input args2 to arg3
    mov rsi, rdi ;move args1 to args2 for syscall
    mov rdi, 0 ;stdin

    mov rax, 0 ;read

    syscall
    ret

; *string
error:
    call strlen ;get string len ( doesn't override rdi )
    mov rsi, rdi ;move args1 to args 2 for syscall
    mov rdi, 2 ;stderr
    mov rdx, rax

    mov rax, 1 ;write

    syscall
    ret
