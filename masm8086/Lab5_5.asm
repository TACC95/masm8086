assume cs:code
a segment
    db 1,2,3,4,5,6,7,8
a ends

b segment
    db 1,2,3,4,5,6,7,8
b ends

d segment   ;用c无法通过编译，原因未知
    db 0,0,0,0,0,0,0,0
d ends

code segment
    mov ax,a
    mov ds,ax

    mov bx,b
    mov es,bx 

    mov dx,d
    mov ss,dx
    mov sp,0
    mov cx,8
    mov bx,0
    s:
        mov ax,ds:[ax]
        add ax,es:[bx]
        push ax

        add bx,2
    loop s

code ends
end