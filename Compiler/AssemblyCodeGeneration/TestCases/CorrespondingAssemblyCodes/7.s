    .text
    .globl b
b:
pushl   %ebp
movl    %esp, %ebp
subl   $24, %esp
movl   8(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl   -4(%ebp), %eax
imull   -8(%ebp), %eax
movl   %eax, -12(%ebp)
movl   -12(%ebp), %ebx
movl   %ebx, 8(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -16(%ebp)
pushl    -16(%ebp)
pushl    $fmt1
call   printf
addl   $8, %esp
movl   $0,-20(%ebp)
movl   -20(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl a
a:
pushl   %ebp
movl    %esp, %ebp
subl   $64, %esp
movl   12(%ebp), %ebx
movl   %ebx, -8(%ebp)
pushl    -8(%ebp)
pushl    $fmt2
call   printf
addl   $8, %esp
movl    %esp, -12(%ebp)
movl   8(%ebp), %ebx 
movl   %ebx, -16(%ebp) 
movl   $1024,-20(%ebp) 
movl   $1024,-24(%ebp) 
movl   -20(%ebp), %eax 
imull   -24(%ebp), %eax 
movl   %eax, -28(%ebp) 
movl   -16(%ebp), %eax 
cmpl   -28(%ebp), %eax 
jge   .L2 
jmp   .L1 
.L1:
jmp    .L3 
.L2:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
jmp   .L4
.L3:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -16(%ebp)
pushl    -16(%ebp)
pushl    $fmt3
call   printf
addl   $8, %esp
movl   8(%ebp), %ebx
movl   %ebx, -20(%ebp)
pushl    -20(%ebp)
call   b
addl   $4, %esp
movl   8(%ebp), %ebx
movl   %ebx, -24(%ebp)
movl   $1024,-28(%ebp)
movl   -24(%ebp), %eax
imull   -28(%ebp), %eax
movl   %eax, -32(%ebp)
movl   -32(%ebp), %ebx
movl   %ebx, 8(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -36(%ebp)
pushl    -36(%ebp)
pushl    $fmt4
call   printf
addl   $8, %esp
movl   12(%ebp), %ebx
movl   %ebx, -44(%ebp)
movl   $1,-48(%ebp)
movl   -44(%ebp), %eax
addl   -48(%ebp), %eax
movl   %eax, -52(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -40(%ebp)
pushl    -52(%ebp)
pushl    -40(%ebp)
call   a
addl   $8, %esp
movl   12(%ebp), %ebx
movl   %ebx, -56(%ebp)
pushl    -56(%ebp)
pushl    $fmt5
call   printf
addl   $8, %esp
.L4:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
movl   $0,-16(%ebp)
movl   -16(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $16, %esp
movl   $1,-8(%ebp)
movl   $100,-4(%ebp)
pushl    -8(%ebp)
pushl    -4(%ebp)
call   a
addl   $8, %esp
movl   $0,-12(%ebp)
movl   -12(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "Value at b is %d\n"
fmt2:   .asciz "Current Nesting: %d\n"
fmt3:   .asciz "Arg before is %d\n"
fmt4:   .asciz "Arg after is %d\n"
fmt5:   .asciz "Back to Nesting: %d\n"
