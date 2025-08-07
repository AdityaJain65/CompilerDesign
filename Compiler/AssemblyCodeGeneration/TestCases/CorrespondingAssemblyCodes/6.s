   .bss
global_int:  .space 4
    .text
    .globl sideEffect
sideEffect:
pushl   %ebp
movl    %esp, %ebp
subl   $16, %esp
movl   global_int, %ebx
movl   %ebx, -4(%ebp)
movl   $1,-8(%ebp)
movl   -4(%ebp), %eax
addl   -8(%ebp), %eax
movl   %eax, -12(%ebp)
movl   -12(%ebp), %ebx
movl   %ebx, global_int
movl   $0,-16(%ebp)
movl   -16(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl factorial
factorial:
pushl   %ebp
movl    %esp, %ebp
subl   $32, %esp
movl    %esp, -8(%ebp)
movl   8(%ebp), %ebx 
movl   %ebx, -12(%ebp) 
movl   $0,-16(%ebp) 
movl   -12(%ebp), %eax 
cmpl   -16(%ebp), %eax 
je   .L2 
jmp   .L1 
.L1:
jmp    .L3 
.L2:
movl    -8(%ebp), %esp
movl    %esp, -8(%ebp)
movl   $1,-12(%ebp)
movl   -12(%ebp), %ebx
movl   %ebx, -4(%ebp)
jmp   .L4
.L3:
movl    -8(%ebp), %esp
movl    %esp, -8(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -12(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -16(%ebp)
movl   $1,-20(%ebp)
movl   -16(%ebp), %eax
subl   -20(%ebp), %eax
movl   %eax, -24(%ebp)
pushl    -24(%ebp)
call   factorial
addl   $4, %esp
movl   %eax, -28(%ebp)
movl   -12(%ebp), %eax
imull   -28(%ebp), %eax
movl   %eax, -32(%ebp)
movl   -32(%ebp), %ebx
movl   %ebx, -4(%ebp)
.L4:
movl    -8(%ebp), %esp
movl    %esp, -8(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -12(%ebp)
movl   -12(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $44, %esp
movl   $10,-8(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl   $0,-12(%ebp)
movl   -12(%ebp), %ebx
movl   %ebx, global_int
.L5:
movl    %esp, -16(%ebp)
call   sideEffect 
movl   %eax, -20(%ebp) 
movl   $0,-24(%ebp) 
movl   -20(%ebp), %eax 
cmpl   -24(%ebp), %eax 
jg   .L8 
jmp   .L6 
.L6:
movl    -16(%ebp), %esp
movl    %esp, -16(%ebp)
movl   -4(%ebp), %ebx 
movl   %ebx, -20(%ebp) 
movl   $0,-24(%ebp) 
movl   -20(%ebp), %eax 
cmpl   -24(%ebp), %eax 
jge   .L8 
jmp   .L7 
.L7:
jmp    .L9 
.L8:
movl    -16(%ebp), %esp
movl    %esp, -16(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -24(%ebp)
pushl    -24(%ebp)
call   factorial
addl   $4, %esp
movl   %eax, -28(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -20(%ebp)
pushl    -28(%ebp)
pushl    -20(%ebp)
pushl    $fmt1
call   printf
addl   $12, %esp
movl   global_int, %ebx
movl   %ebx, -32(%ebp)
pushl    -32(%ebp)
pushl    $fmt2
call   printf
addl   $8, %esp
movl   -4(%ebp), %ebx
movl   %ebx, -36(%ebp)
movl   $1,-40(%ebp)
movl   -36(%ebp), %eax
subl   -40(%ebp), %eax
movl   %eax, -44(%ebp)
movl   -44(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    -16(%ebp), %esp
jmp    .L5
.L9:
movl    -16(%ebp), %esp
movl    %esp, -16(%ebp)
movl   $0,-20(%ebp)
movl   -20(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "Factorial of %d is %d\n"
fmt2:   .asciz "Global_int = %d\n"
