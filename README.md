# Motorola 68000 Assembly Calculator 

A mathematical calculator developed in **Motorola 68000 (m68k) Assembly**. This project was created as part of an assembly language programming course in 2nd year at EPITA to explore low-level processor architecture, string manipulation, and algorithmic logic without the use of high-level libraries.

## Status: v2 Completed
The calculator is fully implemented with standard arithmetic operator precedence (`*` and `/` evaluated before `+` and `-`), user input handling, whitespace cleanup, overflow/syntax validation, and signed integer output.

## Features Implemented 

- **Hierarchical Expression Evaluation (`GetExpr1` / `GetExpr2`)**: Evaluates expressions respecting operator precedence—`GetExpr2` handles additions and subtractions (`+`, `-`), while `GetExpr1` evaluates higher-priority multiplications and divisions (`*`, `/`) with division-by-zero protection.
- **Term & Operand Extraction (`GetNum1` / `GetNum2`)**: Isolates individual numbers (`GetNum1`) and multiplicative/divisive sub-expressions (`GetNum2`) using temporary null-termination.
- **Tiered Operator Detection (`NextOp1` / `NextOp2`)**: Scans strings separately for low-precedence operators (`+`, `-`) and high-precedence operators (`*`, `/`).
- **Signed Integer to ASCII Conversion (`Itoa`)**: Converts 16-bit signed integers into printable string characters, handling negative signs (`-`) and delegating digit conversion to `Uitoa`.
- **Unsigned Integer to ASCII Conversion (`Uitoa`)**: Converts integer values into base-10 ASCII characters using the stack.
- **String Length Calculation (`StrLen`)**: Computes the length of null-terminated strings for boundary checks.
- **String Parsing & Cleanup (`RemoveSpace`)**: Strips whitespace characters in place from the input string prior to evaluation.
- **Strict Input Validation (`IsCharError`)**: Verifies that characters are valid digits (`0-9`).
- **Overflow Protection (`IsMaxError`)**: Ensures input values do not exceed `32,767` (maximum positive 16-bit signed integer).
- **ASCII to Integer Conversion (`Atoui` / `Convert`)**: Validates and converts base-10 numeric strings into integer register values.
- **Console I/O (`Print` / `GetInput`)**: Displays strings character-by-character and reads user input into a 60-byte buffer.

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
