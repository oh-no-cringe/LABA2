global main
extern scanf
extern printf

section .data
    fmt_in      db "%d", 0
    fmt_out_int db "%d ", 0
    fmt_out_str db "%s ", 0
    minus_str   db "-", 0

section .bss
    n       resd 1
    x       resd 1
    i       resd 1

section .text

main:
    push rbp
    mov rbp, rsp

   
    lea rdi, [rel fmt_in]
    lea rsi, [rel n]
    xor eax, eax
    call scanf

    mov dword [i], 0

.loop_numbers:
    mov eax, [i]
    cmp eax, [n]
    jge .finish

  
    lea rdi, [rel fmt_in]
    lea rsi, [rel x]
    xor eax, eax
    call scanf

    mov eax, [x]

   
    cmp eax, 10
    jl .print_minus

    ; иначе считаем количество четных цифр
    xor r8d, r8d          ; r8d = count
    mov ecx, eax          ; ecx = число

.count_digits:
    cmp ecx, 0
    je .print_count

    mov eax, ecx
    xor edx, edx
    mov ebx, 10
    div ebx               ; eax = ecx / 10, edx = ecx % 10

    ; проверка: цифра четная?
    test edx, 1
    jnz .not_even
    inc r8d

.not_even:
    mov ecx, eax
    jmp .count_digits

.print_count:
    lea rdi, [rel fmt_out_int]
    mov esi, r8d
    xor eax, eax
    call printf
    jmp .next_i

.print_minus:
    lea rdi, [rel fmt_out_str]
    lea rsi, [rel minus_str]
    xor eax, eax
    call printf

.next_i:
    inc dword [i]
    jmp .loop_numbers

.finish:
    mov eax, 0
    leave
    ret
