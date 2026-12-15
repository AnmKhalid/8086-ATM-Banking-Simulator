# 8086 ATM Banking Simulator

A menu-driven ATM simulator written in 8086 Assembly Language and tested in the EMU8086 Web online emulator.

> **Educational simulation only.** It does not connect to a bank or process real money.

## Features
- Check current balance
- Deposit money
- Withdraw money
- Validate insufficient balance
- Validate invalid amounts and menu choices
- Display updated balance after transactions
- Exit the program

## Example Test
The initial balance is 10,000.

| Operation | Amount | Result |
|---|---:|---:|
| Initial balance | — | 10,000 |
| Deposit | 2,000 | 12,000 |
| Withdraw | 3,000 | 9,000 |
| Withdraw | 15,000 | Insufficient balance |

The balance uses a 16-bit word and is limited to 0–65,535.

## Technologies and Concepts
- 8086 Assembly Language
- EMU8086 Web emulator
- Registers and memory variables
- `MOV`, `ADD`, `SUB`, `CMP`
- Conditional and unconditional jumps
- Procedures using `CALL` and `RET`
- DOS `INT 21h` for keyboard input and screen output
- Decimal input and output

## Screenshots

### 1. ATM Main Menu
![ATM main menu](screenshots.zip/01-atm-main-menu.png)

### 2. Check Balance
![Check balance](screenshots/02-check-balance.png)

### 3. Deposit Transaction
![Deposit success and updated balance](screenshots/03-deposit-success.png)

### 4. Withdrawal Transaction
![Withdrawal success and updated balance](screenshots/04-withdrawal-success.png)

### 5. Insufficient Balance Validation
![Insufficient balance validation](screenshots/05-insufficient-balance.png)

### 6. Program Exit Message
![Program exit message](screenshots/06-exit-program-message.webp)

### 7. Exit Confirmation
![Exit confirmation](screenshots/07-exit-thank-you-screen.png)

## How to Run
1. Open https://emu8086.sergiulefter.com/
2. Open or paste the `.asm` source file in the editor.
3. Click **Compile**.
4. Click **Emulate**, then **Run**.
5. Click inside the emulator screen to enter choices and amounts.

## Project Structure
```text
ATM-Banking-Simulator/
├── ATM_Banking_Simulator.asm
├── README.md
└── screenshots/
    ├── 01-atm-main-menu.png
    ├── 02-check-balance.png
    ├── 03-deposit-success.png
    ├── 04-withdrawal-success.png
    ├── 05-insufficient-balance.png
    ├── 06-exit-program-message.webp
    └── 07-exit-thank-you-screen.png
```

## Learning Outcome
This project demonstrates arithmetic operations, comparisons, branching, procedures, registers, and basic input/output in 8086 Assembly.

## Disclaimer
This is a student learning project. It does not implement authentication, persistent account storage, transaction security, or real financial services.
