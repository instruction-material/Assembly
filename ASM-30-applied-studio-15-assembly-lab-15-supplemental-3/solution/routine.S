#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(recursive_total)
SYMBOL(recursive_total):
    test rdi, rdi
    je .Lzero
    push rdi
    dec rdi
    call SYMBOL(recursive_total)
    pop rdi
    add rax, rdi
    ret
.Lzero:
    xor eax, eax
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
