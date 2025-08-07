    .text
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $57, %esp
movl   $0,-9(%ebp)
movl   $0,-13(%ebp)
movb   $'\'', -13(%ebp)
leal    -5(%ebp), %ebx
addl    -9(%ebp), %ebx
movb   -13(%ebp), %al
movb   %al, 0(%ebx)
movl   $1,-17(%ebp)
movl   $0,-21(%ebp)
movb   $'\\', -21(%ebp)
leal    -5(%ebp), %ebx
addl    -17(%ebp), %ebx
movb   -21(%ebp), %al
movb   %al, 0(%ebx)
movl   $2,-25(%ebp)
movl   $0,-29(%ebp)
movb   $'\n', -29(%ebp)
leal    -5(%ebp), %ebx
addl    -25(%ebp), %ebx
movb   -29(%ebp), %al
movb   %al, 0(%ebx)
movl   $3,-33(%ebp)
movl   $0,-37(%ebp)
movb   $'a', -37(%ebp)
leal    -5(%ebp), %ebx
addl    -33(%ebp), %ebx
movb   -37(%ebp), %al
movb   %al, 0(%ebx)
movl   $4,-41(%ebp)
movl   $0,-45(%ebp)
leal    -5(%ebp), %ebx
addl    -41(%ebp), %ebx
movb   -45(%ebp), %al
movb   %al, 0(%ebx)
leal   -5(%ebp), %ebx
movl   %ebx, -49(%ebp)
pushl    -49(%ebp)
pushl    $fmt1
call   printf
addl   $8, %esp
movl   $0,-53(%ebp)
movl   -53(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "escape characters : %s\n"
