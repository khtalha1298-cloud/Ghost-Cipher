# 👻 GhostCipher

**Multi-Byte Binary to ASCII Decoder built in 8086 Assembly Language**

GhostCipher is a COAL (Computer Organization and Assembly Language) project that converts binary input into readable ASCII characters. The program accepts multiple 8-bit binary values in one line, processes each byte, and displays the decoded text.

## ✨ Features

- **Multi-byte decoding:** Processes multiple 8-bit binary values in a single input.
- **ASCII conversion:** Converts each binary byte into its corresponding ASCII character.
- **Space-separated input:** Accepts binary bytes separated by spaces.
- **Buffered keyboard input:** Uses DOS buffered input through `INT 21h`, function `0Ah`.
- **Character-by-character processing:** Uses registers, bit shifting, and bitwise operations to build each byte.
- **Direct output:** Displays decoded characters using DOS output services.

## 🧪 Example

**Input**
```text
01001000 01101001
```

**Output**
```text
Decoded Text: Hi
```

Explanation:
- `01001000` = 72 decimal = ASCII `H`
- `01101001` = 105 decimal = ASCII `i`

## 🛠️ Technologies and Concepts

- 8086 Assembly Language
- MASM-compatible syntax
- EMU8086 or a compatible 8086/DOS environment
- DOS interrupts (`INT 21h`)
- ASCII character encoding
- Registers (`AX`, `BL`, `CX`, `DX`, `SI`)
- Bit shifting (`SHL`)
- Bitwise OR (`OR`)
- Loops, conditional jumps, and memory addressing
- DOS buffered keyboard input

## ⚙️ How It Works

1. The program displays an input prompt.
2. It reads the user's input into a buffer using `INT 21h`, function `0Ah`.
3. It uses the actual input length to determine where processing should stop.
4. The program reads the input one character at a time.
5. For each byte, it converts the ASCII digits `0` and `1` into bit values.
6. It shifts the current result left by one bit and combines the next bit using `OR`.
7. After collecting 8 bits, it prints the resulting ASCII character.
8. It skips spaces between binary bytes and continues until the input ends.

## ▶️ How to Run

1. Download or clone this repository.
2. Open the `.asm` source file in EMU8086 or another compatible 8086 assembler/emulator.
3. Assemble and run the program.
4. Enter binary values in 8-bit groups, separated by spaces.
5. View the decoded ASCII text.

The exact build steps depend on the assembler or emulator being used.

## 📏 Input Notes and Limitations

- Each intended character is represented by an **8-bit binary value**.
- Separate bytes with spaces for clear input, for example: `01001000 01101001`.
- The input buffer is configured for a maximum of 250 input characters; the practical accepted count may be lower because DOS buffered input reserves space for the Enter/ carriage-return character.
- The program does not include validation for malformed binary input. Enter only `0` and `1` digits in groups of eight, with spaces between bytes.
- Some ASCII values represent control characters rather than visible symbols, so not every decoded value will appear as a normal printable character.
- This is an educational decoder, not an encryption or security tool.

## 🎓 Project Information

- **Project Name:** GhostCipher
- **Project:** Multi-Byte Binary to ASCII Decoder
- **Course:** Computer Organization and Assembly Language (COAL)
- **Language:** 8086 Assembly
- **Author:** Khwaja Talha Hassan

## 📌 Learning Outcome

This project demonstrates how low-level assembly instructions can process binary data, construct bytes using bitwise operations, and convert numeric bit patterns into ASCII characters.
