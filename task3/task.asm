extern scanf, printf

section .data
    fmt_int:    db "%d", 0         ; Формат для чтения N и чисел
    fmt_str:    db "%s", 0         ; Формат для чтения числа как строки
    fmt_dash:   db "- ", 0         ; Вывод дефиса
    fmt_res:    db "%d ", 0        ; Вывод количества четных цифр
    newline:    db 10, 0           ; Перенос строки

section .bss
    n:          resd 1             ; Переменная для N
    buffer:     resb 256           ; Буфер для текущего числа

section .text
    global main

main:
    push rbp
    mov rbp, rsp

    ; 1. Читаем количество чисел N
    lea rdi, [fmt_int]
    lea rsi, [n]
    xor eax, eax
    call scanf
    
    mov ecx, [n]                   ; Загружаем N в счетчик
    test ecx, ecx
    jle .end                       ; Если N <= 0, выходим

.loop_n:
    push rcx                       ; Сохраняем счетчик цикла

    ; 2. Читаем число как строку (чтобы легко проверить длину и цифры)
    lea rdi, [fmt_str]
    lea rsi, [buffer]
    xor eax, eax
    call scanf

    ; 3. Проверяем длину строки
    lea rsi, [buffer]
    xor edx, edx                   ; Здесь будет длина (длина = количество символов)
.calc_len:
    cmp byte [rsi + rdx], 0
    je .check_len
    inc rdx
    jmp .calc_len

.check_len:
    ; Если длина == 1, это цифра -> выводим '-'
    cmp rdx, 1
    jne .count_even
    
    lea rdi, [fmt_dash]
    xor eax, eax
    call printf
    jmp .next_iter

.count_even:
    ; 4. Считаем четные цифры
    xor rbx, rbx                   ; rbx — счетчик четных цифр
    xor rcx, rcx                   ; rcx — индекс в строке
.even_loop:
    movzx eax, byte [buffer + rcx] ; Берем символ
    test al, al
    jz .print_count                ; Конец строки
    
    sub al, '0'                    ; Превращаем ASCII в число
    test al, 1                     ; Проверка на четность (младший бит)
    jnz .is_odd
    inc rbx                        ; Если четное, инкремент
.is_odd:
    inc rcx
    jmp .even_loop

.print_count:
    lea rdi, [fmt_res]
    mov rsi, rbx
    xor eax, eax
    call printf

.next_iter:
    pop rcx                        ; Восстанавливаем счетчик N
    loop .loop_n

    lea rdi, [newline]
    xor eax, eax
    call printf

.end:
    mov rsp, rbp
    pop rbp
    xor eax, eax
    ret
