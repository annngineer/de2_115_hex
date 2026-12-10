# =============================================================================
# Makefile for DE2-115 Hex Display Demo
# =============================================================================
# This Makefile wraps Quartus command-line tools to build and program
# the FPGA project without using the GUI.
#
# Usage:
#   make compile        - Compile the project (synthesis + fitting + bitstream)
#   make program        - Program the FPGA via JTAG (SRAM, volatile)
#   make clean          - Remove all generated files
#   make help           - Show this help message
# =============================================================================

# Project configuration
PROJECT_NAME := de2_115_hex
TOP_LEVEL    := de2_115_top
QUARTUS_DIR  := quartus

# Quartus tools (must be in PATH)
QUARTUS_SH   := quartus_sh
QUARTUS_PGM  := quartus_pgm

# Paths (relative to repository root)
QPF_FILE     := $(QUARTUS_DIR)/$(PROJECT_NAME).qpf
OUTPUT_DIR   := $(QUARTUS_DIR)/output_files
SOF_FILE     := $(OUTPUT_DIR)/$(PROJECT_NAME).sof

# Source files (recompile if any of these change)
SRCS := $(wildcard src/*.v)

# =============================================================================
# Targets
# =============================================================================

.PHONY: all compile program clean help

# Default target
all: compile

# Compile the project - only if sources or settings changed
# SOF_FILE is the actual output; Make checks its timestamp against SRCS
$(SOF_FILE): $(SRCS)
	@echo "=== Compiling project $(PROJECT_NAME) ==="
	$(QUARTUS_SH) --flow compile $(QPF_FILE)
	@echo "=== Compilation complete ==="

compile: $(SOF_FILE)

# Program FPGA via JTAG
program: compile
	@echo "=== Programming FPGA via JTAG ==="
	$(QUARTUS_PGM) -m jtag -o "p;$(SOF_FILE)"
	@echo "=== Programming complete ==="

# Clean all generated files
clean:
	@echo "=== Cleaning generated files ==="
	rm -rf $(OUTPUT_DIR)
	rm -rf $(QUARTUS_DIR)/db
	rm -rf $(QUARTUS_DIR)/incremental_db
	rm -f $(QUARTUS_DIR)/*.rpt
	rm -f $(QUARTUS_DIR)/*.smsg
	@echo "=== Clean complete ==="

# Help
help:
	@echo "Available targets:"
	@echo "  compile        - Compile the project (default)"
	@echo "  program        - Program FPGA via JTAG (SRAM, volatile)"
	@echo "  clean          - Remove all generated files"
	@echo "  help           - Show this help message"
	@echo ""
	@echo "Project: $(PROJECT_NAME)"
	@echo "Top level: $(TOP_LEVEL)"
	@echo "Quartus dir: $(QUARTUS_DIR)"