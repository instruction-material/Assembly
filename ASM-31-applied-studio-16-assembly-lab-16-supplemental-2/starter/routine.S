#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(mixed_total)
SYMBOL(mixed_total):
    # TODO: widen each input from its declared width before adding.
    xor eax, eax
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
