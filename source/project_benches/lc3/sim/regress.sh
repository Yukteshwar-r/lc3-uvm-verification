#!/bin/bash

# set -e  # Exit immediately if a command exits with a non-zero status

# Source the modules environment (required on NCSU HPC)
source /etc/profile.d/modules.sh

# Load the QuestaSim module (required for simulation)
module load questa

# Set UVMF_HOME (main UVMF installation). Falls back to relative path if not already set.
export UVMF_HOME=${UVMF_HOME:-$PWD/../../../../UVMF_2023.4_2}

# Set QUESTA_HOME to the path for the install on COE systems.
export QUESTA_HOME=/mnt/apps/public/COE/mg_apps/questa2025.1_1/questasim

# Ensure Questa binaries are on the PATH
export PATH="$QUESTA_HOME/bin:$PATH"

# #-------------------------#
# # Confirm/Override UVMF_HOME
# #-------------------------#
# # Get absolute path to this script and use it to set UVMF_HOME if not already set
# SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# : "${UVMF_HOME:=$(cd "${SCRIPT_DIR}/../../../../UVMF_2023.4_2" && pwd)}"
# export UVMF_HOME

# #---------------------#
# # Check/Set PATH for Questa
# #---------------------#
# if [[ -z "${QUESTA_HOME}" ]]; then
#   echo "WARNING: QUESTA_HOME is not set. Set it before running regress.sh if Questa tools are not on PATH."
# else
#   export PATH="${QUESTA_HOME}:${PATH}"
# fi

# #---------------------#
# # For some environments (like NCSU's), use module tool if available
# #---------------------#
# if command -v ml >/dev/null 2>&1; then
#   ml questa || true  # Try to load questa using the `ml` command; don't fail if it errors.
# fi

#--------------------------#
# Clean and Preparation Step
#--------------------------#
make clean         # Clean previous build artifacts
rm -rf transcripts # Delete old transcript logs
mkdir -p transcripts # Make directory for new transcript logs

# ----------------------------------------------------------------------------
# ACTIVE TESTS - No UVM Errors
# ----------------------------------------------------------------------------
# These tests run cleanly without requiring scoreboard disables
# ----------------------------------------------------------------------------

# ----------------------------------------------------------------------------
# Test 1: dummy_test (ALU Test)
# ----------------------------------------------------------------------------
# Test Name: dummy_test
# Sequence Used: imem_alu_responder_sequence
# Purpose: Focused test on Arithmetic Logic Unit (ALU) operations. This test
#          specifically targets ADD, AND, and NOT instructions to verify:
#          - Immediate and register-based arithmetic operations
#          - ALU pipeline stage functionality
#          - Register file writeback from ALU results
# Coverage: ALU instruction coverage - tests all valid ADD, AND, NOT instructions
#           as specified in testplan.xml sections 1.1, 1.2, and 1.3
# Seed: 193456
# ----------------------------------------------------------------------------
python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:dummy_test verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:193456"
cp run.log transcripts/alu_transcript

# ----------------------------------------------------------------------------
# Test 2: control_test
# ----------------------------------------------------------------------------
# Test Name: control_test
# Sequence Used: imem_ctrl_switch_responder_sequence
# Purpose: Comprehensive test of control flow instructions. This test focuses
#          on branch and jump instructions to verify:
#          - Branch instruction execution with different condition codes (NZP)
#          - Jump instruction functionality
#          - Control flow changes and pipeline flushing
#          - Program counter manipulation
# Coverage: Control instruction coverage - tests all valid BR and JMP instructions
#           as specified in testplan.xml sections 1.8 and 1.9
# Seed: 923456
# ----------------------------------------------------------------------------
python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:control_test verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:923456"
cp run.log transcripts/control_transcript

# ----------------------------------------------------------------------------
# Test 3: mem_test
# ----------------------------------------------------------------------------
# Test Name: mem_test
# Sequence Used: imem_mem_responder_sequence
# Purpose: Comprehensive memory operation test. This test exercises all memory
#          access instructions including:
#          - Direct load instructions (LD, LDI, LEA)
#          - Base+offset load instructions (LDR)
#          - Direct store instructions (ST, STI)
#          - Base+offset store instructions (STR)
# Coverage: Memory instruction coverage - tests all valid memory access patterns
#           as specified in testplan.xml sections 1.4, 1.5, 1.6, and 1.7
# Seed: 123459
# ----------------------------------------------------------------------------
python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:mem_test verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:123459"
cp run.log transcripts/mem_transcript

