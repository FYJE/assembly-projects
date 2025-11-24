Assembly Language Projects

A collection of x86 Assembly (MASM/TASM) programs designed for learning and practicing low-level programming.
Each project demonstrates fundamental concepts such as character handling, looping, macros, arrays, and string manipulation.


🔹 1. BiggestAscii.asm
Description

Reads characters one by one from the keyboard and tracks the character with the highest ASCII value.
Input ends when the user enters '@', after which the program prints the maximum ASCII character.

Features

Keyboard input using INT 21h

ASCII comparison logic

Looping and branching

Simple variable storage

🔹 2. PrimesArray.asm
Description

Processes an array of integers and checks each one to determine whether it is prime.
Outputs an array of 1s and 0s representing prime or not.

Features

Uses a macro CHECK_PRIME

Array iteration with SI and DI

Division instruction for primality test

Prints the result array using DOS interrupt

🔹 3. StringCompareUpper.asm
Description

Reads two user-input strings, converts both to uppercase manually, then compares them alphabetically.

Behavior

Reads two strings using DOS function 0Ah

Converts lowercase letters 'a' → 'z' to uppercase by subtracting 20h

Compares strings char-by-char

Prints:

"Equal" → if strings match (case-insensitive)

"Not Equal" → if they differ

Features

Input buffering

ASCII manipulation

String traversal using SI & DI

Comparison loop with termination detection
