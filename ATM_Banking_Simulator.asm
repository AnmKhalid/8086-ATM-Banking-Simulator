org 100h

jmp start

; =============== DATA SECTION ===============

balance dw 10000
amount  dw 0

titleMsg db 13,10,'===== ATM BANKING SYSTEM =====',13,10,'$'

menuMsg db 13,10,'1. Check Balance',13,10
        db '2. Deposit Money',13,10
        db '3. Withdraw Money',13,10
        db '4. Exit',13,10
        db 'Enter your choice: $'

balanceMsg db 13,10,'Your current balance is: $'
depositMsg db 13,10,'Enter deposit amount: $'
withdrawMsg db 13,10,'Enter withdrawal amount: $'

depositSuccess db 13,10,'Deposit successful!',13,10,'$'
withdrawSuccess db 13,10,'Withdrawal successful!',13,10,'$'

insufficientMsg db 13,10,'Insufficient balance!',13,10,'$'
invalidMsg db 13,10,'Invalid amount! Enter a number from 1 to 65535.',13,10,'$'
invalidChoice db 13,10,'Invalid menu choice!',13,10,'$'

exitMsg db 13,10,'Thank you for using our ATM!',13,10,'$'
newLineMsg db 13,10,'$'

; =============== MAIN PROGRAM ===============

start:

    mov dx, offset titleMsg
    mov ah, 09h
    int 21h

mainMenu:

    mov dx, offset menuMsg
    mov ah, 09h
    int 21h

    ; Read menu choice

    mov ah, 01h
    int 21h

    ; Preserve AL while printing newline

    call NewLine

    cmp al, '1'
    je checkBalance

    cmp al, '2'
    je depositMoney

    cmp al, '3'
    je withdrawMoney

    cmp al, '4'
    je exitProgram

    jmp wrongChoice

; =============== CHECK BALANCE ===============

checkBalance:

    mov dx, offset balanceMsg
    mov ah, 09h
    int 21h

    mov ax, balance
    call PrintNumber

    call NewLine
    jmp mainMenu

; =============== DEPOSIT MONEY ===============

depositMoney:

    mov dx, offset depositMsg
    mov ah, 09h
    int 21h

    call ReadNumber
    jc invalidInput

    cmp ax, 0
    je invalidInput

    mov amount, ax

    ; Add deposit to balance

    mov ax, balance
    add ax, amount

    ; Prevent overflow

    jc invalidInput

    mov balance, ax

    mov dx, offset depositSuccess
    mov ah, 09h
    int 21h

    jmp checkBalance

; =============== WITHDRAW MONEY ===============

withdrawMoney:

    mov dx, offset withdrawMsg
    mov ah, 09h
    int 21h

    call ReadNumber
    jc invalidInput

    cmp ax, 0
    je invalidInput

    mov amount, ax

    ; Check available balance

    mov ax, amount
    cmp ax, balance
    ja insufficientBalance

    ; Subtract withdrawal amount

    mov ax, balance
    sub ax, amount

    mov balance, ax

    mov dx, offset withdrawSuccess
    mov ah, 09h
    int 21h

    jmp checkBalance

; =============== INSUFFICIENT BALANCE ===============

insufficientBalance:

    mov dx, offset insufficientMsg
    mov ah, 09h
    int 21h

    jmp mainMenu

; =============== INVALID INPUT ===============

invalidInput:

    mov dx, offset invalidMsg
    mov ah, 09h
    int 21h

    jmp mainMenu

wrongChoice:

    mov dx, offset invalidChoice
    mov ah, 09h
    int 21h

    jmp mainMenu

; =============== READ DECIMAL NUMBER ===============
; Returns number in AX.
; Carry flag = 1 if input is invalid or too large.

ReadNumber:

    xor bx, bx

readDigit:

    mov ah, 01h
    int 21h

    cmp al, 13
    je numberFinished

    cmp al, '0'
    jb badNumber

    cmp al, '9'
    ja badNumber

    ; Convert ASCII digit into number

    sub al, '0'
    xor ah, ah
    mov si, ax

    ; BX * 10 + digit

    mov ax, bx
    mov cx, 10
    mul cx

    cmp dx, 0
    jne badNumber

    add ax, si
    jc badNumber

    mov bx, ax

    jmp readDigit

numberFinished:

    call NewLine

    mov ax, bx
    clc
    ret

badNumber:

    ; Clear remaining keyboard input

flushInput:

    mov ah, 01h
    int 21h

    cmp al, 13
    jne flushInput

    call NewLine

    stc
    ret

; =============== PRINT DECIMAL NUMBER ===============

PrintNumber:

    cmp ax, 0
    jne convertNumber

    mov dl, '0'
    mov ah, 02h
    int 21h
    ret

convertNumber:

    xor cx, cx
    mov bx, 10

divideLoop:

    xor dx, dx
    div bx

    push dx
    inc cx

    cmp ax, 0
    jne divideLoop

printLoop:

    pop dx

    add dl, '0'
    mov ah, 02h
    int 21h

    loop printLoop

    ret

; =============== NEW LINE ===============

NewLine:

    push ax

    mov dx, offset newLineMsg
    mov ah, 09h
    int 21h

    pop ax
    ret

; =============== EXIT PROGRAM ===============

exitProgram:

    mov dx, offset exitMsg
    mov ah, 09h
    int 21h

    mov ah, 4Ch
    int 21h