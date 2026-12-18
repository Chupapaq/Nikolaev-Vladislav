section .text
global to_upper
to_upper:
.loop:
    mov al, [rcx]
    test al, al
    jz .done
    cmp al, 'a'
    jb .next
    cmp al, 'z'
    ja .next
    sub byte [rcx], 32
.next:
    inc rcx
    jmp .loop
.done:
    ret
