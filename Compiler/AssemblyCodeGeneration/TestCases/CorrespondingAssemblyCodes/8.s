    .text
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $44, %esp
movl    %esp, -8(%ebp)
movl   $1,-12(%ebp) 
movl   $0,-16(%ebp) 
movl   -12(%ebp), %eax 
cmpl   -16(%ebp), %eax 
jg   .L2 
jmp   .L1 
.L1:
jmp    .L3 
.L2:
movl    -8(%ebp), %esp
movl    %esp, -8(%ebp)
movl    %esp, -12(%ebp)
movl   $2,-16(%ebp) 
movl   $0,-20(%ebp) 
movl   -16(%ebp), %eax 
cmpl   -20(%ebp), %eax 
jl   .L5 
jmp   .L4 
.L4:
jmp    .L6 
.L5:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
pushl    $fmt1
call   printf
addl   $4, %esp
jmp   .L7
.L6:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
movl    %esp, -16(%ebp)
movl   $3,-20(%ebp) 
movl   $0,-24(%ebp) 
movl   -20(%ebp), %eax 
cmpl   -24(%ebp), %eax 
jg   .L9 
jmp   .L8 
.L8:
jmp    .L10 
.L9:
movl    -16(%ebp), %esp
movl    %esp, -16(%ebp)
movl    %esp, -20(%ebp)
movl   $0,-24(%ebp) 
movl   $0,-28(%ebp) 
movl   -24(%ebp), %eax 
cmpl   -28(%ebp), %eax 
je   .L12 
jmp   .L11 
.L11:
jmp    .L13 
.L12:
movl    -20(%ebp), %esp
movl    %esp, -20(%ebp)
movl   $3,-24(%ebp)
movl   -24(%ebp), %ebx
movl   %ebx, -4(%ebp)
.L14:
movl    %esp, -28(%ebp)
movl   -4(%ebp), %ebx 
movl   %ebx, -32(%ebp) 
movl   -4(%ebp), %ebx 
movl   %ebx, -36(%ebp) 
movl   -32(%ebp), %eax 
imull   -36(%ebp), %eax 
movl   %eax, -40(%ebp) 
movl   $6561,-44(%ebp) 
movl   -40(%ebp), %eax 
cmpl   -44(%ebp), %eax 
jle   .L16 
jmp   .L15 
.L15:
jmp    .L17 
.L16:
movl    -28(%ebp), %esp
movl    %esp, -28(%ebp)
pushl    $fmt2
call   printf
addl   $4, %esp
movl   -4(%ebp), %ebx
movl   %ebx, -32(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -36(%ebp)
movl   -32(%ebp), %eax
imull   -36(%ebp), %eax
movl   %eax, -40(%ebp)
movl   -40(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    -28(%ebp), %esp
jmp    .L14
.L17:
movl    -28(%ebp), %esp
movl    %esp, -28(%ebp)
.L13:
movl    -20(%ebp), %esp
movl    %esp, -20(%ebp)
.L10:
movl    -16(%ebp), %esp
movl    %esp, -16(%ebp)
.L7:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
.L3:
movl    -8(%ebp), %esp
movl    %esp, -8(%ebp)
movl   $0,-12(%ebp)
movl   -12(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "No printing\n"
fmt2:   .asciz "I love 3s\n"
