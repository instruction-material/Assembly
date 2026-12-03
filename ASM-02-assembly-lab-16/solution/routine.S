#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(summarize_pair)
SYMBOL(summarize_pair):
    movsxd rax, edi
    movsxd rcx, esi
    mov r8, rax
    add rax, rcx
    sub r8, rcx
    mov QWORD PTR [rdx], rax
    mov QWORD PTR [rdx+8], r8
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
