    .text
    .globl prime
prime:
pushl   %ebp
movl    %esp, %ebp
subl    $12, %esp
pushl    $2
movl   -16(%ebp), %ebx
movl   %ebx, -4(%ebp)
pushl    $1
movl   -20(%ebp), %ebx
movl   %ebx, -12(%ebp)
.L1:
pushl    %esp
pushl    -4(%ebp) 
pushl    -4(%ebp) 
movl   -28(%ebp), %eax 
imull   -32(%ebp), %eax 
pushl    %eax 
pushl    8(%ebp) 
movl   -36(%ebp), %eax 
cmpl   -40(%ebp), %eax 
jl   .L3 
jmp   .L2 
.L2:
jmp    .L4 
.L3:
movl    -24(%ebp), %esp
pushl    %esp
pushl    8(%ebp)
pushl    -4(%ebp)
movl   -28(%ebp), %eax
cdq
idivl   -32(%ebp), %eax
pushl    %eax
movl   -36(%ebp), %ebx
movl   %ebx, -8(%ebp)
pushl    %esp
pushl    -8(%ebp) 
pushl    -4(%ebp) 
movl   -44(%ebp), %eax 
imull   -48(%ebp), %eax 
pushl    %eax 
pushl    8(%ebp) 
movl   -52(%ebp), %eax 
cmpl   -56(%ebp), %eax 
je   .L6 
jmp   .L5 
.L5:
jmp    .L7 
.L6:
movl    -40(%ebp), %esp
pushl    %esp
pushl    $0
movl   -44(%ebp), %ebx
movl   %ebx, -12(%ebp)
.L7:
movl    -40(%ebp), %esp
pushl    %esp
pushl    -4(%ebp)
pushl    $1
movl   -44(%ebp), %eax
addl   -48(%ebp), %eax
pushl    %eax
movl   -52(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    -24(%ebp), %esp
jmp    .L1
.L4:
movl    -24(%ebp), %esp
pushl    %esp
pushl    -12(%ebp)
movl   -28(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl    $8, %esp
pushl    $100
movl   -12(%ebp), %ebx
movl   %ebx, -4(%ebp)
pushl    $2
movl   -16(%ebp), %ebx
movl   %ebx, -8(%ebp)
.L8:
pushl    %esp
pushl    -8(%ebp) 
pushl    -4(%ebp) 
movl   -24(%ebp), %eax 
cmpl   -28(%ebp), %eax 
jl   .L10 
jmp   .L9 
.L9:
jmp    .L11 
.L10:
movl    -20(%ebp), %esp
pushl    %esp
pushl    %esp
pushl    -8(%ebp) 
pushl    -28(%ebp) 
call   prime 
addl   $4, %esp 
pushl   %eax 
pushl    $1 
movl   -32(%ebp), %eax 
cmpl   -36(%ebp), %eax 
je   .L13 
jmp   .L12 
.L12:
jmp    .L14 
.L13:
movl    -24(%ebp), %esp
pushl    %esp
pushl    -8(%ebp)
pushl    -28(%ebp)
pushl    $fmt1
call   printf
addl   $8, %esp
.L14:
movl    -24(%ebp), %esp
pushl    %esp
pushl    -8(%ebp)
pushl    $1
movl   -28(%ebp), %eax
addl   -32(%ebp), %eax
pushl    %eax
movl   -36(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl    -20(%ebp), %esp
jmp    .L8
.L11:
movl    -20(%ebp), %esp
pushl    %esp
pushl    $0
movl   -24(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "%d\n"
