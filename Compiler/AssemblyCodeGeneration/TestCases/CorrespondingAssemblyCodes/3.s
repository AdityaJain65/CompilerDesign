    .text
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $28, %esp
movl   $0,-8(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, -4(%ebp)
.L1:
movl    %esp, -12(%ebp)
movl   -4(%ebp), %ebx 
movl   %ebx, -16(%ebp) 
movl   $5,-20(%ebp) 
movl   -16(%ebp), %eax 
cmpl   -20(%ebp), %eax 
jl   .L3 
jmp   .L2 
.L2:
jmp    .L4 
.L3:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -16(%ebp)
pushl    -16(%ebp)
pushl    $fmt1
call   printf
addl   $8, %esp
movl   -4(%ebp), %ebx
movl   %ebx, -20(%ebp)
movl   $1,-24(%ebp)
movl   -20(%ebp), %eax
addl   -24(%ebp), %eax
movl   %eax, -28(%ebp)
movl   -28(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    -12(%ebp), %esp
jmp    .L1
.L4:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
movl   $0,-16(%ebp)
movl   -16(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "i = %d\n"
