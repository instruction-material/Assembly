#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(update_local_pair)
SYMBOL(update_local_pair):
    sub rsp, 24
    mov QWORD PTR [rsp], rdi
    mov QWORD PTR [rsp+8], rsi
    mov rdi, rsp
    call .Lupdate
    mov rax, QWORD PTR [rsp]
    xor rax, QWORD PTR [rsp+8]
    add rsp, 24
    ret

.Lupdate:
    add QWORD PTR [rdi+8], 7
    ret

#ifndef __APPLE__
.section .note.GNU-stack,"",@progbits
#endif
