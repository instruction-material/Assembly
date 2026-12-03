#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(bucket_tag)
SYMBOL(bucket_tag):
    mov eax, edi
    cmp esi, 1
    je .Lshift
    cmp esi, 2
    je .Lmask
    xor eax, 3
    ret
.Lshift:
    shr eax, 1
    ret
.Lmask:
    and eax, 7
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
