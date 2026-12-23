section .data
    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234

    numbers     dq 10, 20, 30, 40, 50

    bit_a       db 0x3C
    bit_b       db 0x0F

section .bss
    indirect_res    resq 1
    idx_elem_2      resq 1
    elem_1          resq 1
    elem_2          resq 1
    elem_4          resq 1

    and_res         resb 1
    or_res          resb 1
    xor_res         resb 1
    not_res         resb 1

section .text
    global main

main:
    ; part 1a: load variables
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al,  [byte_data]
    mov dx,  [word_data]

    ; part 1a: subregister overlap test
    mov rax, 0x123456789ABCDEF0
    mov al,  0x55
    mov ax,  0x1122
    mov eax, 0xAABBCCDD

    ; part 2a: register and immediate addressing
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

    ; part 2b: direct & indirect addressing
    mov rax, [numbers]

    lea rbx, [numbers]
    mov rax, [rbx]
    mov [indirect_res], rax

    ; based-indexed addressing
    lea rbx, [numbers]
    mov rcx, 2
    mov rax, [rbx + rcx*8]
    mov [idx_elem_2], rax

    ; displacement + indexed addressing
    mov rcx, 1
    mov rax, [numbers + rcx*8]
    mov [elem_1], rax

    mov rcx, 2
    mov rax, [numbers + rcx*8]
    mov [elem_2], rax

    mov rcx, 4
    mov rax, [numbers + rcx*8]
    mov [elem_4], rax

    ; part 3: flags
    mov rax, 25
    sub rax, 25         ; ZF=1

    mov ax, 3
    sub ax, 5           ; CF=1, SF=1

    mov al, 127
    add al, 1           ; OF=1, SF=1

    ; part 4: bitwise ops
    mov al, [bit_a]
    and al, [bit_b]
    mov [and_res], al

    mov al, [bit_a]
    or  al, [bit_b]
    mov [or_res], al

    mov al, [bit_a]
    xor al, [bit_b]
    mov [xor_res], al

    mov al, [bit_a]
    not al
    mov [not_res], al

    xor rax, rax
    ret