section .data
    value_a dq 100
    value_b dq 250
    value_c dq 500
    byte_data db 0x3A
    word_data dw 0x1234
    numbers dq 10, 20, 30, 40, 50
    bit_a db 0x3C
    bit_b db 0x0F
    
    section .bss
    direct_result resq 1
    indirect_result resq 1
    second_result resq 1
    third_result resq 1
    fifth_result resq 1
    and_result resb 1
    or_result  resb 1
    xor_result resb 1
    not_result resb 1
    
    section .text
    global main

main:
    push rbp
    mov rbp, rsp
    push rbx

    mov rax, [rel value_a]
    mov rbx, [rel value_b]
    mov rcx, [rel value_c]

    mov al, [rel byte_data]
    mov dx, [rel word_data]
    
    ; Register relationships
    mov rax, 0x123456789ABCDEF0
    mov al, 0x55
    mov ax, 0x1122
    mov eax, 0xAABBCCDD

    ; Register and immediate addressing
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

    ; Direct addressing
    mov rax, [rel numbers]
    mov [rel direct_result], rax

    ; Register indirect addressing
    lea rbx, [rel numbers]
    mov rax, [rbx]
    mov [rel indirect_result], rax
    
        ; Displacement addressing
    mov rax, [rbx + 8]
    mov [rel second_result], rax

    ; Based-indexed addressing
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [rel third_result], rax

    ; Indexed addressing with displacement
    mov rax, [rbx + rcx*8 + 16]
    mov [rel fifth_result], rax
    
    ; Zero Flag
    mov rax, 25
    sub rax, 25
    
    ; Carry and Sign Flags
    mov ax, 3
    sub ax, 5
    
    ; Overflow Flag
    mov al, 127
    add al, 1
    
    ; AND operation
    mov al, [rel bit_a]
    and al, [rel bit_b]
    mov [rel and_result], al
    
    ; OR operation
    mov al, [rel bit_a]
    or al, [rel bit_b]
    mov [rel or_result], al
    
    ; XOR operation
    mov al, [rel bit_a]
    xor al, [rel bit_b]
    mov [rel xor_result], al
    
    ; NOT operation
    mov al, [rel bit_a]
    not al
    mov [rel not_result], al

    xor eax, eax
    pop rbx
    pop rbp
    ret