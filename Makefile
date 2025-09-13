# C Learning Project Makefile
# Compiler and flags
CC = gcc
CFLAGS = -Wall -Wextra -std=c99 -g -O2
LDFLAGS = 

# Directories
SRC_DIR = src
BUILD_DIR = build
BIN_DIR = bin

# Create directories if they don't exist
$(shell mkdir -p $(SRC_DIR) $(BUILD_DIR) $(BIN_DIR))

# Source files (automatically find all .c files in src/)
SOURCES = $(wildcard $(SRC_DIR)/*.c)
OBJECTS = $(SOURCES:$(SRC_DIR)/%.c=$(BUILD_DIR)/%.o)
TARGETS = $(SOURCES:$(SRC_DIR)/%.c=$(BIN_DIR)/%)

# Default target
all: $(TARGETS)

# Build individual programs
$(BIN_DIR)/%: $(BUILD_DIR)/%.o
	@echo "Linking $@"
	$(CC) $(LDFLAGS) $< -o $@

# Compile object files
$(BUILD_DIR)/%.o: $(SRC_DIR)/%.c
	@echo "Compiling $<"
	$(CC) $(CFLAGS) -c $< -o $@

# Clean build artifacts
clean:
	@echo "Cleaning build artifacts..."
	rm -rf $(BUILD_DIR)/*
	rm -rf $(BIN_DIR)/*

# Clean everything including source files
distclean: clean
	@echo "Cleaning source files..."
	rm -f $(SRC_DIR)/*.c

# Run a specific program (usage: make run PROGRAM=hello)
run: $(BIN_DIR)/$(PROGRAM)
	@echo "Running $(BIN_DIR)/$(PROGRAM)"
	./$(BIN_DIR)/$(PROGRAM)

# Debug a specific program (usage: make debug PROGRAM=hello)
debug: $(BIN_DIR)/$(PROGRAM)
	@echo "Debugging $(BIN_DIR)/$(PROGRAM) with gdb"
	gdb $(BIN_DIR)/$(PROGRAM)

# Check for memory leaks with valgrind (usage: make check PROGRAM=hello)
check: $(BIN_DIR)/$(PROGRAM)
	@echo "Checking $(BIN_DIR)/$(PROGRAM) with valgrind"
	valgrind --leak-check=full --show-leak-kinds=all ./$(BIN_DIR)/$(PROGRAM)

# Format code with clang-format
format:
	@echo "Formatting C code..."
	find $(SRC_DIR) -name "*.c" -exec clang-format -i {} \;

# Show help
help:
	@echo "Available targets:"
	@echo "  all      - Build all programs"
	@echo "  clean    - Remove build artifacts"
	@echo "  distclean- Remove everything including source files"
	@echo "  run      - Run a program (usage: make run PROGRAM=hello)"
	@echo "  debug    - Debug a program with gdb (usage: make debug PROGRAM=hello)"
	@echo "  check    - Check for memory leaks (usage: make check PROGRAM=hello)"
	@echo "  format   - Format code with clang-format"
	@echo "  help     - Show this help message"

# Declare phony targets
.PHONY: all clean distclean run debug check format help
