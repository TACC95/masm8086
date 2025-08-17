assume cs:code
code segment
    mov ax,0600h
    mov ss,ax
    mov ax,100h
    mov sp,ax
    mov ax,0
    mov ds,ax
    mov bx,0
    mov cx,10h
    s:push ds:[bx] ;ds:[bx]
      add bx,2
    
    loop s

    mov ax,0600h
    mov ss,ax
    mov ax,0E0h
    mov sp,ax
    mov ax,800h
    mov es,ax
    mov bx,100h
    mov cx,10h

    s0:pop es:[bx] ;注意es不是600，不要搞反了，pop 800:[bx]指的是，将ss:sp的数据
                   ;转移到800:[bx]中
       sub bx,2

    loop s0

    mov ax,4c00h
    int 21h
code ends
end