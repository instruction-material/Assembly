#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(call_symbol)
SYMBOL(call_symbol):
    # Keep the incoming argument in EDI.
    # TODO: Align the stack, call route_weight, restore the stack, and add five.
    mov eax, edi
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
