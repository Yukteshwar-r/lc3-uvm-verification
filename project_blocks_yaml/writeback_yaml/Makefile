# *********************************************************************************************
# UVMF Makefile for YAML-based testbench generation
# This Makefile supports generating testbench code from YAML files and building/running tests
# *********************************************************************************************

# UVMF library directory - points to where UVMF is installed
UVMF_HOME ?= ../../UVMF_2023.4_2

# Python executable - use the 'py' alias or specify path directly
PYTHON ?= /usr/bin/python3.11

# Destination directory for generated output
GENERATED_DIR ?= writeback_template_output

# YAML configuration files - add your YAML files here
# YAML_FILES = writeback_yaml_cfg.f

# Optional: Use a filelist approach if you have multiple YAML files
YAML_FILELIST = writeback_cfg_yaml.f

# Clean generated files?
CLEAN_GEN ?= 0

# *********************************************************************************************
.PHONY: help gen clean clean_gen all test list_yaml

# Default target
all: help

# Show help message
help:
	@echo "UVMF YAML Testbench Generation Makefile"
	@echo "========================================"
	@echo ""
	@echo "Available targets:"
	@echo "  make gen        - Generate testbench code from YAML files"
	@echo "  make list_yaml  - Show YAML files that will be processed"
	@echo "  make clean_gen  - Remove generated code"
	@echo "  make clean      - Remove all generated files and logs"
	@echo "  make help       - Show this help message"
	@echo ""
	@echo "Example YAML file structure:"
	@echo "  - Interface YAML: defines interface, ports, transaction variables"
	@echo "  - Environment YAML: defines environment and agent configuration"
	@echo "  - Bench YAML: defines testbench configuration"
	@echo ""
	@echo "Variables:"
	@echo "  UVMF_HOME     = $(UVMF_HOME)"
	@echo "  GENERATED_DIR = $(GENERATED_DIR)"
	@echo "  YAML_FILES    = $(YAML_FILES)"
	@echo ""
	@echo "To run simulations after generation, go to:"
	@echo "  $(GENERATED_DIR)/project_benches/<bench_name>/sim"
	@echo "  and use: make debug, make cli, or make build"

# Show which YAML files will be processed
list_yaml:
	@echo "YAML files to be processed:"
	@if [ -n "$(YAML_FILELIST)" ] && [ -f "$(YAML_FILELIST)" ]; then \
		echo "Reading from filelist: $(YAML_FILELIST)"; \
		echo ""; \
		while IFS= read -r line || [ -n "$$line" ]; do \
			file=$$(echo "$$line" | sed 's/^[[:space:]]*//;s/[[:space:]]*$$//'); \
			if [ -n "$$file" ] && [ "$${file#\#}" = "$$file" ] && [ "$${file#//}" = "$$file" ]; then \
				if [ -f "$$file" ]; then \
					echo "  [OK] $$file"; \
				else \
					echo "  [MISSING] $$file"; \
				fi; \
			fi; \
		done < "$(YAML_FILELIST)"; \
	elif [ -n "$(YAML_FILES)" ]; then \
		for file in $(YAML_FILES); do \
			if [ -f $$file ]; then \
				echo "  [OK] $$file"; \
			else \
				echo "  [MISSING] $$file"; \
			fi; \
		done; \
	else \
		echo "  ERROR: No YAML files or filelist specified"; \
	fi

# Generate testbench code from YAML files
gen: check_uvmf check_yaml
	@echo "Generating UVMF testbench from YAML files..."
	@echo "UVMF_HOME: $(UVMF_HOME)"
	@echo "Output directory: $(GENERATED_DIR)"
	@echo ""
	@if [ -z "$(YAML_FILELIST)" ]; then \
		# Direct file approach \
		$(PYTHON) $(UVMF_HOME)/scripts/yaml2uvmf.py \
			$(YAML_FILES) \
			-d $(GENERATED_DIR); \
	else \
		# Filelist approach \
		$(PYTHON) $(UVMF_HOME)/scripts/yaml2uvmf.py \
			-f $(YAML_FILELIST) \
			-d $(GENERATED_DIR); \
	fi
	@echo ""
	@echo "Generation complete! Output in: $(GENERATED_DIR)"
	@echo ""
	@echo "Next steps:"
	@echo "  cd $(GENERATED_DIR)/project_benches/<bench_name>/sim"
	@echo "  make debug  # Run in GUI mode"
	@echo "  make cli    # Run in CLI mode"

# Check if UVMF_HOME exists
check_uvmf:
	@if [ ! -d "$(UVMF_HOME)" ]; then \
		echo "ERROR: UVMF_HOME directory not found: $(UVMF_HOME)"; \
		echo "Please set UVMF_HOME environment variable or edit Makefile"; \
		exit 1; \
	fi
	@if [ ! -f "$(UVMF_HOME)/scripts/yaml2uvmf.py" ]; then \
		echo "ERROR: yaml2uvmf.py not found at: $(UVMF_HOME)/scripts/yaml2uvmf.py"; \
		exit 1; \
	fi
	@echo "UVMF checks successful."

# Check if YAML files exist
check_yaml:
	@if [ -z "$(YAML_FILES)" ] && [ -z "$(YAML_FILELIST)" ]; then \
		echo "ERROR: No YAML files specified"; \
		echo "Please edit Makefile and add YAML_FILES or YAML_FILELIST"; \
		exit 1; \
	fi
	@if [ -n "$(YAML_FILELIST)" ] && [ ! -f "$(YAML_FILELIST)" ]; then \
		echo "ERROR: YAML filelist not found: $(YAML_FILELIST)"; \
		exit 1; \
	fi
	@missing=0; \
	for file in $(YAML_FILES); do \
		if [ ! -f $$file ]; then \
			echo "ERROR: YAML file not found: $$file"; \
			missing=1; \
		fi; \
	done; \
	if [ $$missing -eq 1 ]; then \
		exit 1; \
	fi
	@echo "YAML checks successful."

# Clean generated testbench code
clean_gen:
	@echo "Removing generated testbench code..."
	rm -rf $(GENERATED_DIR)
	@echo "Clean complete"

# Clean everything including logs
clean: clean_gen
	@echo "Cleaning all generated files and logs..."
	rm -f *.log *.vstf *.transcript.txt
	@echo "Clean complete"

# *********************************************************************************************
# Example usage:
# *********************************************************************************************
# 
# 1. Single interface YAML file:
#    YAML_FILES = my_interface.yaml
#    make gen
#
# 2. Multiple YAML files (direct):
#    YAML_FILES = intf.yaml env.yaml bench.yaml
#    make gen
#
# 3. Using a filelist (like the examples):
#    YAML_FILELIST = yaml_configs.f
#    make gen
#
# 4. After generation, run simulation:
#    cd uvmf_template_output/project_benches/mybenc/sim
#    make debug   # GUI mode
#    make cli     # CLI mode
#
# *********************************************************************************************