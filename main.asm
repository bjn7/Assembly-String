%include "std.asm"
%include "memory.asm"
%include "string.asm"

section .bss
   username resb 100
   tempusername resb 101 ; String directly modifies the memory itself, as multiple operations need to be performed on the original, reserving it for later use.

section .data
    mem_error db "Memory allocation failed",0x0A, 0
    message db "Enter your username",0x0A, 0
    message_rev db "your username reverse is: ",0
    message_upper db "your username upppercase is: ",0
    message_lower db "your username lowercase is: ",0

    lf db 0x000A


section .text
global _start
_start:
    mov rdi, 14
    call allocate ; 14 bytes of mem
    cmp rax, -1
    je .allocate_fail
    
    ; i ain't gonna convert it manually.
    ; "welcome ".split('').map(e => e.charCodeAt().toString(16).toUpperCase()).reverse().join('');
    
    mov rbx, 0x20656D6F636C6577 ; welcome<space> in ascii.
    mov qword [rax], rbx
    mov dword [rax+8], 0x8E989FF0 ; emoji in uf8
    mov word [rax+12], 0x000A ; lf + null ter

    mov rdi, rax
    call print
    
    mov rdi, message
    call print
    
    mov rdi, username
    mov rsi, 100
    call input
    
    mov word [username+rax-1], 0x0 ; replacing lf with null term
    
    
    mov rdi, message_rev
    call print

    mov rdi, tempusername ;dest
    mov rsi, username ;source
    mov rdx, 100 ; copy 100 bytes
    call mcpy

    mov rdi, tempusername
    call reverse

    mov rdi, tempusername
    call print

    mov rdi, lf
    call print

    mov rdi, message_upper
    call print

    ;should have used macro instead of copy paste
    mov rdi, tempusername ;dest
    mov rsi, username ;source
    mov rdx, 100 ; copy 100 bytes
    call mcpy

    mov rdi, tempusername
    call uppercase

    mov rdi, tempusername
    call print

    mov rdi, lf
    call print  

    mov rdi, message_lower
    call print
    
    ;should have used macro instead of copy paste
    mov rdi, tempusername ;dest
    mov rsi, username ;source
    mov rdx, 100 ; copy 100 bytes
    call mcpy

    mov rdi, tempusername
    call lowercase

    mov rdi, tempusername
    call print

    mov rdi, lf
    call print
    
    mov rdi, 0
    jmp exit
    
.allocate_fail:
    mov rdi, mem_error
    call error
    
    mov rdi, 0
    jmp exit

exit:
    mov rax, 60
    syscall
