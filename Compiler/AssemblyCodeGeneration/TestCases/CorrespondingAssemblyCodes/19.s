    .text
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $68, %esp
movl   $5,-20(%ebp)
movl   -20(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl   $0,-24(%ebp)
movl   -24(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl   $1,-28(%ebp)
movl   -28(%ebp), %ebx
movl   %ebx, -12(%ebp)
movl   $1,-32(%ebp)
movl   -32(%ebp), %ebx
movl   %ebx, -16(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -36(%ebp)
pushl    -36(%ebp)
pushl    $fmt1
call   printf
addl   $8, %esp
movl    %esp, -40(%ebp)
movl   -8(%ebp), %ebx 
movl   %ebx, -44(%ebp) 
movl   $1,-48(%ebp) 
movl   -44(%ebp), %eax 
cmpl   -48(%ebp), %eax 
je   .L2 
jmp   .L1 
.L1:
jmp    .L3 
.L2:
movl    -40(%ebp), %esp
movl    %esp, -40(%ebp)
movl   $6,-44(%ebp)
movl   -44(%ebp), %ebx
movl   %ebx, -4(%ebp)
.L3:
movl    -40(%ebp), %esp
movl    %esp, -40(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -44(%ebp)
pushl    -44(%ebp)
pushl    $fmt2
call   printf
addl   $8, %esp
movl    %esp, -48(%ebp)
movl   -12(%ebp), %ebx 
movl   %ebx, -52(%ebp) 
movl   $1,-56(%ebp) 
movl   -52(%ebp), %eax 
cmpl   -56(%ebp), %eax 
je   .L5 
jmp   .L4 
.L4:
jmp    .L6 
.L5:
movl    -48(%ebp), %esp
movl    %esp, -48(%ebp)
movl   $7,-52(%ebp)
movl   -52(%ebp), %ebx
movl   %ebx, -4(%ebp)
.L6:
movl    -48(%ebp), %esp
movl    %esp, -48(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -52(%ebp)
pushl    -52(%ebp)
pushl    $fmt3
call   printf
addl   $8, %esp
movl    %esp, -56(%ebp)
movl   -16(%ebp), %ebx 
movl   %ebx, -60(%ebp) 
movl   $1,-64(%ebp) 
movl   -60(%ebp), %eax 
cmpl   -64(%ebp), %eax 
je   .L8 
jmp   .L7 
.L7:
jmp    .L9 
.L8:
movl    -56(%ebp), %esp
movl    %esp, -56(%ebp)
movl   $8,-60(%ebp)
movl   -60(%ebp), %ebx
movl   %ebx, -4(%ebp)
.L9:
movl    -56(%ebp), %esp
movl    %esp, -56(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -60(%ebp)
pushl    -60(%ebp)
pushl    $fmt4
call   printf
addl   $8, %esp
movl   $0,-64(%ebp)
movl   -64(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "%d\n"
fmt2:   .asciz "%d\n"
fmt3:   .asciz "%d\n"
fmt4:   .asciz "%d\n"
