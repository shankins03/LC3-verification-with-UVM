# LC3 Processor Verification with UVM

A comprehensive UVM (Universal Verification Methodology) testbench for verifying the decode stage of an LC3 processor pipeline. This project demonstrates advanced SystemVerilog verification techniques using industry-standard UVM practices.

## Overview

This project implements a complete UVM verification environment for the LC3 processor's decode stage, including:
- **UVM Testbench Architecture**: Agents, monitors, drivers, sequencers, and scoreboards
- **Predictor-Based Verification**: Reference model for expected behavior
- **Transaction-Level Modeling**: Structured test stimulus generation
- **Coverage-Driven Verification**: Comprehensive test scenarios

## Project Structure

```
├── project_benches/
│   └── decode/
│       ├── rtl/              # RTL design files (Verilog)
│       ├── tb/               # Testbench files
│       └── sim/              # Simulation Makefile
├── verification_ip/
│   ├── src/                  # UVM components (agents, monitors, drivers, etc.)
│   ├── environment_package/  # UVM environment package
│   └── interface_packages/   # Interface and prediction packages
└── README.md
```

## Key Features

### UVM Components
- **Input Agent**: Drives stimulus to the decode stage
- **Output Agent**: Monitors decode stage outputs
- **Scoreboard**: Compares expected vs. actual results
- **Predictor**: Reference model for generating expected outputs
- **Environment**: Top-level UVM environment connecting all components
- **Test Sequences**: Random and directed test sequences

### Verification Methodology
- Transaction-level verification with UVM sequences
- Analysis ports for TLM communication
- Configuration objects for flexible test setup
- Factory pattern for component creation

## Prerequisites

- **Questa Simulator** (or ModelSim with UVM support)
- **UVM Library** (typically included with Questa/ModelSim)
- **Make** utility

## Setup and Usage

### 1. Initialize Questa Simulator
```bash
ml questa
```

### 2. Run Simulation
```bash
cd project_benches/decode/sim
make p2_debug
```

### 3. Run with GUI (for waveform viewing)
```bash
make run
```

### Configuration Options

The Makefile supports several environment variables:
- `NUM_TXNS`: Number of transactions to run (default: 50)
- `UVM_VERBOSITY`: UVM verbosity level (default: UVM_MEDIUM)

Example:
```bash
NUM_TXNS=100 UVM_VERBOSITY=UVM_HIGH make p2_debug
```

## Technical Highlights

- **UVM Phases**: Proper implementation of build, connect, and run phases
- **TLM Communication**: Analysis ports and exports for component communication
- **Factory Registration**: UVM factory pattern for component creation
- **Configuration Database**: UVM config_db for passing configuration objects
- **Interface-Based Design**: SystemVerilog interfaces for DUT connection

## Skills Demonstrated

- SystemVerilog programming
- UVM verification methodology
- Testbench architecture and design
- Verification planning and implementation
- RTL verification for pipelined processors
- Questa/ModelSim simulation tools

