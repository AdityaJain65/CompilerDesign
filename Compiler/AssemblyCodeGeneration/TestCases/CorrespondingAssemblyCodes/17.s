    .text
    .globl indent
indent:
pushl   %ebp
movl    %esp, %ebp
subl   $16, %esp
.L1:
movl    %esp, -4(%ebp)
movl   8(%ebp), %ebx 
movl   %ebx, -8(%ebp) 
movl   $0,-12(%ebp) 
movl   -8(%ebp), %eax 
cmpl   -12(%ebp), %eax 
jg   .L3 
jmp   .L2 
.L2:
jmp    .L4 
.L3:
movl    -4(%ebp), %esp
movl    %esp, -4(%ebp)
pushl    $fmt1
call   printf
addl   $4, %esp
movl   8(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl   $1,-12(%ebp)
movl   -8(%ebp), %eax
subl   -12(%ebp), %eax
movl   %eax, -16(%ebp)
movl   -16(%ebp), %ebx
movl   %ebx, 8(%ebp)
movl    -4(%ebp), %esp
jmp    .L1
.L4:
movl    -4(%ebp), %esp
movl    %esp, -4(%ebp)
movl   $0,-8(%ebp)
movl   -8(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl pattern
pattern:
pushl   %ebp
movl    %esp, %ebp
subl   $60, %esp
movl    %esp, -4(%ebp)
movl   8(%ebp), %ebx 
movl   %ebx, -8(%ebp) 
movl   $9,-12(%ebp) 
movl   -8(%ebp), %eax 
cmpl   -12(%ebp), %eax 
je   .L6 
jmp   .L5 
.L5:
jmp    .L7 
.L6:
movl    -4(%ebp), %esp
movl    %esp, -4(%ebp)
pushl    $fmt2
call   printf
addl   $4, %esp
jmp   .L8
.L7:
movl    -4(%ebp), %esp
movl    %esp, -4(%ebp)
movl   $11,-8(%ebp)
pushl    -8(%ebp)
call   indent
addl   $4, %esp
pushl    $fmt3
call   printf
addl   $4, %esp
movl   $2,-12(%ebp)
movl   12(%ebp), %ebx
movl   %ebx, -16(%ebp)
movl   -12(%ebp), %eax
imull   -16(%ebp), %eax
movl   %eax, -20(%ebp)
pushl    -20(%ebp)
call   indent
addl   $4, %esp
movl    %esp, -24(%ebp)
movl   8(%ebp), %ebx 
movl   %ebx, -28(%ebp) 
movl   $6,-32(%ebp) 
movl   -28(%ebp), %eax 
cmpl   -32(%ebp), %eax 
je   .L10 
jmp   .L9 
.L9:
jmp    .L11 
.L10:
movl    -24(%ebp), %esp
movl    %esp, -24(%ebp)
pushl    $fmt4
call   printf
addl   $4, %esp
jmp   .L12
.L11:
movl    -24(%ebp), %esp
movl    %esp, -24(%ebp)
pushl    $fmt5
call   printf
addl   $4, %esp
.L12:
movl    -24(%ebp), %esp
movl    %esp, -24(%ebp)
movl    %esp, -28(%ebp)
movl   8(%ebp), %ebx 
movl   %ebx, -32(%ebp) 
movl   $6,-36(%ebp) 
movl   -32(%ebp), %eax 
cmpl   -36(%ebp), %eax 
jge   .L14 
jmp   .L13 
.L13:
jmp    .L15 
.L14:
movl    -28(%ebp), %esp
movl    %esp, -28(%ebp)
movl   12(%ebp), %ebx
movl   %ebx, -44(%ebp)
movl   $1,-48(%ebp)
movl   -44(%ebp), %eax
subl   -48(%ebp), %eax
movl   %eax, -52(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -32(%ebp)
movl   $1,-36(%ebp)
movl   -32(%ebp), %eax
addl   -36(%ebp), %eax
movl   %eax, -40(%ebp)
pushl    -52(%ebp)
pushl    -40(%ebp)
call   pattern
addl   $8, %esp
jmp   .L16
.L15:
movl    -28(%ebp), %esp
movl    %esp, -28(%ebp)
movl   12(%ebp), %ebx
movl   %ebx, -44(%ebp)
movl   $1,-48(%ebp)
movl   -44(%ebp), %eax
addl   -48(%ebp), %eax
movl   %eax, -52(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -32(%ebp)
movl   $1,-36(%ebp)
movl   -32(%ebp), %eax
addl   -36(%ebp), %eax
movl   %eax, -40(%ebp)
pushl    -52(%ebp)
pushl    -40(%ebp)
call   pattern
addl   $8, %esp
.L16:
movl    -28(%ebp), %esp
movl    %esp, -28(%ebp)
movl   $11,-32(%ebp)
pushl    -32(%ebp)
call   indent
addl   $4, %esp
pushl    $fmt6
call   printf
addl   $4, %esp
movl   $2,-36(%ebp)
movl   12(%ebp), %ebx
movl   %ebx, -40(%ebp)
movl   -36(%ebp), %eax
imull   -40(%ebp), %eax
movl   %eax, -44(%ebp)
pushl    -44(%ebp)
call   indent
addl   $4, %esp
movl    %esp, -48(%ebp)
movl   8(%ebp), %ebx 
movl   %ebx, -52(%ebp) 
movl   $6,-56(%ebp) 
movl   -52(%ebp), %eax 
cmpl   -56(%ebp), %eax 
je   .L18 
jmp   .L17 
.L17:
jmp    .L19 
.L18:
movl    -48(%ebp), %esp
movl    %esp, -48(%ebp)
pushl    $fmt7
call   printf
addl   $4, %esp
jmp   .L20
.L19:
movl    -48(%ebp), %esp
movl    %esp, -48(%ebp)
pushl    $fmt8
call   printf
addl   $4, %esp
.L20:
movl    -48(%ebp), %esp
movl    %esp, -48(%ebp)
.L8:
movl    -4(%ebp), %esp
movl    %esp, -4(%ebp)
movl   $0,-8(%ebp)
movl   -8(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $16, %esp
movl   $0,-8(%ebp)
movl   $1,-4(%ebp)
pushl    -8(%ebp)
pushl    -4(%ebp)
call   pattern
addl   $8, %esp
movl   $0,-12(%ebp)
movl   -12(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz " "
fmt2:   .asciz "-#=========|===============|>\n"
fmt3:   .asciz "|"
fmt4:   .asciz ")\n"
fmt5:   .asciz "(\n"
fmt6:   .asciz "|"
fmt7:   .asciz ")\n"
fmt8:   .asciz "(\n"
