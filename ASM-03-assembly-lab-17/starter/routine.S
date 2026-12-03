#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(classify_activity)
SYMBOL(classify_activity):
    xor eax, eax
    test esi, 1
    jz .Ldone
    mov eax, 1
    cmp edi, 6
    jb .Ldone
    mov eax, 2
    cmp edi, 20
    jb .Ldone
    mov eax, 3
.Ldone:
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
