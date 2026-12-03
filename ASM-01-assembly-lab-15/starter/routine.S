#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(capture_stack)
SYMBOL(capture_stack):
    # TODO: capture the parent entry, call-site and restored stack observations.
    ret

.Lrecord_child:
    mov rax, rdx
    sub rax, rsp
    mov QWORD PTR [rdi+24], rax
    mov rax, rsp
    and eax, 15
    mov QWORD PTR [rdi+32], rax
    xor edi, edi
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
