# C Learning Project

A structured environment for learning C programming with proper build tools and project organization.

## Project Structure

```
Learning C/
├── src/           # Source code files (.c)
├── build/         # Object files (.o) - auto-generated
├── bin/           # Executable files - auto-generated
├── Makefile       # Build configuration
├── .gitignore     # Git ignore rules
└── README.md      # This file
```

## Prerequisites

Make sure you have the following tools installed:

- **GCC Compiler**: `gcc --version`
- **Make**: `make --version`
- **Git**: `git --version` (optional, for version control)

### Installing on macOS

If you don't have these tools installed:

```bash
# Install Xcode Command Line Tools (includes GCC and Make)
xcode-select --install

# Or install via Homebrew
brew install gcc make
```

## Getting Started

### 1. Build and Run

```bash
# Build all programs
make

# Run the hello world program
make run PROGRAM=hello

# Or run directly
./bin/hello
```

### 2. Development Workflow

1. **Create a new program**: Add a `.c` file to the `src/` directory
2. **Build**: Run `make` to compile all programs
3. **Run**: Use `make run PROGRAM=filename` (without .c extension)
4. **Debug**: Use `make debug PROGRAM=filename` to run with gdb
5. **Clean**: Use `make clean` to remove build artifacts

### 3. Available Make Targets

- `make` or `make all` - Build all programs
- `make run PROGRAM=name` - Run a specific program
- `make debug PROGRAM=name` - Debug a program with gdb
- `make check PROGRAM=name` - Check for memory leaks with valgrind
- `make clean` - Remove build artifacts
- `make format` - Format code with clang-format
- `make help` - Show all available commands

## Example Programs

### Hello World (`src/hello.c`)
A simple program that prints "Hello, World!" to demonstrate basic C syntax.

## Learning Resources

- [The C Programming Language (K&R)](https://en.wikipedia.org/wiki/The_C_Programming_Language)
- [C Programming Tutorial](https://www.tutorialspoint.com/cprogramming/)
- [GCC Manual](https://gcc.gnu.org/onlinedocs/)
- [Make Manual](https://www.gnu.org/software/make/manual/)

## Compiler Flags Used

- `-Wall -Wextra`: Enable all warnings
- `-std=c99`: Use C99 standard
- `-g`: Include debugging information
- `-O2`: Optimize for performance

## Tips for Learning C

1. **Start Simple**: Begin with basic programs like hello world
2. **Read Warnings**: Pay attention to compiler warnings
3. **Use Debugger**: Learn to use gdb for debugging
4. **Memory Management**: Always free allocated memory
5. **Practice**: Write lots of small programs to understand concepts

Happy coding! 🚀
