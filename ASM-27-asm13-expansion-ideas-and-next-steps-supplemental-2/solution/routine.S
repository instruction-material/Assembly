#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(assembly_mix)
SYMBOL(assembly_mix):
    mov eax, edi
    xor eax, esi
    add eax, edi
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
