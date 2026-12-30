# Indigenous Contactless Integrated Track Monitoring System (ITMS)

### FPGA-Accelerated Contactless Railway Track Monitoring Platform

**An integrated embedded and FPGA-based engineering platform designed for contactless railway track monitoring, intelligent measurement processing and inspection-data analysis.**

---

## Overview

The **Indigenous Contactless Integrated Track Monitoring System (ITMS)** is a proposed modular railway monitoring platform integrating contactless sensing, embedded systems, FPGA-based hardware acceleration and supervisory computing.

The architecture combines a **PYNQ-Z2 FPGA development platform, STM32 microcontroller, Raspberry Pi 3 and a custom-designed KiCad PCB** to develop a distributed measurement and processing system.

The project focuses on developing a hardware-software co-designed architecture capable of acquiring selected track-related measurements, processing time-sensitive data through programmable logic, maintaining measurement records and presenting inspection information through a supervisory interface.

The system is being designed with an emphasis on modularity, deterministic processing, measurement traceability, hardware integration and research-oriented validation.

## Project Objectives

- Develop a contactless measurement architecture for selected railway track parameters.
- Integrate sensor acquisition and embedded control using STM32.
- Implement selected deterministic data-processing functions using Verilog RTL on PYNQ-Z2.
- Develop a custom sensor-interface PCB using KiCad.
- Integrate FPGA processing with Raspberry Pi 3 supervisory computing.
- Establish reliable communication and measurement-data handling.
- Develop a monitoring interface for inspection-data visualization and logging.
- Evaluate measurement performance, processing latency, hardware utilization and system reliability.
- Establish an extensible architecture suitable for further research and experimental validation.

## System Architecture

The proposed architecture consists of five major subsystems:

| Subsystem | Platform | Primary Responsibility |
|---|---|---|
| Sensor Interface | Contactless sensors | Acquisition of selected track measurements |
| Embedded Controller | STM32 | Sensor acquisition, local control and communication |
| FPGA Processing | PYNQ-Z2 / Zynq-7020 | Hardware-accelerated measurement processing |
| Supervisory Computing | Raspberry Pi 3 | Data management, logging and visualization |
| Interface Hardware | Custom KiCad PCB | Sensor interfacing, signal conditioning and power distribution |

### High-Level Architecture

```mermaid
flowchart TD
    A[Railway Track / Inspection Target]
    B[Contactless Sensor Subsystem]
    C[Custom Interface PCB]
    D[STM32 Microcontroller]
    E[PYNQ-Z2 FPGA Platform]
    F[Zynq-7020 Programmable Logic]
    G[Raspberry Pi 3]
    H[Data Logging and Database]
    I[Monitoring Dashboard]
    J[Inspection Reports]

    A --> B
    B --> C
    C --> D
    D <--> E
    E --> F
    E <--> G
    G --> H
    G --> I
    G --> J
```

*Note: This represents the proposed functional architecture. Final electrical connections and interfaces will be documented after subsystem design is frozen.*

## Technology Stack

### FPGA and Digital Design
- Verilog HDL
- Xilinx Vivado 2022.2
- PYNQ-Z2
- Xilinx Zynq-7000 SoC
- RTL design and simulation
- Hardware-software integration

### Embedded Systems
- STM32 microcontroller platform
- Embedded C
- Sensor interfacing
- Peripheral communication
- Data acquisition and control

### Supervisory Computing
- Raspberry Pi 3
- Python
- Data acquisition and processing
- Database integration
- Monitoring dashboard

### PCB Design
- KiCad
- Schematic capture
- PCB layout
- Component selection
- Electrical interfacing
- Design-rule verification

## Repository Structure

```text
ITMS-Contactless-Track-Monitoring-System/
│
├── FPGA/
│   ├── RTL/
│   ├── Simulation/
│   ├── Constraints/
│   ├── Vivado_Project/
│   └── Reports/
│
├── PCB/
│   ├── KiCad_Project/
│   ├── Schematics/
│   ├── PCB_Layout/
│   ├── Libraries/
│   ├── Manufacturing/
│   └── Documentation/
│
├── Hardware/
│   ├── Architecture/
│   ├── Block_Diagrams/
│   ├── Circuit_Diagrams/
│   └── Prototype_Images/
│
├── STM32/
│   ├── Firmware/
│   └── Documentation/
│
├── Raspberry_Pi/
│   ├── Software/
│   ├── Camera/
│   ├── Dashboard/
│   └── Documentation/
│
├── Documentation/
│   ├── Project_Overview/
│   ├── System_Architecture/
│   ├── Testing_Results/
│   └── Project_Report/
│
└── Images/
    ├── FPGA/
    ├── PCB/
    └── Prototype/
```

