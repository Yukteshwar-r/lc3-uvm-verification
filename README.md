# LC-3 MICROPROCESSOR UVM VERIFICATION FRAMEWORK

This repository contains a comprehensive **UVM (Universal Verification Methodology)** environment designed to verify the **LC-3 (Little Computer 3)** microprocessor architecture. The framework provides a modular, class-based infrastructure to ensure functional correctness across the entire LC-3 Instruction Set Architecture (ISA).

## 🛠 Project Evolution
The verification suite was developed in three progressive stages, transitioning from module-level verification to a full-system, automated UVM environment.

* **Project 1: Decode Stage UVM Agents**
    * Focused on the specialized **Decode stage** of the LC-3 processor.
    * Developed UVM Agents for the input and output boundaries of the Decode block.
    * Implemented monitors to capture transaction-level data for both the decode-in and decode-out stages.
* **Project 2: Decode Environment & Scoreboarding**
    * Expanded the verification architecture into a complete **UVM Environment** for the decode stage.
    * Integrated a **Self-Checking Scoreboard** to verify instruction transformation logic against expected results.
    * Established transaction-level modeling (TLM) to facilitate communication between monitors and the scoreboard.
* **Project 3: Complete LC-3 Pipeline Verification (Group Project)**
    * Scaled the architecture to the full LC-3 processor using the **UVM Framework (UVMF)**.
    * **Modular Sub-Environments**: Created dedicated sub-environments for every pipeline stage (Fetch, Decode, Execute, Memory, Writeback), each featuring isolated input and output agents.
    * **Full-System Connectivity**: Implemented top-level agents for the **Instruction Memory** and **Data Memory** interfaces to manage overall processor bus traffic.
    * **Coverage-Driven Verification**: Executed a rigorous test plan to ensure functional coverage across all computational, data movement, and control instructions.



## 🚀 Execution Instructions

To run the final verification suite and generate merged coverage results, follow these steps in your simulation environment:

### 1. Run Automated Regression
The primary execution method for the final project is the `regress.sh` script, which automates test execution and UCDB merging.

```
cd source/project_benches/lc3/sim
source regress.sh
```

### 2. Manual Simulation & Reporting
If manual intervention or specific reporting is required:
* **Run a Single Simulation**: Use the `simulate` target within the Makefile to generate a `.ucdb` for a single run.
* **Merge Coverage**: Combine individual simulation results and the verification plan using `vcover merge`.
* **Generate HTML Report**: Produce a detailed HTML breakdown to visualize coverage closure.

## 📂 Repository Structure
* **UVMF_2023.4_2/**: This directory contains the **UVMF Base Class Library**. It includes the standard code used to automate the creation of UVM components, ensuring that agents, environments, and tests follow a consistent, industry-standard structure.
* **project_blocks_yaml/**: Contains the **YAML configuration files** used by the UVMF generator. These files act as the "blueprints" for the project, defining the interfaces, sub-environments for each pipeline stage, and the top-level LC-3 environment.
* **source/verification_ip/**: Contains modular UVM components including UVMF-generated Agents, Environments, and Scoreboards.
* **source/project_benches/**: Sequential directories documenting the evolution from the initial Decode stage to the full LC-3 processor.
* **source/project_benches/lc3/sim/**: Compilation Makefiles, regression scripts (`regress.sh`), and the regression `testlist`.
