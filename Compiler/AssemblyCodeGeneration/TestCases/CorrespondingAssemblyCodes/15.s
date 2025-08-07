    .text
    .globl gcd
gcd:
pushl   %ebp
movl    %esp, %ebp
subl    $16, %esp
pushl    $1
movl   -20(%ebp), %ebx
movl   %ebx, -8(%ebp)
pushl    %esp
pushl    8(%ebp) 
pushl    12(%ebp) 
movl   -28(%ebp), %eax 
cmpl   -32(%ebp), %eax 
jl   .L2 
jmp   .L1 
.L1:
jmp    .L3 
.L2:
movl    -24(%ebp), %esp
pushl    %esp
pushl    8(%ebp)
movl   -28(%ebp), %ebx
movl   %ebx, -4(%ebp)
jmp   .L4
.L3:
movl    -24(%ebp), %esp
pushl    %esp
pushl    12(%ebp)
movl   -28(%ebp), %ebx
movl   %ebx, -4(%ebp)
.L4:
movl    -24(%ebp), %esp
pushl    %esp
.L5:
pushl    %esp
pushl    -8(%ebp) 
pushl    $1 
movl   -32(%ebp), %eax 
cmpl   -36(%ebp), %eax 
je   .L7 
jmp   .L6 
.L7:
pushl    -4(%ebp) 
pushl    $0 
movl   -40(%ebp), %eax 
cmpl   -44(%ebp), %eax 
jg   .L8 
jmp   .L6 
.L6:
jmp    .L9 
.L8:
movl    -28(%ebp), %esp
pushl    %esp
pushl    8(%ebp)
pushl    -4(%ebp)
movl   -32(%ebp), %eax
cdq
idivl   -36(%ebp), %eax
pushl    %eax
movl   -40(%ebp), %ebx
movl   %ebx, -12(%ebp)
pushl    12(%ebp)
pushl    -4(%ebp)
movl   -44(%ebp), %eax
cdq
idivl   -48(%ebp), %eax
pushl    %eax
movl   -52(%ebp), %ebx
movl   %ebx, -16(%ebp)
pushl    %esp
pushl    -12(%ebp) 
pushl    -4(%ebp) 
movl   -60(%ebp), %eax 
imull   -64(%ebp), %eax 
pushl    %eax 
pushl    8(%ebp) 
movl   -68(%ebp), %eax 
cmpl   -72(%ebp), %eax 
je   .L13 
jmp   .L10 
.L10:
jmp    .L12 
.L13:
pushl    -16(%ebp) 
pushl    -4(%ebp) 
movl   -76(%ebp), %eax 
imull   -80(%ebp), %eax 
pushl    %eax 
pushl    12(%ebp) 
movl   -84(%ebp), %eax 
cmpl   -88(%ebp), %eax 
je   .L14 
jmp   .L11 
.L11:
jmp    .L12 
.L12:
jmp    .L15 
.L14:
movl    -56(%ebp), %esp
pushl    %esp
pushl    $0
movl   -60(%ebp), %ebx
movl   %ebx, -8(%ebp)
.L15:
movl    -56(%ebp), %esp
pushl    %esp
pushl    -4(%ebp)
pushl    $1
movl   -60(%ebp), %eax
subl   -64(%ebp), %eax
pushl    %eax
movl   -68(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    -28(%ebp), %esp
jmp    .L5
.L9:
movl    -28(%ebp), %esp
pushl    %esp
pushl    %esp
pushl    -8(%ebp) 
pushl    $0 
movl   -36(%ebp), %eax 
cmpl   -40(%ebp), %eax 
je   .L17 
jmp   .L16 
.L16:
jmp    .L18 
.L17:
movl    -32(%ebp), %esp
pushl    %esp
pushl    -4(%ebp)
pushl    $1
movl   -36(%ebp), %eax
addl   -40(%ebp), %eax
pushl    %eax
movl   -44(%ebp), %ebx
movl   %ebx, -4(%ebp)
.L18:
movl    -32(%ebp), %esp
pushl    %esp
pushl    -4(%ebp)
movl   -36(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl    $8, %esp
pushl    $98
movl   -12(%ebp), %ebx
movl   %ebx, -4(%ebp)
pushl    $56
movl   -16(%ebp), %ebx
movl   %ebx, -8(%ebp)
pushl    -4(%ebp)
pushl    -8(%ebp)
pushl    -4(%ebp)
pushl    -8(%ebp)
pushl    -32(%ebp)
pushl    -28(%ebp)
call   gcd
addl   $8, %esp
pushl   %eax
pushl    -36(%ebp)
pushl    -24(%ebp)
pushl    -20(%ebp)
pushl    $fmt1
call   printf
addl   $16, %esp
pushl    $0
movl   -40(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "GCD of %d and %d is %d\n"
