   .bss
ascii:  .space 58
    .text
    .globl dead
dead:
pushl   %ebp
movl    %esp, %ebp
subl   $4, %esp
pushl    $fmt1
call   printf
addl   $4, %esp
movl   $-1,-4(%ebp)
movl   -4(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl breaks
breaks:
pushl   %ebp
movl    %esp, %ebp
subl   $28, %esp
pushl    $fmt2
call   printf
addl   $4, %esp
movl   $19,-4(%ebp)
movl   $0,-8(%ebp)
movb   $'\n', -8(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -4(%ebp), %ebx
movb   -8(%ebp), %al
movb   %al, 0(%ebx)
movl   $40,-12(%ebp)
movl   $0,-16(%ebp)
movb   $'\n', -16(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -12(%ebp), %ebx
movb   -16(%ebp), %al
movb   %al, 0(%ebx)
movl   $56,-20(%ebp)
movl   $0,-24(%ebp)
movb   $'\n', -24(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -20(%ebp), %ebx
movb   -24(%ebp), %al
movb   %al, 0(%ebx)
movl   $0,-28(%ebp)
movl   -28(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl face
face:
pushl   %ebp
movl    %esp, %ebp
subl   $60, %esp
pushl    $fmt3
call   printf
addl   $4, %esp
movl   $21,-4(%ebp)
movl   $0,-8(%ebp)
movb   $'=', -8(%ebp)
leal    ascii, %ebx
addl    -4(%ebp), %ebx
movb   -8(%ebp), %al
movb   %al, 0(%ebx)
movl   $27,-12(%ebp)
movl   $0,-16(%ebp)
movb   $'=', -16(%ebp)
leal    ascii, %ebx
addl    -12(%ebp), %ebx
movb   -16(%ebp), %al
movb   %al, 0(%ebx)
movl   $24,-20(%ebp)
movl   $0,-24(%ebp)
movb   $'.', -24(%ebp)
leal    ascii, %ebx
addl    -20(%ebp), %ebx
movb   -24(%ebp), %al
movb   %al, 0(%ebx)
movl   $20,-28(%ebp)
movl   $0,-32(%ebp)
movb   $'(', -32(%ebp)
leal    ascii, %ebx
addl    -28(%ebp), %ebx
movb   -32(%ebp), %al
movb   %al, 0(%ebx)
movl   $22,-36(%ebp)
movl   $0,-40(%ebp)
movb   $'^', -40(%ebp)
leal    ascii, %ebx
addl    -36(%ebp), %ebx
movb   -40(%ebp), %al
movb   %al, 0(%ebx)
movl   $26,-44(%ebp)
movl   $0,-48(%ebp)
movb   $'^', -48(%ebp)
leal    ascii, %ebx
addl    -44(%ebp), %ebx
movb   -48(%ebp), %al
movb   %al, 0(%ebx)
movl   $28,-52(%ebp)
movl   $0,-56(%ebp)
movb   $')', -56(%ebp)
leal    ascii, %ebx
addl    -52(%ebp), %ebx
movb   -56(%ebp), %al
movb   %al, 0(%ebx)
movl   $0,-60(%ebp)
movl   -60(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl bubbleout
bubbleout:
pushl   %ebp
movl    %esp, %ebp
subl   $32, %esp
movl   $18,-8(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, -4(%ebp)
pushl    $fmt4
call   printf
addl   $4, %esp
.L1:
movl    %esp, -12(%ebp)
movl   -4(%ebp), %ebx 
movl   %ebx, -16(%ebp) 
movl   $13,-20(%ebp) 
movl   -16(%ebp), %eax 
cmpl   -20(%ebp), %eax 
jge   .L3 
jmp   .L2 
.L2:
jmp    .L4 
.L3:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -16(%ebp)
movl   $0,-20(%ebp)
movb   $'_', -20(%ebp)
leal    ascii, %ebx
addl    -16(%ebp), %ebx
movb   -20(%ebp), %al
movb   %al, 0(%ebx)
movl   -4(%ebp), %ebx
movl   %ebx, -24(%ebp)
movl   $1,-28(%ebp)
movl   -24(%ebp), %eax
subl   -28(%ebp), %eax
movl   %eax, -32(%ebp)
movl   -32(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    -12(%ebp), %esp
jmp    .L1
.L4:
movl    -12(%ebp), %esp
movl    %esp, -12(%ebp)
movl   $54,-16(%ebp)
movl   $0,-20(%ebp)
movb   $')', -20(%ebp)
leal    ascii, %ebx
addl    -16(%ebp), %ebx
movb   -20(%ebp), %al
movb   %al, 0(%ebx)
movl   $55,-24(%ebp)
movl   $0,-28(%ebp)
movb   $'/', -28(%ebp)
leal    ascii, %ebx
addl    -24(%ebp), %ebx
movb   -28(%ebp), %al
movb   %al, 0(%ebx)
movl   $0,-32(%ebp)
movl   -32(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl bubbletext
bubbletext:
pushl   %ebp
movl    %esp, %ebp
subl   $68, %esp
pushl    $fmt5
call   printf
addl   $4, %esp
movl   $37,-4(%ebp)
movl   $0,-8(%ebp)
movb   $'!', -8(%ebp)
leal    ascii, %ebx
addl    -4(%ebp), %ebx
movb   -8(%ebp), %al
movb   %al, 0(%ebx)
movl   $34,-12(%ebp)
movl   $0,-16(%ebp)
movb   $'e', -16(%ebp)
leal    ascii, %ebx
addl    -12(%ebp), %ebx
movb   -16(%ebp), %al
movb   %al, 0(%ebx)
movl   $36,-20(%ebp)
movl   $0,-24(%ebp)
movb   $'w', -24(%ebp)
leal    ascii, %ebx
addl    -20(%ebp), %ebx
movb   -24(%ebp), %al
movb   %al, 0(%ebx)
movl   $33,-28(%ebp)
movl   $0,-32(%ebp)
movb   $'m', -32(%ebp)
leal    ascii, %ebx
addl    -28(%ebp), %ebx
movb   -32(%ebp), %al
movb   %al, 0(%ebx)
movl   $35,-36(%ebp)
movl   $0,-40(%ebp)
movb   $'o', -40(%ebp)
leal    ascii, %ebx
addl    -36(%ebp), %ebx
movb   -40(%ebp), %al
movb   %al, 0(%ebx)
movl   $39,-44(%ebp)
movl   $0,-48(%ebp)
movb   $')', -48(%ebp)
leal    ascii, %ebx
addl    -44(%ebp), %ebx
movb   -48(%ebp), %al
movb   %al, 0(%ebx)
movl   $32,-52(%ebp)
movl   $0,-56(%ebp)
movb   $'(', -56(%ebp)
leal    ascii, %ebx
addl    -52(%ebp), %ebx
movb   -56(%ebp), %al
movb   %al, 0(%ebx)
movl   $38,-60(%ebp)
movl   $0,-64(%ebp)
movb   $'_', -64(%ebp)
leal    ascii, %ebx
addl    -60(%ebp), %ebx
movb   -64(%ebp), %al
movb   %al, 0(%ebx)
movl   $0,-68(%ebp)
movl   -68(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl head
head:
pushl   %ebp
movl    %esp, %ebp
subl   $68, %esp
pushl    $fmt6
call   printf
addl   $4, %esp
movl   $1,-4(%ebp)
movl   $0,-8(%ebp)
movb   $'/', -8(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -4(%ebp), %ebx
movb   -8(%ebp), %al
movb   %al, 0(%ebx)
movl   $2,-12(%ebp)
movl   $0,-16(%ebp)
movb   $'\\', -16(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -12(%ebp), %ebx
movb   -16(%ebp), %al
movb   %al, 0(%ebx)
movl   $3,-20(%ebp)
movl   $0,-24(%ebp)
movb   $'_', -24(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -20(%ebp), %ebx
movb   -24(%ebp), %al
movb   %al, 0(%ebx)
movl   $4,-28(%ebp)
movl   $0,-32(%ebp)
movb   $'_', -32(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -28(%ebp), %ebx
movb   -32(%ebp), %al
movb   %al, 0(%ebx)
movl   $7,-36(%ebp)
movl   $0,-40(%ebp)
movb   $'/', -40(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -36(%ebp), %ebx
movb   -40(%ebp), %al
movb   %al, 0(%ebx)
movl   $8,-44(%ebp)
movl   $0,-48(%ebp)
movb   $'\\', -48(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -44(%ebp), %ebx
movb   -48(%ebp), %al
movb   %al, 0(%ebx)
movl   $5,-52(%ebp)
movl   $0,-56(%ebp)
movb   $'_', -56(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -52(%ebp), %ebx
movb   -56(%ebp), %al
movb   %al, 0(%ebx)
movl   $6,-60(%ebp)
movl   $0,-64(%ebp)
movb   $'_', -64(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -60(%ebp), %ebx
movb   -64(%ebp), %al
movb   %al, 0(%ebx)
movl   $0,-68(%ebp)
movl   -68(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl paws
paws:
pushl   %ebp
movl    %esp, %ebp
subl   $68, %esp
pushl    $fmt7
call   printf
addl   $4, %esp
movl   $42,-4(%ebp)
movl   $0,-8(%ebp)
movb   $'(', -8(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -4(%ebp), %ebx
movb   -8(%ebp), %al
movb   %al, 0(%ebx)
movl   $46,-12(%ebp)
movl   $0,-16(%ebp)
movb   $'(', -16(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -12(%ebp), %ebx
movb   -16(%ebp), %al
movb   %al, 0(%ebx)
movl   $44,-20(%ebp)
movl   $0,-24(%ebp)
movb   $')', -24(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -20(%ebp), %ebx
movb   -24(%ebp), %al
movb   %al, 0(%ebx)
movl   $48,-28(%ebp)
movl   $0,-32(%ebp)
movb   $')', -32(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -28(%ebp), %ebx
movb   -32(%ebp), %al
movb   %al, 0(%ebx)
movl   $43,-36(%ebp)
movl   $0,-40(%ebp)
movb   $'"', -40(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -36(%ebp), %ebx
movb   -40(%ebp), %al
movb   %al, 0(%ebx)
movl   $47,-44(%ebp)
movl   $0,-48(%ebp)
movb   $'"', -48(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -44(%ebp), %ebx
movb   -48(%ebp), %al
movb   %al, 0(%ebx)
movl   $49,-52(%ebp)
movl   $0,-56(%ebp)
movb   $'_', -56(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -52(%ebp), %ebx
movb   -56(%ebp), %al
movb   %al, 0(%ebx)
movl   $50,-60(%ebp)
movl   $0,-64(%ebp)
movb   $'/', -64(%ebp)
leal    8(%ebp), %ebx
movl    0(%ebx), %ebx
addl    -60(%ebp), %ebx
movb   -64(%ebp), %al
movb   %al, 0(%ebx)
movl   $0,-68(%ebp)
movl   -68(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl print
print:
pushl   %ebp
movl    %esp, %ebp
subl   $12, %esp
leal   8(%ebp), %ebx
movl   0(%ebx), %ebx
movl   %ebx, -4(%ebp)
pushl    -4(%ebp)
pushl    $fmt8
call   printf
addl   $8, %esp
movl   $0,-8(%ebp)
movl   -8(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
    .globl main
main:
pushl   %ebp
movl    %esp, %ebp
subl   $44, %esp
movl   $56,-8(%ebp)
movl   -8(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl   $57,-12(%ebp)
movl   $0,-16(%ebp)
leal    ascii, %ebx
addl    -12(%ebp), %ebx
movb   -16(%ebp), %al
movb   %al, 0(%ebx)
.L5:
movl    %esp, -20(%ebp)
movl   -4(%ebp), %ebx 
movl   %ebx, -24(%ebp) 
movl   $0,-28(%ebp) 
movl   -24(%ebp), %eax 
cmpl   -28(%ebp), %eax 
jge   .L7 
jmp   .L6 
.L6:
jmp    .L8 
.L7:
movl    -20(%ebp), %esp
movl    %esp, -20(%ebp)
movl   -4(%ebp), %ebx
movl   %ebx, -24(%ebp)
movl   $0,-28(%ebp)
movb   $' ', -28(%ebp)
leal    ascii, %ebx
addl    -24(%ebp), %ebx
movb   -28(%ebp), %al
movb   %al, 0(%ebx)
movl   -4(%ebp), %ebx
movl   %ebx, -32(%ebp)
movl   $1,-36(%ebp)
movl   -32(%ebp), %eax
subl   -36(%ebp), %eax
movl   %eax, -40(%ebp)
movl   -40(%ebp), %ebx
movl   %ebx, -4(%ebp)
movl    -20(%ebp), %esp
jmp    .L5
.L8:
movl    -20(%ebp), %esp
movl    %esp, -20(%ebp)
movl    %esp, -24(%ebp)
leal   ascii, %ebx 
movl   %ebx, -28(%ebp) 
pushl    -28(%ebp) 
call   breaks 
addl   $4, %esp 
movl   %eax, -32(%ebp) 
movl   $0,-36(%ebp) 
movl   -32(%ebp), %eax 
cmpl   -36(%ebp), %eax 
jg   .L10 
jmp   .L9 
.L10:
call   dead 
movl   %eax, -40(%ebp) 
movl   $0,-44(%ebp) 
movl   -40(%ebp), %eax 
cmpl   -44(%ebp), %eax 
je   .L16 
jmp   .L9 
.L9:
movl    -24(%ebp), %esp
movl    %esp, -24(%ebp)
leal   ascii, %ebx 
movl   %ebx, -28(%ebp) 
pushl    -28(%ebp) 
call   paws 
addl   $4, %esp 
movl   %eax, -32(%ebp) 
call   face 
movl   %eax, -36(%ebp) 
movl   -32(%ebp), %eax 
cmpl   -36(%ebp), %eax 
jne   .L12 
jmp   .L11 
.L12:
call   dead 
movl   %eax, -40(%ebp) 
movl   $0,-44(%ebp) 
movl   -40(%ebp), %eax 
cmpl   -44(%ebp), %eax 
je   .L16 
jmp   .L11 
.L11:
movl    -24(%ebp), %esp
movl    %esp, -24(%ebp)
call   bubbleout 
movl   %eax, -28(%ebp) 
call   bubbletext 
movl   %eax, -32(%ebp) 
movl   -28(%ebp), %eax 
cmpl   -32(%ebp), %eax 
je   .L14 
jmp   .L13 
.L14:
leal   ascii, %ebx 
movl   %ebx, -36(%ebp) 
pushl    -36(%ebp) 
call   head 
addl   $4, %esp 
movl   %eax, -40(%ebp) 
movl   $0,-44(%ebp) 
movl   -40(%ebp), %eax 
cmpl   -44(%ebp), %eax 
je   .L16 
jmp   .L13 
.L13:
movl    -24(%ebp), %esp
movl    %esp, -24(%ebp)
call   dead 
movl   %eax, -28(%ebp) 
movl   $0,-32(%ebp) 
movl   -28(%ebp), %eax 
cmpl   -32(%ebp), %eax 
je   .L16 
jmp   .L15 
.L15:
jmp    .L17 
.L16:
movl    -24(%ebp), %esp
movl    %esp, -24(%ebp)
leal   ascii, %ebx
movl   %ebx, -28(%ebp)
pushl    -28(%ebp)
call   print
addl   $4, %esp
.L17:
movl    -24(%ebp), %esp
movl    %esp, -24(%ebp)
movl   $0,-28(%ebp)
movl   -28(%ebp), %eax
movl    %ebp, %esp
popl    %ebp
ret
   .data
fmt1:   .asciz "This shouldn't print, if it does, you are cooked!!\n"
fmt2:   .asciz "This should print first\n"
fmt3:   .asciz "This should print third\n"
fmt4:   .asciz "This should print fourth\n"
fmt5:   .asciz "This should print fifth\n"
fmt6:   .asciz "This should print last\n"
fmt7:   .asciz "This should print second\n"
fmt8:   .asciz "%s"
