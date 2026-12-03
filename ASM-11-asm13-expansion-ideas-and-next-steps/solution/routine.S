#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(call_symbol)
SYMBOL(call_symbol):
    sub rsp, 8
    call SYMBOL(route_weight)
    add rsp, 8
    add eax, 5
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
