    .text
    .globl printPascal
printPascal:
pushl   %ebp
movl    %esp, %ebp
subl    $16, %esp
pushl    $1
movl   -20(%ebp), %ebx
movl   %ebx, -4(%ebp)
.L1:
pushl    %esp
pushl    -4(%ebp) 
pushl    8(%ebp) 
movl   -28(%ebp), %eax 
cmpl   -32(%ebp), %eax 
jle   .L3 
jmp   .L2 
.L2:
jmp    .L4 
.L3:
movl    -24(%ebp), %esp
pushl    %esp
pushl    $1
movl   -28(%ebp), %ebx
movl   %ebx, -8(%ebp)
.L5:
pushl    %esp
pushl    -8(%ebp) 
pushl    8(%ebp) 
pushl    -4(%ebp) 
movl   -40(%ebp), %eax 
subl   -44(%ebp), %eax 
pushl    %eax 
movl   -36(%ebp), %eax 
cmpl   -48(%ebp), %eax 
jle   .L7 
jmp   .L6 
.L6:
jmp    .L8 
.L7:
movl    -32(%ebp), %esp
pushl    %esp
pushl    $fmt1
call   printf
addl   $4, %esp
pushl    -8(%ebp)
pushl    $1
movl   -36(%ebp), %eax
addl   -40(%ebp), %eax
pushl    %eax
movl   -44(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl    -32(%ebp), %esp
jmp    .L5
.L8:
movl    -32(%ebp), %esp
pushl    %esp
pushl    $1
movl   -36(%ebp), %ebx
movl   %ebx, -12(%ebp)
pushl    $1
movl   -40(%ebp), %ebx
movl   %ebx, -16(%ebp)
.L9:
pushl    %esp
pushl    -16(%ebp) 
pushl    -4(%ebp) 
movl   -48(%ebp), %eax 
cmpl   -52(%ebp), %eax 
jle   .L11 
jmp   .L10 
.L10:
jmp    .L12 
.L11:
movl    -44(%ebp), %esp
pushl    %esp
pushl    %esp
pushl    -12(%ebp) 
pushl    $10 
movl   -52(%ebp), %eax 
cmpl   -56(%ebp), %eax 
jl   .L14 
jmp   .L13 
.L13:
jmp    .L15 
.L14:
movl    -48(%ebp), %esp
pushl    %esp
pushl    -12(%ebp)
pushl    -52(%ebp)
pushl    $fmt2
call   printf
addl   $8, %esp
jmp   .L16
.L15:
movl    -48(%ebp), %esp
pushl    %esp
pushl    -12(%ebp)
pushl    -52(%ebp)
pushl    $fmt3
call   printf
addl   $8, %esp
.L16:
movl    -48(%ebp), %esp
pushl    %esp
pushl    -12(%ebp)
pushl    -4(%ebp)
pushl    -16(%ebp)
movl   -56(%ebp), %eax
subl   -60(%ebp), %eax
pushl    %eax
movl   -52(%ebp), %eax
imull   -64(%ebp), %eax
pushl    %eax
pushl    -16(%ebp)
movl   -68(%ebp), %eax
cdq
idivl   -72(%ebp), %eax
pushl    %eax
movl   -76(%ebp), %ebx
movl   %ebx, -12(%ebp)
pushl    -16(%ebp)
pushl    $1
movl   -80(%ebp), %eax
addl   -84(%ebp), %eax
pushl    %eax
movl   -88(%ebp), %ebx
movl   %ebx, -16(%ebp)
movl    -44(%ebp), %esp
jmp    .L9
.L12:
movl    -44(%ebp), %esp
pushl    %esp
pushl    $fmt4
call   printf
addl   $4, %esp
pushl    -4(%ebp)
pushl    $1
movl   -48(%ebp), %eax
addl   -52(%ebp), %eax
pushl    %eax
movl   -56(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    -24(%ebp), %esp
jmp    .L1
.L4:
movl    -24(%ebp), %esp
pushl    %esp
pushl    $0
movl   -28(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl    $0, %esp
pushl    $6
pushl    -4(%ebp)
call   printPascal
addl   $4, %esp
pushl    $0
movl   -8(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "  "
fmt2:   .asciz "   %d"
fmt3:   .asciz "  %d"
fmt4:   .asciz "\n"
