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
movl   $1,-4(%ebp)
movl   -4(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $300, %esp
movl   $10,-56(%ebp)
movl   -56(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl   $-3,-60(%ebp)
movl   -60(%ebp), %ebx
movl   %ebx, -8(%ebp)
movl   $-4,-64(%ebp)
movl   -64(%ebp), %ebx
movl   %ebx, -12(%ebp)
movl   $1,-68(%ebp)
movl   -68(%ebp), %ebx
movl   %ebx, -16(%ebp)
movl   $-10,-72(%ebp)
movl   -72(%ebp), %ebx
movl   %ebx, -20(%ebp)
movl   $-17,-76(%ebp)
movl   -76(%ebp), %ebx
movl   %ebx, -24(%ebp)
movl   $-80,-80(%ebp)
movl   -80(%ebp), %ebx
movl   %ebx, -28(%ebp)
movl   $3,-84(%ebp)
movl   $3,-88(%ebp)
movl   -84(%ebp), %eax
imull   -88(%ebp), %eax
movl   %eax, -92(%ebp)
movl   $3,-96(%ebp)
movl   $3,-100(%ebp)
movl   -96(%ebp), %eax
imull   -100(%ebp), %eax
movl   %eax, -104(%ebp)
movl   -92(%ebp), %eax
imull   -104(%ebp), %eax
movl   %eax, -108(%ebp)
movl   -108(%ebp), %ebx
movl   %ebx, -32(%ebp)
movl   $-1,-112(%ebp)
movl   $-1,-116(%ebp)
movl   -112(%ebp), %eax
cdq
idivl   -116(%ebp), %eax
movl   %eax, -120(%ebp)
movl   -120(%ebp), %ebx
movl   %ebx, -36(%ebp)
movl   $3,-124(%ebp)
movl   $5,-128(%ebp)
movl   -124(%ebp), %eax
imull   -128(%ebp), %eax
movl   %eax, -132(%ebp)
movl   -132(%ebp), %ebx
movl   %ebx, -40(%ebp)
movl   $7,-136(%ebp)
movl   $-4,-140(%ebp)
movl   -136(%ebp), %eax
subl   -140(%ebp), %eax
movl   %eax, -144(%ebp)
movl   -144(%ebp), %ebx
movl   %ebx, -44(%ebp)
movl   $1,-148(%ebp)
movl   -148(%ebp), %ebx
movl   %ebx, -48(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -152(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, -156(%ebp)
movl   -12(%ebp), %ebx
movl   %ebx, -160(%ebp)
movl   -156(%ebp), %eax
imull   -160(%ebp), %eax
movl   %eax, -164(%ebp)
movl   -152(%ebp), %eax
addl   -164(%ebp), %eax
movl   %eax, -168(%ebp)
movl   -16(%ebp), %ebx
movl   %ebx, -172(%ebp)
movl   -168(%ebp), %eax
subl   -172(%ebp), %eax
movl   %eax, -176(%ebp)
movl   -20(%ebp), %ebx
movl   %ebx, -180(%ebp)
movl   -24(%ebp), %ebx
movl   %ebx, -184(%ebp)
movl   -180(%ebp), %eax
subl   -184(%ebp), %eax
movl   %eax, -188(%ebp)
movl   -28(%ebp), %ebx
movl   %ebx, -192(%ebp)
movl   -32(%ebp), %ebx
movl   %ebx, -196(%ebp)
movl   -192(%ebp), %eax
addl   -196(%ebp), %eax
movl   %eax, -200(%ebp)
movl   -188(%ebp), %eax
cdq
idivl   -200(%ebp), %eax
movl   %eax, -204(%ebp)
movl   -176(%ebp), %eax
cdq
idivl   -204(%ebp), %eax
movl   %eax, -208(%ebp)
movl   -36(%ebp), %ebx
movl   %ebx, -212(%ebp)
movl   -40(%ebp), %ebx
movl   %ebx, -216(%ebp)
movl   -212(%ebp), %eax
imull   -216(%ebp), %eax
movl   %eax, -220(%ebp)
movl   -44(%ebp), %ebx
movl   %ebx, -224(%ebp)
movl   -48(%ebp), %ebx
movl   %ebx, -228(%ebp)
movl   -224(%ebp), %eax
cdq
idivl   -228(%ebp), %eax
movl   %eax, -232(%ebp)
movl   -220(%ebp), %eax
subl   -232(%ebp), %eax
movl   %eax, -236(%ebp)
movl   -208(%ebp), %eax
addl   -236(%ebp), %eax
movl   %eax, -240(%ebp)
movl   -240(%ebp), %ebx
movl   %ebx, -52(%ebp)
movl   -52(%ebp), %ebx
movl   %ebx, -244(%ebp)
pushl    -244(%ebp)
pushl    $fmt3
call   printf
addl   $8, %esp
movl   $1,-248(%ebp)
movl   $2,-252(%ebp)
movl   -248(%ebp), %eax
cdq
idivl   -252(%ebp), %eax
movl   %eax, -256(%ebp)
movl   -256(%ebp), %ebx
movl   %ebx, -52(%ebp)
movl   -52(%ebp), %ebx
movl   %ebx, -260(%ebp)
pushl    -260(%ebp)
pushl    $fmt4
call   printf
addl   $8, %esp
call   zero
movl   %eax, -264(%ebp)
call   one
movl   %eax, -268(%ebp)
movl   -264(%ebp), %eax
cdq
idivl   -268(%ebp), %eax
movl   %eax, -272(%ebp)
call   one
movl   %eax, -276(%ebp)
call   zero
movl   %eax, -280(%ebp)
movl   -276(%ebp), %eax
addl   -280(%ebp), %eax
movl   %eax, -284(%ebp)
call   one
movl   %eax, -288(%ebp)
movl   -284(%ebp), %eax
imull   -288(%ebp), %eax
movl   %eax, -292(%ebp)
movl   -272(%ebp), %eax
addl   -292(%ebp), %eax
movl   %eax, -296(%ebp)
movl   -296(%ebp), %ebx
movl   %ebx, -52(%ebp)
movl   $0,-300(%ebp)
movl   -300(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "This is a zero\n"
fmt2:   .asciz "This is a one\n"
fmt3:   .asciz "Thala for a reason %d\n"
fmt4:   .asciz "This should be zero = %d\n"
