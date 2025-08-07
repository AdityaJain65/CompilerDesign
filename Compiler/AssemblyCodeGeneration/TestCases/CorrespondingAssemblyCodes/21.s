    .text
    .globl fib
fib:
pushl   %ebp
movl    %esp, %ebp
subl   $44, %esp
movl    %esp, -4(%ebp)
movl   8(%ebp), %ebx 
movl   %ebx, -8(%ebp) 
movl   $0,-12(%ebp) 
movl   -8(%ebp), %eax 
cmpl   -12(%ebp), %eax 
je   .L2 
jmp   .L1 
.L1:
jmp    .L3 
.L2:
movl    -4(%ebp), %esp
movl    %esp, -4(%ebp)
movl   $0,-8(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, 8(%ebp)
jmp   .L4
.L3:
movl    -4(%ebp), %esp
movl    %esp, -4(%ebp)
movl    %esp, -8(%ebp)
movl   8(%ebp), %ebx 
movl   %ebx, -12(%ebp) 
movl   $1,-16(%ebp) 
movl   -12(%ebp), %eax 
cmpl   -16(%ebp), %eax 
je   .L6 
jmp   .L5 
.L5:
jmp    .L7 
.L6:
movl    -8(%ebp), %esp
movl    %esp, -8(%ebp)
movl   $1,-12(%ebp)
movl   -12(%ebp), %ebx
movl   %ebx, 8(%ebp)
jmp   .L8
.L7:
movl    -8(%ebp), %esp
movl    %esp, -8(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -12(%ebp)
movl   $1,-16(%ebp)
movl   -12(%ebp), %eax
subl   -16(%ebp), %eax
movl   %eax, -20(%ebp)
pushl    -20(%ebp)
call   fib
addl   $4, %esp
movl   %eax, -24(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -28(%ebp)
movl   $2,-32(%ebp)
movl   -28(%ebp), %eax
subl   -32(%ebp), %eax
movl   %eax, -36(%ebp)
pushl    -36(%ebp)
call   fib
addl   $4, %esp
movl   %eax, -40(%ebp)
movl   -24(%ebp), %eax
addl   -40(%ebp), %eax
movl   %eax, -44(%ebp)
movl   -44(%ebp), %ebx
movl   %ebx, 8(%ebp)
.L8:
movl    -8(%ebp), %esp
movl    %esp, -8(%ebp)
.L4:
movl    -4(%ebp), %esp
movl    %esp, -4(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl   -8(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $44, %esp
movl   $0,-12(%ebp)
movl   -12(%ebp), %ebx
movl   %ebx, -4(%ebp)
.L9:
movl    %esp, -16(%ebp)
movl   -4(%ebp), %ebx 
movl   %ebx, -20(%ebp) 
movl   $11,-24(%ebp) 
movl   -20(%ebp), %eax 
cmpl   -24(%ebp), %eax 
jl   .L11 
jmp   .L10 
.L10:
jmp    .L12 
.L11:
movl    -16(%ebp), %esp
movl    %esp, -16(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -20(%ebp)
pushl    -20(%ebp)
call   fib
addl   $4, %esp
movl   %eax, -24(%ebp)
movl   -24(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, -32(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -28(%ebp)
pushl    -32(%ebp)
pushl    -28(%ebp)
pushl    $fmt1
call   printf
addl   $12, %esp
movl   -4(%ebp), %ebx
movl   %ebx, -36(%ebp)
movl   $1,-40(%ebp)
movl   -36(%ebp), %eax
addl   -40(%ebp), %eax
movl   %eax, -44(%ebp)
movl   -44(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    -16(%ebp), %esp
jmp    .L9
.L12:
movl    -16(%ebp), %esp
movl    %esp, -16(%ebp)
movl   $0,-20(%ebp)
movl   -20(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "fib %d = %d\n"
