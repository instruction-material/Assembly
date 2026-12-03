#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(add_four)
SYMBOL(add_four):
    # TODO: load both packed inputs, add their four lanes, and store the result.
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
