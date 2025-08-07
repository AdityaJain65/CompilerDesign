    .text
    .globl print
print:
pushl   %ebp
movl    %esp, %ebp
subl   $16, %esp
movl   8(%ebp), %ebx
movl   %ebx, -4(%ebp)
pushl    -4(%ebp)
pushl    $fmt1
call   printf
addl   $8, %esp
movl   8(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl   12(%ebp), %ebx
movl   %ebx, -12(%ebp)
movl   -8(%ebp), %eax
addl   -12(%ebp), %eax
movl   %eax, -16(%ebp)
movl   -16(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $128, %esp
movl   $5,-112(%ebp)
movl   $2,-108(%ebp)
pushl    -112(%ebp)
pushl    -108(%ebp)
call   print
addl   $8, %esp
movl   %eax, -116(%ebp)
movl   $-3,-100(%ebp)
movl   $-1,-96(%ebp)
pushl    -100(%ebp)
pushl    -96(%ebp)
call   print
addl   $8, %esp
movl   %eax, -104(%ebp)
pushl    -116(%ebp)
pushl    -104(%ebp)
call   print
addl   $8, %esp
movl   %eax, -120(%ebp)
movl   $-9,-76(%ebp)
movl   $4,-72(%ebp)
pushl    -76(%ebp)
pushl    -72(%ebp)
call   print
addl   $8, %esp
movl   %eax, -80(%ebp)
movl   $9,-64(%ebp)
movl   $3,-60(%ebp)
pushl    -64(%ebp)
pushl    -60(%ebp)
call   print
addl   $8, %esp
movl   %eax, -68(%ebp)
pushl    -80(%ebp)
pushl    -68(%ebp)
call   print
addl   $8, %esp
movl   %eax, -84(%ebp)
movl   $8,-48(%ebp)
movl   $7,-44(%ebp)
pushl    -48(%ebp)
pushl    -44(%ebp)
call   print
addl   $8, %esp
movl   %eax, -52(%ebp)
movl   $67,-36(%ebp)
movl   $0,-32(%ebp)
pushl    -36(%ebp)
pushl    -32(%ebp)
call   print
addl   $8, %esp
movl   %eax, -40(%ebp)
pushl    -52(%ebp)
pushl    -40(%ebp)
call   print
addl   $8, %esp
movl   %eax, -56(%ebp)
pushl    -84(%ebp)
pushl    -56(%ebp)
call   print
addl   $8, %esp
movl   %eax, -88(%ebp)
movl   $-9,-20(%ebp)
movl   $4,-16(%ebp)
pushl    -20(%ebp)
pushl    -16(%ebp)
call   print
addl   $8, %esp
movl   %eax, -24(%ebp)
movl   $9,-8(%ebp)
movl   $3,-4(%ebp)
pushl    -8(%ebp)
pushl    -4(%ebp)
call   print
addl   $8, %esp
movl   %eax, -12(%ebp)
pushl    -24(%ebp)
pushl    -12(%ebp)
call   print
addl   $8, %esp
movl   %eax, -28(%ebp)
pushl    -88(%ebp)
pushl    -28(%ebp)
call   print
addl   $8, %esp
movl   %eax, -92(%ebp)
pushl    -120(%ebp)
pushl    -92(%ebp)
call   print
addl   $8, %esp
movl   $0,-124(%ebp)
movl   -124(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "%d\n"