## Engineering Approach

### 1. Contactless Measurement

The sensor subsystem is intended to acquire selected track-related physical measurements without direct mechanical contact with the measured feature.

Sensor technologies, measurement ranges, mounting geometry and calibration procedures will be finalized through a documented feasibility study.

### 2. Embedded Acquisition – STM32

The STM32 subsystem is intended to manage sensor-side acquisition, peripheral communication, local control and measurement-data packaging.

### 3. FPGA Hardware Acceleration – PYNQ-Z2

The FPGA subsystem is intended to implement selected processing operations in programmable logic.

The proposed RTL development may include:
- Input data capture
- Packet parsing and validation
- Measurement-data conditioning
- Sequence and integrity checking
- Measurement computation
- Event evaluation
- FIFO-based buffering
- Host communication interfaces

Final RTL modules and processing algorithms will be documented alongside their actual source code and simulation evidence.

### 4. Supervisory Computing – Raspberry Pi 3

The Raspberry Pi 3 is intended to coordinate the supervisory application, receive processed measurement records, maintain inspection logs and provide visualization.

### 5. Custom PCB Development

A dedicated interface PCB is being developed using KiCad to organize the electrical connections between the selected sensors and processing hardware.

The PCB design will include appropriate interfacing, power distribution, protection and test provisions based on finalized electrical requirements.

## Documentation

The `Documentation/` directory contains the project's technical design documentation, including:

- Project abstract and problem statement
- Objectives and project scope
- Overall system architecture
- Hardware architecture
- Software architecture
- Data-flow design
- Simulation and FPGA validation methodology
- Performance-analysis methodology
- Future improvements and research references

## Verification and Performance Evaluation

The system will be evaluated through a structured verification and validation process.

| Evaluation Area | Planned Method |
|---|---|
| RTL functionality | Simulation and reference test vectors |
| FPGA implementation | Synthesis and implementation reports |
| Embedded acquisition | Sensor and firmware bench testing |
| Communication | Interface and data-integrity testing |
| Measurement accuracy | Calibration against a suitable reference |
| Processing performance | Latency and throughput measurement |
| Hardware utilization | FPGA resource analysis |
| System integration | End-to-end prototype testing |
| Reliability | Sustained operation and fault-recovery testing |

Quantitative results will be added only after actual experiments have been conducted and documented.

## Research and Development Direction

ITMS is being developed with potential research applications in:

- FPGA-accelerated measurement processing.
- Hardware-software co-design for railway monitoring.
- Contactless sensing and embedded instrumentation.
- Deterministic data acquisition and processing.
- Measurement-data integrity and traceability.
- Performance comparison between software and FPGA implementations.

The research contribution and novelty will be established through related-work analysis, implementation and reproducible experimental results.

## Development Status

**Current project stage: System design and engineering development.**

The repository structure and initial technical documentation have been established. The system architecture identifies PYNQ-Z2, STM32, Raspberry Pi 3 and custom KiCad PCB as the intended platforms.

Detailed implementation, integration and experimental validation will be tracked independently for each subsystem.

## Future Development

- Finalize contactless sensor selection and measurement specifications.
- Freeze hardware interfaces and system communication protocols.
- Complete the custom interface PCB.
- Develop and verify STM32 firmware.
- Implement and simulate the FPGA RTL processing pipeline.
- Develop Raspberry Pi supervisory software and dashboard.
- Integrate and test the complete prototype.
- Perform calibration and controlled experimental validation.
- Evaluate research performance and prepare technical publications.

## Safety and Intended Use

ITMS is a student/research prototype under development. It is not a certified railway inspection instrument and is not intended to replace approved railway inspection procedures or support operational railway safety decisions.

Testing involving railway infrastructure must be conducted only with appropriate authorization and safety arrangements.

## Repository

**GitHub:** [ITMS – Indigenous Contactless Integrated Track Monitoring System](https://github.com/itsmeGaurav07/ITMS-Contactless-Track-Monitoring-System)

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

---

**ITMS – Integrating Contactless Sensing, Embedded Intelligence and FPGA-Based Processing for Railway Monitoring.**
