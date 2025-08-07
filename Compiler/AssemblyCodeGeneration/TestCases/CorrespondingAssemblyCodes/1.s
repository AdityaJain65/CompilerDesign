    .text
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $44, %esp
movl   $10,-16(%ebp)
movl   -16(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl   $20,-20(%ebp)
movl   -20(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -24(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, -28(%ebp)
movl   -24(%ebp), %eax
addl   -28(%ebp), %eax
movl   %eax, -32(%ebp)
movl   -32(%ebp), %ebx
movl   %ebx, -12(%ebp)
movl   -12(%ebp), %ebx
movl   %ebx, -36(%ebp)
pushl    -36(%ebp)
pushl    $fmt1
call   printf
addl   $8, %esp
movl   $0,-40(%ebp)
movl   -40(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "c = %d\n"
