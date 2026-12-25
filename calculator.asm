; This code is just a joke
; I only wasted my time writing it.
; One thing I definitely didn't waste my time on is MythShell - https://t.me/MythShell

default rel

section .data
    usage_message: db "Usage: ./calc <number1> <operation> <number2>", 10
    usage_message_length: equ $ - usage_message
    operation_error_message: db "Unknown operation (Supported: +, -, *, /)", 10
    operation_error_message_length: equ $ - operation_error_message
    division_error_message: db "Division by zero", 10
    division_error_message_length: equ $ - division_error_message
    newline_character: db 10
    minus_sign: db '-'

section .bss
    number_output_buffer: resb 32

section .text
    global _start

parse_unsigned_integer_from_string:
    xor     eax, eax
    test    rsi, rsi
    jz      .invalid_input_error
.parse_digit_loop:
    movzx   ecx, byte [rdi]
    sub     ecx, '0'
    cmp     ecx, 9
    ja      .invalid_input_error
    imul    rax, rax, 10
    add     rax, rcx
    inc     rdi
    dec     rsi
    jnz     .parse_digit_loop
    clc
    ret
.invalid_input_error:
    stc
    ret

print_signed_integer_to_stdout:
    test    rdi, rdi
    jns     .positive_value_path
    push    rdi
    mov     eax, 1
    mov     edi, 1
    lea     rsi, [minus_sign]
    mov     edx, 1
    syscall
    pop     rdi
    neg     rdi
.positive_value_path:
    lea     rsi, [number_output_buffer + 32]
    mov     rax, rdi
    mov     rcx, 10
.extract_digit_loop:
    xor     edx, edx
    div     rcx
    add     dl, '0'
    dec     rsi
    mov     [rsi], dl
    test    rax, rax
    jnz     .extract_digit_loop
    lea     rdx, [number_output_buffer + 32]
    sub     rdx, rsi
    mov     eax, 1
    mov     edi, 1
    syscall
    mov     eax, 1
    mov     edi, 1
    lea     rsi, [newline_character]
    mov     edx, 1
    syscall
    ret

_start:
    mov     rax, [rsp]
    cmp     rax, 4
    jne     .show_usage_and_exit

    mov     rdi, [rsp + 16]
    xor     rsi, rsi
.first_argument_length_count_loop:
    cmp     byte [rdi + rsi], 0
    je      .first_argument_length_count_done
    inc     rsi
    jmp     .first_argument_length_count_loop
.first_argument_length_count_done:
    call    parse_unsigned_integer_from_string
    jc      .show_usage_and_exit
    mov     r12, rax

    mov     rdi, [rsp + 32]
    xor     rsi, rsi
.second_argument_length_count_loop:
    cmp     byte [rdi + rsi], 0
    je      .second_argument_length_count_done
    inc     rsi
    jmp     .second_argument_length_count_loop
.second_argument_length_count_done:
    call    parse_unsigned_integer_from_string
    jc      .show_usage_and_exit
    mov     r13, rax

    mov     rsi, [rsp + 24]
    movzx   eax, byte [rsi]
    cmp     al, '+'
    je      .addition_operation
    cmp     al, '-'
    je      .subtraction_operation
    cmp     al, '*'
    je      .multiplication_operation
    cmp     al, '/'
    je      .division_operation

    mov     eax, 1
    mov     edi, 1
    lea     rsi, [operation_error_message]
    mov     edx, operation_error_message_length
    syscall
    mov     eax, 60
    mov     edi, 2
    syscall

.addition_operation:
    mov     rdi, r12
    add     rdi, r13
    call    print_signed_integer_to_stdout
    jmp     .exit_successfully

.subtraction_operation:
    mov     rdi, r12
    sub     rdi, r13
    call    print_signed_integer_to_stdout
    jmp     .exit_successfully

.multiplication_operation:
    mov     rdi, r12
    imul    rdi, r13
    call    print_signed_integer_to_stdout
    jmp     .exit_successfully

.division_operation:
    test    r13, r13
    jz      .division_by_zero_error
    mov     rax, r12
    xor     rdx, rdx
    div     r13
    mov     rdi, rax
    call    print_signed_integer_to_stdout
    jmp     .exit_successfully

.division_by_zero_error:
    mov     eax, 1
    mov     edi, 1
    lea     rsi, [division_error_message]
    mov     edx, division_error_message_length
    syscall
    mov     eax, 60
    mov     edi, 3
    syscall

.show_usage_and_exit:
    mov     eax, 1
    mov     edi, 1
    lea     rsi, [usage_message]
    mov     edx, usage_message_length
    syscall
    mov     eax, 60
    mov     edi, 1
    syscall

.exit_successfully:
    mov     eax, 60
    xor     edi, edi
    syscall

section .note.GNU-stack noalloc noexec nowrite progbits
