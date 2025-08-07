    .text
    .globl dead
dead:
pushl   %ebp
movl    %esp, %ebp
subl   $4, %esp
pushl    $fmt1
call   printf
addl   $4, %esp
movl   $-1,-4(%ebp)
movl   -4(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $52, %esp
movl    %esp, -4(%ebp)
movl   $-1,-8(%ebp) 
movl   $-1,-12(%ebp) 
movl   -8(%ebp), %eax 
cmpl   -12(%ebp), %eax 
je   .L12 
jmp   .L1 
.L1:
jmp    .L2 
.L2:
movl    -4(%ebp), %esp
movl    %esp, -4(%ebp)
call   dead 
movl   %eax, -8(%ebp) 
movl   $1,-12(%ebp) 
movl   -8(%ebp), %eax 
cmpl   -12(%ebp), %eax 
je   .L12 
jmp   .L3 
.L3:
jmp    .L4 
.L4:
jmp    .L10 
.L12:
movl   $-1,-16(%ebp) 
movl   $-1,-20(%ebp) 
movl   $-1,-24(%ebp) 
movl   -20(%ebp), %eax 
imull   -24(%ebp), %eax 
movl   %eax, -28(%ebp) 
movl   -16(%ebp), %eax 
cmpl   -28(%ebp), %eax 
je   .L8 
jmp   .L5 
.L5:
jmp    .L7 
.L8:
movl   $1,-32(%ebp) 
movl   $0,-36(%ebp) 
movl   -32(%ebp), %eax 
cdq 
idivl   -36(%ebp), %eax 
movl   %eax, -40(%ebp) 
movl   $1,-44(%ebp) 
movl   -40(%ebp), %eax 
cmpl   -44(%ebp), %eax 
je   .L11 
jmp   .L6 
.L6:
jmp    .L7 
.L7:
jmp    .L10 
.L11:
call   dead 
movl   %eax, -48(%ebp) 
movl   $1,-52(%ebp) 
movl   -48(%ebp), %eax 
cmpl   -52(%ebp), %eax 
je   .L13 
jmp   .L9 
.L9:
jmp    .L10 
.L10:
jmp    .L14 
.L13:
jmp    .L15 
.L14:
movl    -4(%ebp), %esp
movl    %esp, -4(%ebp)
pushl    $fmt2
call   printf
addl   $4, %esp
.L15:
movl    -4(%ebp), %esp
movl    %esp, -4(%ebp)
movl   $0,-8(%ebp)
movl   -8(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "This shouldn't print, if it does, you are cooked!!\n"
fmt2:   .asciz "Hello\n"