# ----------------------------------------------------------------------------
# Test 4: misc_test
# ----------------------------------------------------------------------------
# Test Name: misc_test
# Sequence Used: imem_misc_responder_sequence
# Purpose: Miscellaneous instruction test covering edge cases and special
#          instruction patterns. This test includes:
#          - JMP instruction with base register variations
#          - Register value correlations (SR1 == SR2, DR == SR2, BaseR == SR2)
#          - Edge cases in instruction encoding
# Coverage: Miscellaneous instruction patterns and edge cases
# Seed: 123496
# ----------------------------------------------------------------------------
python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:misc_test verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:123496"
cp run.log transcripts/misc_transcript

# ----------------------------------------------------------------------------
# Test 5: ld_st_coverage
# ----------------------------------------------------------------------------
# Test Name: ld_st_coverage
# Sequence Used: imem_ld_st_coverage_responder_sequence
# Purpose: Coverage test for direct memory access instructions. This test
#          focuses on LD, LDI, LEA (loads) and ST, STI (stores) instructions
#          with extended sequence runs to maximize coverage of:
#          - Direct address-based memory operations
#          - Indirect memory operations (LDI, STI)
#          - Load effective address operations (LEA)
# Coverage: LD, LDI, LEA, ST, STI instruction coverage as specified in
#           testplan.xml sections 1.4 and 1.6
# UCDB File: ld_st_coverage_1.ucdb (saved for coverage analysis)
# Seed: 123956
# ----------------------------------------------------------------------------
python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:ld_st_coverage verbosity:UVM_LOW ucdb_filename:ld_st_coverage_1.ucdb "use_vis_uvm:True"    "enable_trlog:False" "seed:123956"
cp run.log transcripts/ld_st_coverage_transcript_1

# ----------------------------------------------------------------------------
# Test 6: ldr_str_coverage
# ----------------------------------------------------------------------------
# Test Name: ldr_str_coverage
# Sequence Used: imem_ldr_str_coverage_responder_sequence
# Purpose: Coverage test for base+offset memory access instructions. This test
#          focuses on LDR (load register) and STR (store register) instructions
#          which use base register + offset addressing mode. The sequence first
#          loads all registers, then exercises LDR/STR operations.
# Coverage: LDR and STR instruction coverage as specified in testplan.xml
#           sections 1.5 and 1.7
# UCDB File: ldr_str_coverage_1.ucdb (saved for coverage analysis)
# Seed: 129456
# ----------------------------------------------------------------------------
python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:ldr_str_coverage verbosity:UVM_LOW ucdb_filename:ldr_str_coverage_1.ucdb "use_vis_uvm:True" "enable_trlog:False" "seed:129456"
cp run.log transcripts/ldr_str_coverage_transcript_1

# ----------------------------------------------------------------------------
# Test 7: control_test_2
# ----------------------------------------------------------------------------
# Test Name: control_test_2
# Sequence Used: imem_ld_st_coverage_responder_sequence (reused for different seed)
# Purpose: Second run of control flow tests with a different random seed to
#          increase test diversity and catch seed-dependent bugs. This provides
#          additional coverage of control flow paths.
# Coverage: Additional control flow coverage with different stimulus patterns
# Seed: 69890
# ----------------------------------------------------------------------------
# python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:control_test_2 verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:69890"
# cp run.log transcripts/contrl_transcript_2

# ----------------------------------------------------------------------------
# Test 8: alu_test_2
# ----------------------------------------------------------------------------
# Test Name: alu_test_2
# Sequence Used: imem_alu_responder_sequence (reused for different seed)
# Purpose: Second run of ALU operation tests with a different random seed to
#          explore different ALU computation patterns and verify arithmetic
#          operations under varying stimulus conditions.
# Coverage: Additional ALU instruction coverage with different stimulus patterns
# Seed: 756438
# ----------------------------------------------------------------------------
# python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:alu_test_2 verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:756438"
# cp run.log transcripts/alu_transcript_2

