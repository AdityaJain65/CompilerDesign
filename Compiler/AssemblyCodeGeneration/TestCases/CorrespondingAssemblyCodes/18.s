   .bss
a:  .space 4
b:  .space 4
    .text
    .globl set_a
set_a:
pushl   %ebp
movl    %esp, %ebp
subl   $8, %esp
movl   $1,-4(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, a
pushl    $fmt1
call   printf
addl   $4, %esp
movl   $1,-8(%ebp)
movl   -8(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl set_b
set_b:
pushl   %ebp
movl    %esp, %ebp
subl   $8, %esp
movl   $1,-4(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, b
pushl    $fmt2
call   printf
addl   $4, %esp
movl   $1,-8(%ebp)
movl   -8(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl unset_a
unset_a:
pushl   %ebp
movl    %esp, %ebp
subl   $8, %esp
movl   $0,-4(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, a
pushl    $fmt3
call   printf
addl   $4, %esp
movl   a, %ebx
movl   %ebx, -8(%ebp)
movl   -8(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl unset_b
unset_b:
pushl   %ebp
movl    %esp, %ebp
subl   $8, %esp
movl   $0,-4(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, b
pushl    $fmt4
call   printf
addl   $4, %esp
movl   a, %ebx
movl   %ebx, -8(%ebp)
movl   -8(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $44, %esp
movl   $0,-4(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, a
movl   $0,-8(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, b
movl    %esp, -12(%ebp)
call   set_a 
movl   %eax, -16(%ebp) 
movl   $1,-20(%ebp) 
movl   -16(%ebp), %eax 
cmpl   -20(%ebp), %eax 
je   .L2 
jmp   .L1 
.L2:
call   set_b 
movl   %eax, -24(%ebp) 
movl   $1,-28(%ebp) 
movl   -24(%ebp), %eax 
cmpl   -28(%ebp), %eax 
je   .L3 
jmp   .L1 
.L1:
jmp    .L4 
.L3:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
pushl    $fmt5
call   printf
addl   $4, %esp
jmp   .L5
.L4:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
pushl    $fmt6
call   printf
addl   $4, %esp
.L5:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
movl    %esp, -16(%ebp)
call   set_b 
movl   %eax, -20(%ebp) 
movl   $1,-24(%ebp) 
movl   -20(%ebp), %eax 
cmpl   -24(%ebp), %eax 
je   .L7 
jmp   .L6 
.L7:
call   set_a 
movl   %eax, -28(%ebp) 
movl   $1,-32(%ebp) 
movl   -28(%ebp), %eax 
cmpl   -32(%ebp), %eax 
je   .L8 
jmp   .L6 
.L6:
jmp    .L9 
.L8:
movl    -16(%ebp), %esp
movl    %esp, -16(%ebp)
pushl    $fmt7
call   printf
addl   $4, %esp
jmp   .L10
.L9:
movl    -16(%ebp), %esp
movl    %esp, -16(%ebp)
pushl    $fmt8
call   printf
addl   $4, %esp
.L10:
movl    -16(%ebp), %esp
movl    %esp, -16(%ebp)
movl    %esp, -20(%ebp)
call   unset_a 
movl   %eax, -24(%ebp) 
movl   $1,-28(%ebp) 
movl   -24(%ebp), %eax 
cmpl   -28(%ebp), %eax 
je   .L14 
jmp   .L11 
.L11:
jmp    .L13 
.L14:
call   unset_b 
movl   %eax, -32(%ebp) 
movl   $1,-36(%ebp) 
movl   -32(%ebp), %eax 
cmpl   -36(%ebp), %eax 
je   .L15 
jmp   .L12 
.L12:
jmp    .L13 
.L13:
jmp    .L16 
.L15:
movl    -20(%ebp), %esp
movl    %esp, -20(%ebp)
pushl    $fmt9
call   printf
addl   $4, %esp
jmp   .L17
.L16:
movl    -20(%ebp), %esp
movl    %esp, -20(%ebp)
pushl    $fmt10
call   printf
addl   $4, %esp
.L17:
movl    -20(%ebp), %esp
movl    %esp, -20(%ebp)
movl    %esp, -24(%ebp)
call   unset_b 
movl   %eax, -28(%ebp) 
movl   $1,-32(%ebp) 
movl   -28(%ebp), %eax 
cmpl   -32(%ebp), %eax 
je   .L21 
jmp   .L18 
.L18:
jmp    .L20 
.L21:
call   set_a 
movl   %eax, -36(%ebp) 
movl   $1,-40(%ebp) 
movl   -36(%ebp), %eax 
cmpl   -40(%ebp), %eax 
je   .L22 
jmp   .L19 
.L19:
jmp    .L20 
.L20:
jmp    .L23 
.L22:
movl    -24(%ebp), %esp
movl    %esp, -24(%ebp)
pushl    $fmt11
call   printf
addl   $4, %esp
jmp   .L24
.L23:
movl    -24(%ebp), %esp
movl    %esp, -24(%ebp)
pushl    $fmt12
call   printf
addl   $4, %esp
.L24:
movl    -24(%ebp), %esp
movl    %esp, -24(%ebp)
movl    %esp, -28(%ebp)
call   set_b 
movl   %eax, -32(%ebp) 
movl   $1,-36(%ebp) 
movl   -32(%ebp), %eax 
cmpl   -36(%ebp), %eax 
je   .L28 
jmp   .L25 
.L25:
jmp    .L27 
.L28:
call   unset_a 
movl   %eax, -40(%ebp) 
movl   $1,-44(%ebp) 
movl   -40(%ebp), %eax 
cmpl   -44(%ebp), %eax 
je   .L29 
jmp   .L26 
.L26:
jmp    .L27 
.L27:
jmp    .L30 
.L29:
movl    -28(%ebp), %esp
movl    %esp, -28(%ebp)
pushl    $fmt13
call   printf
addl   $4, %esp
jmp   .L31
.L30:
movl    -28(%ebp), %esp
movl    %esp, -28(%ebp)
pushl    $fmt14
call   printf
addl   $4, %esp
.L31:
movl    -28(%ebp), %esp
movl    %esp, -28(%ebp)
pushl    $fmt15
call   printf
addl   $4, %esp
movl   $0,-32(%ebp)
movl   -32(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "12\n"
fmt2:   .asciz "52\n"
fmt3:   .asciz "77\n"
fmt4:   .asciz "8234\n"
fmt5:   .asciz "1241\n"
fmt6:   .asciz "-1241\n"
fmt7:   .asciz "2445\n"
fmt8:   .asciz "-2445\n"
fmt9:   .asciz "4562"
fmt10:   .asciz "-4562"
fmt11:   .asciz "352"
fmt12:   .asciz "-352"
fmt13:   .asciz "986"
fmt14:   .asciz "-986"
fmt15:   .asciz "\n"
