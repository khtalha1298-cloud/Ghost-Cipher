; COAL Final Project: Multi Byte Binary to ASCII Decoder

.model small
.stack 100h

.data
    prompt    db 'Enter binary bytes (e.g. 01001000 01101001): $'
    outMsg    db 13, 10, 'Decoded Text: $'
    buffer    db 250         ; Max buffer size expanded to 250 bytes
              db ?           ; Actual length counter
              db 250 dup(0)  ; Input storage buffer

.code
main:
    mov ax, @data
    mov ds, ax

    ; 1. Print Prompt
    mov dx, offset prompt
    mov ah, 09h
    int 21h

    ; 2. Take String Input
    mov dx, offset buffer
    mov ah, 0Ah
    int 21h

    ; Print Output Header
    mov dx, offset outMsg
    mov ah, 09h
    int 21h

    ; 3. Setup Pointers for Processing Multiple Bytes
    mov si, offset buffer + 2   ; SI points to the start of user input
    
    ; Get actual length entered by user
    xor cx, cx
    mov cl, [buffer + 1]        
    add cx, si                  ; CX will act as our end-of-string pointer boundary

next_byte:
    cmp si, cx                  ; Check if we reached the end of the input
    jge exit_program

    xor bl, bl                  ; BL will store the assembled 8-bit character
    mov dx, 8                   ; Inner loop counter for 8 bits

bit_loop:
    cmp si, cx                  ; Bounds check
    jge print_char

    mov al, [si]                ; Fetch current character ('0', '1', or space)
    
    cmp al, ' '                 ; Is it a space separating bytes?
    je skip_space

    cmp al, 13                  ; Carriage return (Enter key)?
    je exit_program

    sub al, '0'                 ; Convert ASCII '0'/'1' to binary 0/1
    shl bl, 1                   ; Shift existing bits left
    or bl, al                   ; Combine new bit into BL

    inc si                      ; Move to next bit character
    dec dx                      ; Decrease 8-bit counter
    jnz bit_loop

print_char:
    ; Print the decoded character stored in BL
    mov dl, bl
    mov ah, 02h
    int 21h
    
    ; If we stopped because of a space, skip past it to the next byte
    cmp byte ptr [si], ' '
    je skip_space
    jmp next_byte

skip_space:
    inc si                      ; Skip the space character
    jmp next_byte

exit_program:
    ; Exit Program safely
    mov ax, 4Ch
    int 21h

end main