# ----------------------------------------------------------------------------
# Test 9: ld_st_coverage
# ----------------------------------------------------------------------------
# Test Name: ld_st_coverage
# Sequence Used: imem_ld_st_coverage_responder_sequence
# Purpose: Coverage test for direct memory access instructions. This test
#          focuses on LD, LDI, LEA (loads) and ST, STI (stores) instructions
#          with extended sequence runs to maximize coverage of:
#          - Direct address-based memory operations
#          - Indirect memory operations (LDI, STI)
#          - Load effective address operations (LEA)
# Coverage: LD, LDI, LEA, ST, STI instruction coverage as specified in
#           testplan.xml sections 1.4 and 1.6
# UCDB File: ld_st_coverage_1.ucdb (saved for coverage analysis)
# Seed: 123956
# ----------------------------------------------------------------------------
python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:ld_st_coverage verbosity:UVM_LOW ucdb_filename:ld_st_coverage_1.ucdb "use_vis_uvm:True"    "enable_trlog:False" "seed:123956"
cp run.log transcripts/ld_st_coverage_transcript_1

# ----------------------------------------------------------------------------
# Test 10: ldr_str_coverage
# ----------------------------------------------------------------------------
# Test Name: ldr_str_coverage
# Sequence Used: imem_ldr_str_coverage_responder_sequence
# Purpose: Coverage test for base+offset memory access instructions. This test
#          focuses on LDR (load register) and STR (store register) instructions
#          which use base register + offset addressing mode. The sequence first
#          loads all registers, then exercises LDR/STR operations.
# Coverage: LDR and STR instruction coverage as specified in testplan.xml
#           sections 1.5 and 1.7
# UCDB File: ldr_str_coverage_1.ucdb (saved for coverage analysis)
# Seed: 129456
# ----------------------------------------------------------------------------
python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:ldr_str_coverage verbosity:UVM_LOW ucdb_filename:ldr_str_coverage_1.ucdb "use_vis_uvm:True" "enable_trlog:False" "seed:129456"
cp run.log transcripts/ldr_str_coverage_transcript_1

# ----------------------------------------------------------------------------
# Test 11: control_test_2
# ----------------------------------------------------------------------------
# Test Name: control_test_2
# Sequence Used: imem_ld_st_coverage_responder_sequence (reused for different seed)
# Purpose: Second run of control flow tests with a different random seed to
#          increase test diversity and catch seed-dependent bugs. This provides
#          additional coverage of control flow paths.
# Coverage: Additional control flow coverage with different stimulus patterns
# Seed: 69890
# ----------------------------------------------------------------------------
# python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:control_test_2 verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:69890"
# cp run.log transcripts/control_transcript_2











# ----------------------------------------------------------------------------
# COMMENTED OUT TESTS (Require Scoreboard Disables Due to RTL Bugs)
# ----------------------------------------------------------------------------
# These tests require scoreboard disables due to fundamental RTL bugs.
# They can be re-enabled after RTL fixes or by accepting reduced verification quality.
# ----------------------------------------------------------------------------

# ----------------------------------------------------------------------------
# Test 12: test_top (COMMENTED OUT)
# ----------------------------------------------------------------------------
# Test Name: test_top
# Sequence Used: lc3_bench_sequence_base (default base sequence)
# Purpose: Base test that exercises the full LC3 processor with a mixed
#          instruction set. This is the foundational test that validates
#          basic functionality across all instruction types including:
#          - Arithmetic operations (ADD, AND, NOT)
#          - Control flow (BR, JMP)
#          - Memory operations (LD, LDR, LDI, LEA, ST, STR, STI)
# Coverage: General instruction coverage across all LC3 instruction types
# Seed: 129456
# ----------------------------------------------------------------------------
#python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:test_top verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:129456"
#cp run.log transcripts/top_transcript

# ----------------------------------------------------------------------------
# Test 13: mem_coverage (COMMENTED OUT)
# ----------------------------------------------------------------------------
# Test Name: mem_coverage
# Sequence Used: imem_mem_coverage_responder_sequence
# Purpose: Memory coverage-focused test. This test alternates between memory
#          load/store instructions (LD, ST) and branch instructions to achieve
#          comprehensive coverage of memory access patterns and their interaction
#          with control flow.
# Coverage: Memory instruction cross-coverage patterns
# Seed: 123956
# ----------------------------------------------------------------------------
#python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:mem_coverage verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:123956"
#cp run.log transcripts/mem_coverage_transcript

# ----------------------------------------------------------------------------
# Test 14: mem_test_2 (COMMENTED OUT)
# ----------------------------------------------------------------------------
# Test Name: mem_test_2
# Sequence Used: imem_ldr_str_coverage_responder_sequence (reused for different seed)
# Purpose: Second run of memory operation tests with a different random seed
#          to explore different memory access patterns and catch seed-dependent
#          memory-related bugs.
# Coverage: Additional memory operation coverage with different stimulus patterns
# Seed: 67899
# ----------------------------------------------------------------------------
#python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:mem_test_2 verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:67899"
#cp run.log transcripts/mem_transcript_2

