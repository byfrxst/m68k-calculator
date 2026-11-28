# Motorola 68000 Assembly Calculator 

A mathematical calculator developed in **Motorola 68000 (m68k) Assembly**. This project was created as part of an assembly language programming course in 2nd year at EPITA to explore low-level processor architecture, string manipulation, and algorithmic logic without the use of high-level libraries.

## Status: v1 Completed (v2 Planned)
* **v1 (Current)**: Full end-to-end calculator with sequential left-to-right evaluation (`+`, `-`, `*`, `/`), user input via `GetInput`, whitespace removal, error handling, signed integer conversion (`Itoa`), and console output via `Print`.
* **v2 (Upcoming)**: Refactoring expression evaluation to support standard operator precedence (`*` and `/` before `+` and `-`) by splitting `NextOp`, `GetNum`, and `GetExpr` into two-tier subroutines.

## Features Implemented (v1)

* **Expression Evaluation (`GetExpr`)**: Parses and calculates full mathematical expressions sequentially. Supports addition, subtraction, multiplication, and division, including division-by-zero protection.
* **Signed Integer to ASCII Conversion (`Itoa`)**: Converts 16-bit signed integers into printable string characters, properly handling negative signs and leveraging `Uitoa`.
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
* `GetInput.bin`: An external binary dependency required for getting a string of character keyed in by a user (imported via `incbin`).

## Getting Started

### Prerequisites
To edit, assemble, and run this project, you will need:
* **[Geany](https://www.geany.org/)**: A lightweight text editor and IDE.
* *Note: Ensure your Geany Build Commands (Build -> Set Build Commands) are properly configured to use your m68k assembler and emulator.*

### Running the Project
1. Clone this repository:
   ```bash
   git clone [https://github.com/your-username/m68k-calculator.git](https://github.com/your-username/m68k-calculator.git)
   ```
2. Ensure ``PrintChar.bin`` and ``GetInput.bin`` are located in the same directory as the source file.

3. Open ``calculator.asm`` in your m68k emulator

4. Compile/Assemble the code by clicking Build (or pressing ``F8``/``F9``, depending on your Geany configuration).

5. Run the generated executable by clicking Execute (or pressing ``F5``).

Note: The Main routine currently triggers an illegal instruction as a placeholder. Future commits will implement the primary calculator loop here.
