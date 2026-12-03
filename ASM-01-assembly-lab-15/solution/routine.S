#ifdef __APPLE__
#define SYMBOL(name) _##name
#else
#define SYMBOL(name) name
#endif

.intel_syntax noprefix
.text
.globl SYMBOL(capture_stack)
SYMBOL(capture_stack):
    mov rdx, rsp
    mov rax, rsp
    and eax, 15
    mov QWORD PTR [rdi], rax
    push rbp
    mov rbp, rsp
    sub rsp, 16
    mov QWORD PTR [rbp-8], rdi

    mov rax, rdx
    sub rax, rsp
    mov QWORD PTR [rdi+8], rax
    mov rax, rsp
    and eax, 15
    mov QWORD PTR [rdi+16], rax
    call .Lrecord_child

    mov rdi, QWORD PTR [rbp-8]
    mov rsp, rbp
    pop rbp
    mov rax, rsp
    and eax, 15
    mov QWORD PTR [rdi+40], rax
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
