#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(update_local_pair)
SYMBOL(update_local_pair):
    # TODO: store both fields, call .Lupdate with their address, and combine the fields.
    xor eax, eax
    ret

.Lupdate:
    add QWORD PTR [rdi+8], 7
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
