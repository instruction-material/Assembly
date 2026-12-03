#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(invoke_adjusted)
SYMBOL(invoke_adjusted):
    mov rax, rsi
    mov rsi, rdx
    sub rsp, 8
    call rax
    add rsp, 8
    add rax, 5
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
