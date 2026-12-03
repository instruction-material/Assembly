#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(add_four)
SYMBOL(add_four):
    movdqu xmm0, XMMWORD PTR [rdi]
    movdqu xmm1, XMMWORD PTR [rsi]
    paddd xmm0, xmm1
    movdqu XMMWORD PTR [rdx], xmm0
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
