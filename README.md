# m68k Assembly Calculator 

A mathematical calculator developed in **Motorola 68000 (m68k) Assembly**. This project was created as part of an assembly language programming course in 2nd year at EPITA to explore low-level processor architecture, string manipulation, and algorithmic logic without the use of high-level libraries.

## Status: WIP
The mathematical evaluation engine and string conversion routines are now implemented. The program can parse sequential operators and calculate expressions. The final step remaining is to build the `Main` execution loop to handle user I/O and link the components together.

## Features Implemented

* **Expression Evaluation (`GetExpr`)**: Parses and calculates full mathematical expressions sequentially. Supports addition, subtraction, multiplication, and division, including division-by-zero protection.
* **Number Extraction (`GetNum`)**: Isolates and extracts individual operands from a larger string expression for sequential processing.
* **Integer to ASCII Conversion (`Uitoa`)**: Converts computed mathematical integer results back into printable base-10 string characters using the stack.
* **String Length Calculation (`StrLen`)**: Computes the length of null-terminated strings for boundary checking.
* **String Parsing & Cleanup (`RemoveSpace`)**: Dynamically reads input strings and strips out all whitespace to prepare for evaluation.
* **Operator Detection (`NextOp`)**: Scans user input to identify basic arithmetic operators (`+`, `-`, `*`, `/`).
* **Strict Input Validation (`IsCharError`)**: Iterates through the input to ensure only valid digits (`0-9`) are processed.
* **Overflow Protection (`IsMaxError`)**: Prevents crashes by validating that input values do not exceed `32,767` (the maximum positive value for a 16-bit signed integer).
* **ASCII to Integer Conversion (`Atoui` / `Convert`)**: Converts raw string character inputs into base-10 numerical values in processor registers for arithmetic operations.
* **Console Output (`Print`)**: Handles character-by-character output to the screen.

## Project Structure

* `calculator.asm`: The main assembly source file containing the vector initialization, data sections, and logical subroutines.
* `PrintChar.bin`: An external binary dependency required for displaying characters (imported via `incbin`).

## Getting Started

### Prerequisites
To assemble and run this project, you will need an m68k emulator. [EASy68k](http://www.easy68k.com/) is highly recommended as it provides an integrated editor, assembler, and simulator.

### Running the Project
1. Clone this repository:
   ```bash
   git clone [https://github.com/your-username/m68k-calculator.git](https://github.com/your-username/m68k-calculator.git)
   ```

 * Open ``calculator.asm`` in your m68k emulator (e.g., EASy68k).
 * Ensure PrintChar.bin is located in the same directory as the source file.
 * Assemble the source code.
 * Run the generated executable.

Note: The Main routine currently triggers an illegal instruction as a placeholder. Future commits will implement the primary calculator loop here.
