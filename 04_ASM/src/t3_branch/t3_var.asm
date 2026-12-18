section .text
global t3_var
t3_var:
    xor eax, eax
.loop:
    shr rcx, 1
    adc rax, 0
    test rcx, rcx
    jnz .loop
    ret
