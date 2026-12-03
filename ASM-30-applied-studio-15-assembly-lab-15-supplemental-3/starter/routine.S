#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(recursive_total)
SYMBOL(recursive_total):
    # TODO: handle zero and preserve the current input across the recursive call.
    xor eax, eax
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
