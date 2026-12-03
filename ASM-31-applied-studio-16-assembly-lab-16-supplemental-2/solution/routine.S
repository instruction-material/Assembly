#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(mixed_total)
SYMBOL(mixed_total):
    movsx eax, dil
    movzx ecx, si
    add eax, ecx
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
