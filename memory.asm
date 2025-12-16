; int  -> length in byte
allocate:    
    ;second arg
    mov rsi, rdi
    
    ;first arg
    mov rdi, 0
    
    ;3rd
    mov rdx, 0x1
    or rdx, 0x2

    ;4th
    mov r10, 0x20
    or r10, 0x02
    
    ;5th
    mov r8, -1
    
    ;6th
    mov r9, 0

    mov rax, 9
    syscall

    ret

; *, int-> length in byte
free:
    mov rax, 11
    syscall
    ret

; *->dest, *->soruce, int ->  number of bytes to copy
mcpy:
    mov rcx, 0

.loop:
    cmp rcx, rdx
    je .break
    mov al, byte [rsi] ;one byte at a time
    mov byte [rdi], al
    inc rdi
    inc rsi
    inc rcx
    jmp .loop

.break:
    ret

; *,int -> byte, int -> number of mem to write bytes to.
mset:
    mov rcx, 0
.loop:
    cmp rcx, rdx
    je .break
    mov [rdi], sil
    inc rdi
    inc rcx
    jmp .loop

.break:
    ret