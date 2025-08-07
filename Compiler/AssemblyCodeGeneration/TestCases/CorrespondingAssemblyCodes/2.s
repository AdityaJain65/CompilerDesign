    .text
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $28, %esp
movl   $5,-12(%ebp)
movl   -12(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl   $10,-16(%ebp)
movl   -16(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl    %esp, -20(%ebp)
movl   -4(%ebp), %ebx 
movl   %ebx, -24(%ebp) 
movl   -8(%ebp), %ebx 
movl   %ebx, -28(%ebp) 
movl   -24(%ebp), %eax 
cmpl   -28(%ebp), %eax 
jl   .L2 
jmp   .L1 
.L1:
jmp    .L3 
.L2:
movl    -20(%ebp), %esp
movl    %esp, -20(%ebp)
pushl    $fmt1
call   printf
addl   $4, %esp
jmp   .L4
.L3:
movl    -20(%ebp), %esp
movl    %esp, -20(%ebp)
pushl    $fmt2
call   printf
addl   $4, %esp
.L4:
movl    -20(%ebp), %esp
movl    %esp, -20(%ebp)
movl   $0,-24(%ebp)
movl   -24(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "x is less than y\n"
fmt2:   .asciz "x is not less than y\n"
