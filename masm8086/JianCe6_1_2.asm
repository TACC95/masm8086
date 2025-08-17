assume cs:code
code segment
    dw 0123h,0456h,0789h,0abch,0defh,0fedh,0cbah,0987h  ;占用16个内存空间
    dw 0,0,0,0,0,0,0,0,0,0  ;占用20个内存空间

    start:
        mov ax,cs
        mov ss,ax
        mov sp,24h  ;16+20=36
        mov ax,0
        mov ds,ax
        mov bx,0
        mov cx,8
        s:
            push ds:[bx]    ;push [bx]
            pop cs:[bx]     ;等同于pop ss:[bx]
            add bx,2
        
        loop s

        mov ax,4c00h
        int 21h

code ends
end start