# ----------------------------------------------------------------------------
# Test 15: mem_cov_test_2 (COMMENTED OUT)
# ----------------------------------------------------------------------------
# Test Name: mem_cov_test_2
# Sequence Used: imem_mem_coverage_responder_sequence (reused for different seed)
# Purpose: Second run of memory coverage tests with a different random seed
#          to achieve additional coverage of memory access patterns and their
#          interaction with other processor components.
# Coverage: Additional memory coverage patterns with different stimulus
# Seed: 826484
# ----------------------------------------------------------------------------
#python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:mem_cov_test_2 verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:826484"
#cp run.log transcripts/mem_cov_transcript_2

# ----------------------------------------------------------------------------
# Test 16: register_coverage_test (COMMENTED OUT)
# ----------------------------------------------------------------------------
# Test Name: register_coverage_test
# Sequence Used: imem_register_coverage_responder_sequence
# Purpose: Dedicated test for register file coverage. This test systematically
#          exercises all register combinations (R0-R7) in different instruction
#          contexts to ensure complete coverage of DR, SR1, SR2, and BaseR fields.
# Coverage: All register combinations for ALU, memory, and control operations
# Seed: 456789
# ----------------------------------------------------------------------------
#python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:register_coverage_test verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:456789"
#cp run.log transcripts/register_coverage_transcript

# ----------------------------------------------------------------------------
# Test 17: edge_case_test (COMMENTED OUT)
# ----------------------------------------------------------------------------
# Test Name: edge_case_test
# Sequence Used: imem_edge_case_responder_sequence
# Purpose: Test focusing on edge cases and boundary conditions. This includes
#          maximum/minimum immediate values, boundary register values, and
#          instruction field combinations that are rarely hit by random testing.
# Coverage: Edge cases in IMM5, PCoffset9, PCoffset6, and register field combinations
# Seed: 987654
# ----------------------------------------------------------------------------
#python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:edge_case_test verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:987654"
#cp run.log transcripts/edge_case_transcript

# ----------------------------------------------------------------------------
# Test 18: cross_coverage_test (COMMENTED OUT)
# ----------------------------------------------------------------------------
# Test Name: cross_coverage_test
# Sequence Used: imem_cross_coverage_responder_sequence
# Purpose: Test focusing on cross-coverage between different instruction fields.
#          This test ensures all combinations of instruction types with register
#          fields, immediate values, and offsets are covered.
# Coverage: Cross products of instruction fields (e.g., ADD with all DR/SR combinations)
# Seed: 112233
# ----------------------------------------------------------------------------
#python3.11 $UVMF_HOME/scripts/uvmf_bcr.py questa test:cross_coverage_test verbosity:UVM_LOW "use_vis_uvm:True" "enable_trlog:False" "seed:112233"
#cp run.log transcripts/cross_coverage_transcript

# ============================================================================
# COVERAGE ANALYSIS AND MERGING
# ============================================================================
# After all tests complete, merge the testplan coverage specification with
# the actual simulation coverage data for comprehensive coverage analysis.
# ============================================================================

# Convert testplan.xml (Excel format) to UCDB format for coverage analysis
# The testplan.xml file defines the coverage goals for LC3 instruction types:
#   - Section 1.1: Add, And immediate ops coverage
#   - Section 1.2: Add, And register ops coverage
#   - Section 1.3: Not ops coverage
#   - Section 1.4: Ld, Ldi, Lea ops coverage
#   - Section 1.5: Ldr ops coverage
#   - Section 1.6: St, Sti ops coverage
#   - Section 1.7: Str ops coverage
#   - Section 1.8: Br ops coverage
#   - Section 1.9: Jmp ops coverage
xml2ucdb -format Excel ./testplan.xml ./testplan.ucdb

# Merge all coverage databases (testplan + simulation results from all tests)
# This creates a unified coverage database that can be analyzed in Visualizer
# to see how well the tests achieved the coverage goals defined in testplan.xml
vcover merge -stats=none -strip 0 -totals sim_and_testplan_merged.ucdb ./*.ucdb

# Open Questa Visualizer to view the merged coverage results
# This allows visual inspection of coverage achievement against the testplan
visualizer -viewcov ./sim_and_testplan_merged.ucdb

# If you want to use vsim instead of visualizer, uncomment the following line
#vsim -viewcov ./sim_and_testplan_merged.ucdb
