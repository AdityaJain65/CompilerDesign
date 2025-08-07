   .bss
string:  .space 6
    .text
    .globl swap
swap:
pushl   %ebp
movl    %esp, %ebp
subl   $41, %esp
movl   $0,-5(%ebp)
movl   12(%ebp), %ebx
movl   %ebx, -9(%ebp)
leal    8(%ebp), %eax
movl   0(%eax), %eax
addl    -9(%ebp), %eax
movl   $0,-13(%ebp)
movb   0(%eax), %al
movb   %al, -13(%ebp)
leal    -1(%ebp), %ebx
addl    -5(%ebp), %ebx
movb   -13(%ebp), %al
movb   %al, 0(%ebx)
movl   12(%ebp), %ebx
movl   %ebx, -17(%ebp)
movl   16(%ebp), %ebx
movl   %ebx, -21(%ebp)
leal    8(%ebp), %eax
movl   0(%eax), %eax
addl    -21(%ebp), %eax
movl   $0,-25(%ebp)
movb   0(%eax), %al
movb   %al, -25(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -17(%ebp), %ebx
movb   -25(%ebp), %al
movb   %al, 0(%ebx)
movl   16(%ebp), %ebx
movl   %ebx, -29(%ebp)
movl   $0,-33(%ebp)
leal    -1(%ebp), %eax
addl    -33(%ebp), %eax
movl   $0,-37(%ebp)
movb   0(%eax), %al
movb   %al, -37(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -29(%ebp), %ebx
movb   -37(%ebp), %al
movb   %al, 0(%ebx)
movl   $0,-41(%ebp)
movl   -41(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl permutRec
permutRec:
pushl   %ebp
movl    %esp, %ebp
subl   $68, %esp
movl   12(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    %esp, -12(%ebp)
movl   12(%ebp), %ebx 
movl   %ebx, -16(%ebp) 
movl   $4,-20(%ebp) 
movl   -16(%ebp), %eax 
cmpl   -20(%ebp), %eax 
je   .L2 
jmp   .L1 
.L1:
jmp    .L3 
.L2:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
leal   8(%ebp), %ebx
movl   0(%ebx), %ebx
movl   %ebx, -16(%ebp)
pushl    -16(%ebp)
pushl    $fmt1
call   printf
addl   $8, %esp
jmp   .L4
.L3:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
.L5:
movl    %esp, -16(%ebp)
movl   -4(%ebp), %ebx 
movl   %ebx, -20(%ebp) 
movl   $5,-24(%ebp) 
movl   -20(%ebp), %eax 
cmpl   -24(%ebp), %eax 
jl   .L7 
jmp   .L6 
.L6:
jmp    .L8 
.L7:
movl    -16(%ebp), %esp
movl    %esp, -16(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -28(%ebp)
movl   12(%ebp), %ebx
movl   %ebx, -24(%ebp)
leal   8(%ebp), %ebx
movl   0(%ebx), %ebx
movl   %ebx, -20(%ebp)
pushl    -28(%ebp)
pushl    -24(%ebp)
pushl    -20(%ebp)
call   swap
addl   $12, %esp
movl   12(%ebp), %ebx
movl   %ebx, -36(%ebp)
movl   $1,-40(%ebp)
movl   -36(%ebp), %eax
addl   -40(%ebp), %eax
movl   %eax, -44(%ebp)
leal   8(%ebp), %ebx
movl   0(%ebx), %ebx
movl   %ebx, -32(%ebp)
pushl    -44(%ebp)
pushl    -32(%ebp)
call   permutRec
addl   $8, %esp
movl   -4(%ebp), %ebx
movl   %ebx, -56(%ebp)
movl   12(%ebp), %ebx
movl   %ebx, -52(%ebp)
leal   8(%ebp), %ebx
movl   0(%ebx), %ebx
movl   %ebx, -48(%ebp)
pushl    -56(%ebp)
pushl    -52(%ebp)
pushl    -48(%ebp)
call   swap
addl   $12, %esp
movl   -4(%ebp), %ebx
movl   %ebx, -60(%ebp)
movl   $1,-64(%ebp)
movl   -60(%ebp), %eax
addl   -64(%ebp), %eax
movl   %eax, -68(%ebp)
movl   -68(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    -16(%ebp), %esp
jmp    .L5
.L8:
movl    -16(%ebp), %esp
movl    %esp, -16(%ebp)
.L4:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
movl   $0,-16(%ebp)
movl   -16(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl permut
permut:
pushl   %ebp
movl    %esp, %ebp
subl   $16, %esp
movl   $0,-8(%ebp)
leal   8(%ebp), %ebx
movl   0(%ebx), %ebx
movl   %ebx, -4(%ebp)
pushl    -8(%ebp)
pushl    -4(%ebp)
call   permutRec
addl   $8, %esp
movl   $0,-12(%ebp)
movl   -12(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $56, %esp
movl   $0,-4(%ebp)
movl   $0,-8(%ebp)
movb   $'A', -8(%ebp)
leal    string, %ebx
addl    -4(%ebp), %ebx
movb   -8(%ebp), %al
movb   %al, 0(%ebx)
movl   $1,-12(%ebp)
movl   $0,-16(%ebp)
movb   $'B', -16(%ebp)
leal    string, %ebx
addl    -12(%ebp), %ebx
movb   -16(%ebp), %al
movb   %al, 0(%ebx)
movl   $2,-20(%ebp)
movl   $0,-24(%ebp)
movb   $'C', -24(%ebp)
leal    string, %ebx
addl    -20(%ebp), %ebx
movb   -24(%ebp), %al
movb   %al, 0(%ebx)
movl   $3,-28(%ebp)
movl   $0,-32(%ebp)
movb   $'D', -32(%ebp)
leal    string, %ebx
addl    -28(%ebp), %ebx
movb   -32(%ebp), %al
movb   %al, 0(%ebx)
movl   $4,-36(%ebp)
movl   $0,-40(%ebp)
movb   $'E', -40(%ebp)
leal    string, %ebx
addl    -36(%ebp), %ebx
movb   -40(%ebp), %al
movb   %al, 0(%ebx)
movl   $5,-44(%ebp)
movl   $0,-48(%ebp)
leal    string, %ebx
addl    -44(%ebp), %ebx
movb   -48(%ebp), %al
movb   %al, 0(%ebx)
leal   string, %ebx
movl   %ebx, -52(%ebp)
pushl    -52(%ebp)
call   permut
addl   $4, %esp
movl   $0,-56(%ebp)
movl   -56(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "%s\n"
