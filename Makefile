# =============================================================================
# Makefile for DE2-115 Hex Display Demo
# =============================================================================
# This Makefile wraps Quartus command-line tools to build and program
# the FPGA project without using the GUI.
#
# Usage:
#   make compile        - Compile the project (synthesis + fitting + bitstream)
#   make program        - Program the FPGA via JTAG (SRAM, volatile)
# =============================================================================

# Project configuration
PROJECT_NAME := de2_115_hex
TOP_LEVEL    := de2_115_top
QUARTUS_DIR  := quartus

# Quartus tools (must be in PATH)
QUARTUS_SH   := quartus_sh
QUARTUS_PGM  := quartus_pgm

# Paths (relative to repository root)
QPF_FILE     := $(QUARTUS_DIR)/$(PROJECT_NAME)
OUTPUT_DIR   := $(QUARTUS_DIR)/output_files
SOF_FILE     := $(OUTPUT_DIR)/$(PROJECT_NAME).sof

# =============================================================================
# Targets
# =============================================================================

.PHONY: all compile program

# Default target
all: compile

# Compile the project
compile:
	@echo "=== Compiling project $(PROJECT_NAME) ==="
	$(QUARTUS_SH) --flow compile $(QPF_FILE)
	@echo "=== Compilation complete ==="

# Program FPGA via JTAG (volatile, lost on power cycle)
program: compile
	@echo "=== Programming FPGA via JTAG ==="
	$(QUARTUS_PGM) -m jtag -o "p;$(SOF_FILE)"
	@echo "=== Programming complete ==="
