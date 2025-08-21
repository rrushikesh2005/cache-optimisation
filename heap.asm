extern init_v
extern pop_v
extern push_v
extern size_v
extern get_element_v
extern resize_v
extern delete_v

section .text
global init_h
global delete_h
global size_h
global insert_h
global get_max
global pop_max
global heapify
global heapsort

init_h:
        push rbp
        mov rbp, rsp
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
        call init_v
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

delete_h:
        push rbp
        mov rbp, rsp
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
        call delete_v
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


size_h:
        push rbp
        mov rbp, rsp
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
        call size_v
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


insert_h:
        push rbp
        mov rbp, rsp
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
        mov rbx, [rdi + 8]  ;currentindex
        mov rcx, [rdi + 16]
        call push_v
        cmp rbx, 0
        jg loop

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

get_max:
        push rbp
        mov rbp, rsp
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
        mov rbx, [rdi + 16]
        mov rax, [rbx ]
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

pop_max:
        push rbp
        mov rbp, rsp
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
        mov rbx,  [rdi + 8]
        mov rdx, [rdi + 16]
        mov r8, rbx
        mov r9, rdx
        mov rax, [r9]
        sub r8, 1
        shl r8, 3
        add r8, rdx
        mov r10, [r8]
        mov QWORD[r8], rax
        mov QWORD[r9], r10
        sub rbx, 1
        mov r15, 0

loop2:
        mov r12, r15
        mov r11, r15
        mov r14, r15 ;largest index
        shl r12, 1 ;left index
        shl r11, 1 ;right index
        add r12, 1
        add r11, 2
        cmp r12, rbx
        jl if_1

if_2:
        cmp r11, rbx
        jl if_3
if_4:
        cmp r15, r14
        jne if_5

        mov QWORD[rdi + 8], rbx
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

heapify:
        push rbp
        mov rbp, rsp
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

heapsort:
        push rbp
        mov rbp, rsp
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
loop1:
        mov r11, r8
        mov r12, r9;store r9 in r12
        mov r13, rbx;rbx in r13
        imul r12, 8
        add r12, rdx
        mov QWORD[r12 ], rcx
        imul r13, 8
        add r13, rdx
        mov QWORD[r13 ], r11
        mov rbx, r9
        cmp rbx, 0
        jg loop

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

if_1:
        mov r8, r12
        shl r8, 3
        add r8, rdx
        mov r8, [r8]
        mov r10, r14
        shl r10, 3
        add r10, rdx
        mov r10, [r10]
        cmp r8, r10
        jg a1
        jmp if_2 

a1:
        mov r14, r12
        jmp if_2

if_3:
        mov r9, r11
        shl r9, 3
        add r9, rdx
        mov r9, [r9]
        mov r10, r14
        shl r10, 3
        add r10, rdx
        mov r10, [r10]
        cmp r9, r10
        jg a2
        jmp if_4

a2:
        mov r14, r11
        jmp if_4

if_5:
        mov r8, r15
        mov r9, r14
        shl r8, 3
        shl r9, 3
        add r8, rdx
        add r9, rdx
        mov r10, [r8]
        mov r13, [r9]
        mov QWORD[r8], r13
        mov QWORD[r9], r10
        mov r15, r14
        jmp loop2 

        
loop:

        mov rcx, rbx
        mov r9, rbx
        sub r9, 1
        shr r9, 1;parent index
        mov r8, r9
        mov rdx, [rdi + 16]
        imul rcx, 8
        imul r8, 8
        add rcx, rdx
        add r8, rdx
        mov rcx, [rcx];element corresponding to currentindex
        mov r8, [r8];element corresponding to parentvalue
        cmp r8, rcx
        jl loop1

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