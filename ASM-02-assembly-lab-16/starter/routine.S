#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(summarize_pair)
SYMBOL(summarize_pair):
    # TODO: widen the signed inputs and write both 64-bit report fields.
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
