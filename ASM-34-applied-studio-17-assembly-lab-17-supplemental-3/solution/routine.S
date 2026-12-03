#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(digit_score)
SYMBOL(digit_score):
    xor eax, eax
    cmp esi, 8
    jbe .Lcheck
    mov esi, 8
.Lcheck:
    test esi, esi
    jz .Ldone
.Lnext:
    mov edx, edi
    and edx, 15
    add eax, edx
    shr edi, 4
    dec esi
    jne .Lnext
.Ldone:
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
