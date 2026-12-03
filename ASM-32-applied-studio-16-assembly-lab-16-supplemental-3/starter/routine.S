#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(invoke_adjusted)
SYMBOL(invoke_adjusted):
    # TODO: move the callback out of RSI, pass the offset, and call once.
    xor eax, eax
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
