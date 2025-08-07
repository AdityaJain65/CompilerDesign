   .bss
glob_1:  .space 4
glob_2:  .space 4
yes_no:  .space 6
    .text
    .globl zero
zero:
pushl   %ebp
movl    %esp, %ebp
subl   $4, %esp
pushl    $fmt1
call   printf
addl   $4, %esp
movl   $0,-4(%ebp)
movl   -4(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl one
one:
pushl   %ebp
movl    %esp, %ebp
subl   $4, %esp
pushl    $fmt2
call   printf
addl   $4, %esp
movl   $0,-4(%ebp)
movl   -4(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl add
add:
pushl   %ebp
movl    %esp, %ebp
subl   $36, %esp
movl   8(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl   12(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl   -4(%ebp), %eax
addl   -8(%ebp), %eax
movl   %eax, -12(%ebp)
movl   16(%ebp), %ebx
movl   %ebx, -16(%ebp)
movl   20(%ebp), %ebx
movl   %ebx, -20(%ebp)
movl   -16(%ebp), %eax
addl   -20(%ebp), %eax
movl   %eax, -24(%ebp)
movl   24(%ebp), %ebx
movl   %ebx, -28(%ebp)
movl   -24(%ebp), %eax
addl   -28(%ebp), %eax
movl   %eax, -32(%ebp)
movl   -12(%ebp), %eax
addl   -32(%ebp), %eax
movl   %eax, -36(%ebp)
movl   -36(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl print_yes
print_yes:
pushl   %ebp
movl    %esp, %ebp
subl   $50, %esp
movl   $1,-10(%ebp)
movl   $0,-14(%ebp)
leal    -6(%ebp), %ebx
addl    -10(%ebp), %ebx
movb   -14(%ebp), %al
movb   %al, 0(%ebx)
movl   $0,-18(%ebp)
movl   -18(%ebp), %ebx
movl   %ebx, -4(%ebp)
.L1:
movl    %esp, -22(%ebp)
movl   -4(%ebp), %ebx 
movl   %ebx, -26(%ebp) 
movl   $6,-30(%ebp) 
movl   -26(%ebp), %eax 
cmpl   -30(%ebp), %eax 
jl   .L3 
jmp   .L2 
.L2:
jmp    .L4 
.L3:
movl    -22(%ebp), %esp
movl    %esp, -22(%ebp)
movl   $0,-26(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -30(%ebp)
leal    yes_no, %eax
addl    -30(%ebp), %eax
movl   $0,-34(%ebp)
movb   0(%eax), %al
movb   %al, -34(%ebp)
leal    -6(%ebp), %ebx
addl    -26(%ebp), %ebx
movb   -34(%ebp), %al
movb   %al, 0(%ebx)
leal   -6(%ebp), %ebx
movl   %ebx, -38(%ebp)
pushl    -38(%ebp)
pushl    $fmt3
call   printf
addl   $8, %esp
movl   -4(%ebp), %ebx
movl   %ebx, -42(%ebp)
movl   $2,-46(%ebp)
movl   -42(%ebp), %eax
addl   -46(%ebp), %eax
movl   %eax, -50(%ebp)
movl   -50(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    -22(%ebp), %esp
jmp    .L1
.L4:
movl    -22(%ebp), %esp
movl    %esp, -22(%ebp)
pushl    $fmt4
call   printf
addl   $4, %esp
call   zero
movl   %eax, -26(%ebp)
movl   -26(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl print_no
print_no:
pushl   %ebp
movl    %esp, %ebp
subl   $50, %esp
movl   $1,-10(%ebp)
movl   $0,-14(%ebp)
leal    -6(%ebp), %ebx
addl    -10(%ebp), %ebx
movb   -14(%ebp), %al
movb   %al, 0(%ebx)
movl   $1,-18(%ebp)
movl   -18(%ebp), %ebx
movl   %ebx, -4(%ebp)
.L5:
movl    %esp, -22(%ebp)
movl   -4(%ebp), %ebx 
movl   %ebx, -26(%ebp) 
movl   $6,-30(%ebp) 
movl   -26(%ebp), %eax 
cmpl   -30(%ebp), %eax 
jl   .L7 
jmp   .L6 
.L6:
jmp    .L8 
.L7:
movl    -22(%ebp), %esp
movl    %esp, -22(%ebp)
movl   $0,-26(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -30(%ebp)
leal    yes_no, %eax
addl    -30(%ebp), %eax
movl   $0,-34(%ebp)
movb   0(%eax), %al
movb   %al, -34(%ebp)
leal    -6(%ebp), %ebx
addl    -26(%ebp), %ebx
movb   -34(%ebp), %al
movb   %al, 0(%ebx)
leal   -6(%ebp), %ebx
movl   %ebx, -38(%ebp)
pushl    -38(%ebp)
pushl    $fmt5
call   printf
addl   $8, %esp
movl   -4(%ebp), %ebx
movl   %ebx, -42(%ebp)
movl   $2,-46(%ebp)
movl   -42(%ebp), %eax
addl   -46(%ebp), %eax
movl   %eax, -50(%ebp)
movl   -50(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    -22(%ebp), %esp
jmp    .L5
.L8:
movl    -22(%ebp), %esp
movl    %esp, -22(%ebp)
pushl    $fmt6
call   printf
addl   $4, %esp
call   zero
movl   %eax, -26(%ebp)
movl   $1,-30(%ebp)
movl   -26(%ebp), %eax
addl   -30(%ebp), %eax
movl   %eax, -34(%ebp)
movl   -34(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl fibonacci
fibonacci:
pushl   %ebp
movl    %esp, %ebp
subl   $44, %esp
movl    %esp, -8(%ebp)
movl   8(%ebp), %ebx 
movl   %ebx, -12(%ebp) 
movl   $2,-16(%ebp) 
movl   -12(%ebp), %eax 
cmpl   -16(%ebp), %eax 
jle   .L10 
jmp   .L9 
.L9:
jmp    .L11 
.L10:
movl    -8(%ebp), %esp
movl    %esp, -8(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -12(%ebp)
movl   $1,-16(%ebp)
movl   -12(%ebp), %eax
subl   -16(%ebp), %eax
movl   %eax, -20(%ebp)
movl   -20(%ebp), %ebx
movl   %ebx, -4(%ebp)
jmp   .L12
.L11:
movl    -8(%ebp), %esp
movl    %esp, -8(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -12(%ebp)
movl   $1,-16(%ebp)
movl   -12(%ebp), %eax
subl   -16(%ebp), %eax
movl   %eax, -20(%ebp)
pushl    -20(%ebp)
call   fibonacci
addl   $4, %esp
movl   %eax, -24(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -28(%ebp)
movl   $2,-32(%ebp)
movl   -28(%ebp), %eax
subl   -32(%ebp), %eax
movl   %eax, -36(%ebp)
pushl    -36(%ebp)
call   fibonacci
addl   $4, %esp
movl   %eax, -40(%ebp)
movl   -24(%ebp), %eax
addl   -40(%ebp), %eax
movl   %eax, -44(%ebp)
movl   -44(%ebp), %ebx
movl   %ebx, -4(%ebp)
.L12:
movl    -8(%ebp), %esp
movl    %esp, -8(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -12(%ebp)
movl   -12(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl mess_around
mess_around:
pushl   %ebp
movl    %esp, %ebp
subl   $84, %esp
movl   8(%ebp), %ebx
movl   %ebx, -16(%ebp)
movl   16(%ebp), %ebx
movl   %ebx, -20(%ebp)
movl   -16(%ebp), %eax
addl   -20(%ebp), %eax
movl   %eax, -24(%ebp)
movl   20(%ebp), %ebx
movl   %ebx, -28(%ebp)
movl   -24(%ebp), %eax
imull   -28(%ebp), %eax
movl   %eax, -32(%ebp)
movl   -32(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -36(%ebp)
movl   20(%ebp), %ebx
movl   %ebx, -40(%ebp)
movl   -36(%ebp), %eax
subl   -40(%ebp), %eax
movl   %eax, -44(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -48(%ebp)
movl   -44(%ebp), %eax
cdq
idivl   -48(%ebp), %eax
movl   %eax, -52(%ebp)
movl   8(%ebp), %ebx
movl   %ebx, -56(%ebp)
movl   16(%ebp), %ebx
movl   %ebx, -60(%ebp)
movl   -56(%ebp), %eax
addl   -60(%ebp), %eax
movl   %eax, -64(%ebp)
movl   -52(%ebp), %eax
imull   -64(%ebp), %eax
movl   %eax, -68(%ebp)
movl   -68(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, -72(%ebp)
pushl    -72(%ebp)
pushl    $fmt7
call   printf
addl   $8, %esp
movl   -4(%ebp), %ebx
movl   %ebx, -76(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, -80(%ebp)
movl   -76(%ebp), %eax
addl   -80(%ebp), %eax
movl   %eax, -84(%ebp)
movl   -84(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $180, %esp
movl   $1,-16(%ebp)
movl   -16(%ebp), %ebx
movl   %ebx, -12(%ebp)
movl   $10,-20(%ebp)
movl   -20(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl   $0,-24(%ebp)
movl   $0,-28(%ebp)
movb   $'Y', -28(%ebp)
leal    yes_no, %ebx
addl    -24(%ebp), %ebx
movb   -28(%ebp), %al
movb   %al, 0(%ebx)
movl   $1,-32(%ebp)
movl   $0,-36(%ebp)
movb   $'N', -36(%ebp)
leal    yes_no, %ebx
addl    -32(%ebp), %ebx
movb   -36(%ebp), %al
movb   %al, 0(%ebx)
movl   $2,-40(%ebp)
movl   $0,-44(%ebp)
movb   $'E', -44(%ebp)
leal    yes_no, %ebx
addl    -40(%ebp), %ebx
movb   -44(%ebp), %al
movb   %al, 0(%ebx)
movl   $3,-48(%ebp)
movl   $0,-52(%ebp)
movb   $'O', -52(%ebp)
leal    yes_no, %ebx
addl    -48(%ebp), %ebx
movb   -52(%ebp), %al
movb   %al, 0(%ebx)
movl   $4,-56(%ebp)
movl   $0,-60(%ebp)
movb   $'S', -60(%ebp)
leal    yes_no, %ebx
addl    -56(%ebp), %ebx
movb   -60(%ebp), %al
movb   %al, 0(%ebx)
movl   $5,-64(%ebp)
movl   $0,-68(%ebp)
leal    yes_no, %ebx
addl    -64(%ebp), %ebx
movb   -68(%ebp), %al
movb   %al, 0(%ebx)
movl   $10,-72(%ebp)
pushl    -72(%ebp)
call   fibonacci
addl   $4, %esp
movl   %eax, -76(%ebp)
pushl    -76(%ebp)
pushl    $fmt8
call   printf
addl   $8, %esp
leal   yes_no, %ebx
movl   %ebx, -96(%ebp)
movl   $2,-92(%ebp)
movl   $10,-88(%ebp)
leal   yes_no, %ebx
movl   %ebx, -84(%ebp)
movl   $10,-80(%ebp)
pushl    -96(%ebp)
pushl    -92(%ebp)
pushl    -88(%ebp)
pushl    -84(%ebp)
pushl    -80(%ebp)
call   mess_around
addl   $20, %esp
.L13:
movl    %esp, -100(%ebp)
movl   -4(%ebp), %ebx 
movl   %ebx, -104(%ebp) 
movl   $0,-108(%ebp) 
movl   -104(%ebp), %eax 
cmpl   -108(%ebp), %eax 
jg   .L16 
jmp   .L14 
.L14:
jmp    .L15 
.L16:
movl   -12(%ebp), %ebx 
movl   %ebx, -112(%ebp) 
movl   $1,-116(%ebp) 
movl   -112(%ebp), %eax 
cmpl   -116(%ebp), %eax 
je   .L17 
jmp   .L15 
.L15:
jmp    .L18 
.L17:
movl    -100(%ebp), %esp
movl    %esp, -100(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -104(%ebp)
movl   $2,-108(%ebp)
movl   -104(%ebp), %eax
cdq
idivl   -108(%ebp), %eax
movl   %eax, -112(%ebp)
movl   -112(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl    %esp, -116(%ebp)
movl   -8(%ebp), %ebx 
movl   %ebx, -120(%ebp) 
movl   $2,-124(%ebp) 
movl   -120(%ebp), %eax 
imull   -124(%ebp), %eax 
movl   %eax, -128(%ebp) 
movl   -4(%ebp), %ebx 
movl   %ebx, -132(%ebp) 
movl   -128(%ebp), %eax 
cmpl   -132(%ebp), %eax 
je   .L29 
jmp   .L19 
.L19:
jmp    .L20 
.L20:
movl    -116(%ebp), %esp
movl    %esp, -116(%ebp)
call   zero 
movl   %eax, -120(%ebp) 
movl   $0,-124(%ebp) 
movl   -120(%ebp), %eax 
cmpl   -124(%ebp), %eax 
je   .L22 
jmp   .L21 
.L21:
jmp    .L29 
.L22:
movl    -116(%ebp), %esp
movl    %esp, -116(%ebp)
call   print_no 
movl   %eax, -120(%ebp) 
call   zero 
movl   %eax, -124(%ebp) 
movl   -120(%ebp), %eax 
cmpl   -124(%ebp), %eax 
je   .L25 
jmp   .L23 
.L23:
jmp    .L26 
.L26:
call   print_yes 
movl   %eax, -128(%ebp) 
call   zero 
movl   %eax, -132(%ebp) 
movl   -128(%ebp), %eax 
cmpl   -132(%ebp), %eax 
je   .L25 
jmp   .L24 
.L24:
jmp    .L29 
.L25:
jmp    .L27 
.L27:
jmp    .L28 
.L28:
jmp    .L30 
.L29:
movl    -116(%ebp), %esp
movl    %esp, -116(%ebp)
pushl    $fmt9
call   printf
addl   $4, %esp
jmp   .L31
.L30:
movl    -116(%ebp), %esp
movl    %esp, -116(%ebp)
movl    %esp, -120(%ebp)
movl   $1,-124(%ebp) 
movl   $2,-128(%ebp) 
movl   -124(%ebp), %eax 
cmpl   -128(%ebp), %eax 
jge   .L38 
jmp   .L32 
.L32:
movl    -120(%ebp), %esp
movl    %esp, -120(%ebp)
movl   $2,-124(%ebp) 
movl   $1,-128(%ebp) 
movl   -124(%ebp), %eax 
cmpl   -128(%ebp), %eax 
jle   .L38 
jmp   .L33 
.L33:
movl    -120(%ebp), %esp
movl    %esp, -120(%ebp)
movl   $1,-124(%ebp) 
movl   $2,-128(%ebp) 
movl   -124(%ebp), %eax 
cmpl   -128(%ebp), %eax 
je   .L38 
jmp   .L34 
.L34:
movl    -120(%ebp), %esp
movl    %esp, -120(%ebp)
movl   $1,-124(%ebp) 
movl   $2,-128(%ebp) 
movl   -124(%ebp), %eax 
cmpl   -128(%ebp), %eax 
jg   .L38 
jmp   .L35 
.L35:
movl    -120(%ebp), %esp
movl    %esp, -120(%ebp)
movl   $1,-124(%ebp) 
movl   $1,-128(%ebp) 
movl   -124(%ebp), %eax 
cmpl   -128(%ebp), %eax 
jne   .L38 
jmp   .L36 
.L36:
movl    -120(%ebp), %esp
movl    %esp, -120(%ebp)
movl   $1,-124(%ebp) 
movl   $2,-128(%ebp) 
movl   -124(%ebp), %eax 
cmpl   -128(%ebp), %eax 
jl   .L38 
jmp   .L37 
.L37:
jmp    .L39 
.L38:
movl    -120(%ebp), %esp
movl    %esp, -120(%ebp)
pushl    $fmt10
call   printf
addl   $4, %esp
.L39:
movl    -120(%ebp), %esp
movl    %esp, -120(%ebp)
.L31:
movl    -116(%ebp), %esp
movl    %esp, -116(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -120(%ebp)
movl   $1,-124(%ebp)
movl   -120(%ebp), %eax
subl   -124(%ebp), %eax
movl   %eax, -128(%ebp)
movl   -128(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    -100(%ebp), %esp
jmp    .L13
.L18:
movl    -100(%ebp), %esp
movl    %esp, -100(%ebp)
call   zero
movl   %eax, -104(%ebp)
call   one
movl   %eax, -108(%ebp)
movl   -104(%ebp), %eax
addl   -108(%ebp), %eax
movl   %eax, -112(%ebp)
call   one
movl   %eax, -116(%ebp)
call   zero
movl   %eax, -120(%ebp)
movl   -116(%ebp), %eax
addl   -120(%ebp), %eax
movl   %eax, -124(%ebp)
call   one
movl   %eax, -128(%ebp)
movl   -124(%ebp), %eax
addl   -128(%ebp), %eax
movl   %eax, -132(%ebp)
movl   -112(%ebp), %eax
addl   -132(%ebp), %eax
movl   %eax, -136(%ebp)
movl   -136(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, -140(%ebp)
pushl    -140(%ebp)
pushl    $fmt11
call   printf
addl   $8, %esp
call   zero
movl   %eax, -160(%ebp)
call   zero
movl   %eax, -156(%ebp)
call   one
movl   %eax, -152(%ebp)
call   zero
movl   %eax, -148(%ebp)
call   one
movl   %eax, -144(%ebp)
pushl    -160(%ebp)
pushl    -156(%ebp)
pushl    -152(%ebp)
pushl    -148(%ebp)
pushl    -144(%ebp)
call   add
addl   $20, %esp
movl   %eax, -164(%ebp)
movl   -164(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, -168(%ebp)
pushl    -168(%ebp)
pushl    $fmt12
call   printf
addl   $8, %esp
movl   $0,-172(%ebp)
movl   -172(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "This is a zero\n"
fmt2:   .asciz "This is a one\n"
fmt3:   .asciz "%s"
fmt4:   .asciz "\n"
fmt5:   .asciz "%s"
fmt6:   .asciz "\n"
fmt7:   .asciz "g = %d\n"
fmt8:   .asciz "%d\n"
fmt9:   .asciz "Yes\n"
fmt10:   .asciz "No\n"
fmt11:   .asciz "Value = %d\n"
fmt12:   .asciz "Value = %d\n"
