extern realloc
extern free



section .text
global init_v
global delete_v
global resize_v
global get_element_v
global push_v
global pop_v
global size_v

init_v:
        push rbp
        mov rbp, rsp
        ;push rax
        push rbx
        push rcx
        push rdx
        push r8
        push r9
        push r10
        push r11
        push r12
        push r13
        push r14
        push r15
        ;ENTER YOUR CODE HERE, DO NOT MODIFY EXTERNAL CODE
        mov QWORD[rdi ], 0x0
        mov QWORD[rdi + 8], 0x0
        mov QWORD[rdi + 16], 0
        ;mov rcx, rdi
        ;mov r8, rsi
        ;mov rdi, format
        ;mov rsi, 1
        ;call printf
        ;mov rdi, rcx
        ;mov rsi, 8
        ;//
        pop r15
        pop r14
        pop r13
        pop r12
        pop r11
        pop r10
        pop r9
        pop r8
        pop rdx
        pop rcx
        pop rbx
        mov rsp, rbp
        pop rbp
        ret

delete_v:
        push rbp
        mov rbp, rsp
        ;push rax
        push rbx
        push rcx
        push rdx
        push r8
        push r9
        push r10
        push r11
        push r12
        push r13
        push r14
        push r15
        ;ENTER YOUR CODE HERE, DO NOT MODIFY EXTERNAL CODE
        push rdi
        mov rdi,  QWORD[rdi + 16]
        call free
        pop rdi
        mov QWORD[rdi ], 0x0
        mov QWORD[rdi + 16], 0x0
        pop r15
        pop r14
        pop r13
        pop r12
        pop r11
        pop r10
        pop r9
        pop r8
        pop rdx
        pop rcx
        pop rbx
        mov rsp, rbp
        pop rbp
        ret

resize_v:
        push rbp
        mov rbp, rsp
        ;push rax
        push rbx
        push rcx
        push rdx
        push r8
        push r9
        push r10
        push r11
        push r12
        push r13
        push r14
        push r15
        ;ENTER YOUR CODE HERE, DO NOT MODIFY EXTERNAL CODE
        mov [rdi], rsi
        mov r15, rdi
        shl rsi, 3
        mov rdi, [rdi+16]
        call realloc
        mov rdi, r15
        mov [rdi+16], rax 

        pop r15
        pop r14
        pop r13
        pop r12
        pop r11
        pop r10
        pop r9
        pop r8
        pop rdx
        pop rcx
        pop rbx
        mov rsp, rbp
        pop rbp
        ret

get_element_v:
        push rbp
        mov rbp, rsp
        ;push rax
        push rbx
        push rcx
        push rdx
        push r8
        push r9
        push r10
        push r11
        push r12
        push r13
        push r14
        push r15
        ; ENTER YOUR CODE HERE, DO NOT MODIFY EXTERNAL CODE
        mov r9, rsi;the index we need
        mov rcx, [rdi + 16]
        shl r9, 3
        add rcx, r9
        mov rax, rcx
        pop r15
        pop r14
        pop r13
        pop r12
        pop r11
        pop r10
        pop r9
        pop r8
        pop rdx
        pop rcx
        pop rbx
        mov rsp, rbp
        pop rbp
        ret

push_v:
        push rbp
        mov rbp, rsp
        ;push rax
        push rbx
        push rcx
        push rdx
        push r8
        push r9
        push r10
        push r11
        push r12
        push r13
        push r14
        push r15
        ;ENTER YOUR CODE HERE, DO NOT MODIFY EXTERNAL CODE
        mov rax, [rdi + 8];size
        mov rbx, [rdi ];buff_size
        mov rcx, [rdi + 16]
        mov r15, rsi
        cmp rax, rbx
        je label
        mov r8, rax
        shl r8, 3
        add rcx, r8
        mov r14, rcx
        mov r11, rsi
        mov QWORD[r14], r11
        inc rax
        mov QWORD[rdi + 8], rax        
        pop r15
        pop r14
        pop r13
        pop r12
        pop r11
        pop r10
        pop r9
        pop r8
        pop rdx
        pop rcx
        pop rbx
        mov rsp, rbp
        pop rbp
        ret

pop_v:
        push rbp
        mov rbp, rsp
        ;push rax
        push rbx
        push rcx
        push rdx
        push r8
        push r9
        push r10
        push r11
        push r12
        push r13
        push r14
        push r15
        ; ENTER YOUR CODE HERE, DO NOT MODIFY EXTERNAL CODE
        mov rax, [rdi + 8];size
        mov rbx, [rdi ];buff_size
        mov rcx, [rdi + 16]
        mov r15, rax
        mov r12, rax
        sub r12, 2
        dec r15
        shl r15, 3
        add rcx, r15
        mov r14, [rcx ]
        mov rax, r14 
        mov [rdi + 8], r12
        pop r15
        pop r14
        pop r13
        pop r12
        pop r11
        pop r10
        pop r9
        pop r8
        pop rdx
        pop rcx
        pop rbx
        mov rsp, rbp
        pop rbp
        ret

size_v:
        push rbp
        mov rbp, rsp
        ;push rax
        push rbx
        push rcx
        push rdx
        push r8
        push r9
        push r10
        push r11
        push r12
        push r13
        push r14
        push r15
        ; ENTER YOUR CODE HERE, DO NOT MODIFY EXTERNAL CODE
        mov rax, [rdi+8]; size
        pop r15
        pop r14
        pop r13
        pop r12
        pop r11
        pop r10
        pop r9
        pop r8
        pop rdx
        pop rcx
        pop rbx
        mov rsp, rbp
        pop rbp
        ret
        
label:
        mov rsi,rbx
        imul rsi, rsi, 2
        inc rsi
        call resize_v
        mov rsi, r15
        mov r11, [rdi + 8] ;size
        mov rcx, [rdi + 16]
        shl r11, 3
        add rcx, r11
        mov QWORD[rcx], rsi
        shr r11, 3
        inc r11 
        mov QWORD[rdi + 8], r11
        pop r15
        pop r14
        pop r13
        pop r12
        pop r11
        pop r10
        pop r9
        pop r8
        pop rdx
        pop rcx
        pop rbx
        mov rsp, rbp
        pop rbp
        ret