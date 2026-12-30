# Overall System Architecture

## 1. Architecture summary

ITMS is organized into five functional layers:

1. Contactless sensing and measurement.
2. Electrical interfacing and signal conditioning.
3. Embedded acquisition and local control.
4. FPGA-based deterministic data processing.
5. Supervisory computing, storage and visualization.

## 2. High-level block diagram

```mermaid
flowchart LR
    A[Track / inspection target] --> B[Contactless sensors]
    B --> C[Custom KiCad interface PCB]
    C --> D[STM32 acquisition and control]
    D <--> E[PYNQ-Z2]
    E --> F[Zynq-7020 programmable logic]
    E <--> G[Raspberry Pi 3]
    G --> H[Data logging / database]
    G --> I[Monitoring dashboard]
    G --> J[Inspection reports]
```

This is a functional design view. The final physical connections must be selected after sensor and interface specifications are frozen.

## 3. Component roles

| Component | Intended responsibility |
|---|---|
| Contactless sensors | Acquire selected physical measurements |
| Custom PCB | Connectors, protection, signal conditioning and power distribution |
| STM32 | Sensor-side acquisition, control, timing support and communication |
| PYNQ-Z2 | FPGA-accelerated processing and hardware/software interface |
| Raspberry Pi 3 | Supervisory control, storage, dashboard and reporting |

## 4. Data flow

1. Sensor observes the selected physical feature.
2. PCB routes and conditions the signal where required.
3. STM32 acquires or packages sensor data.
4. Selected data is transferred to PYNQ-Z2.
5. FPGA logic validates and processes the data according to the implemented algorithm.
6. Processed values and status are passed to the supervisory layer.
7. Raspberry Pi 3 stores records with time, sequence and configuration metadata.
8. Dashboard displays measurement trends and system status.
9. Records can be exported for engineering analysis.

## 5. Design decisions to freeze

- Measurands and sensor technologies.
- Sensor mounting geometry and calibration reference.
- MCU model and peripheral assignments.
- STM32-to-PYNQ physical interface.
- PYNQ-to-Raspberry Pi communication topology.
- Clocking and timestamp source.
- Packet format, error detection and recovery behavior.
- FPGA algorithm and numeric representation.
- PCB power domains and protection.
