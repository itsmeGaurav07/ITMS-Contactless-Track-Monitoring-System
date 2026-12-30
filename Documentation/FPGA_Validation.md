# FPGA Hardware Validation

## Status

This document defines the hardware validation procedure. It does not claim that the complete FPGA pipeline has been tested on PYNQ-Z2.

## Pre-test checks

1. Confirm the target board and device.
2. Confirm Vivado project revision and tool version.
3. Review clock constraints and pin assignments.
4. Run synthesis and implementation.
5. Review timing, utilization and critical warnings.
6. Confirm reset, clock and interface connectivity.
7. Save bitstream and hardware handoff artefacts where appropriate.

## Board-level tests

| Test ID | Test | Evidence |
|---|---|---|
| FPGA-01 | Board power and configuration | Board log / photo |
| FPGA-02 | Clock and reset behavior | Scope or logic capture |
| FPGA-03 | Host register access, if implemented | Read/write log |
| FPGA-04 | Valid sample input | Captured output |
| FPGA-05 | Invalid data handling | Error/status capture |
| FPGA-06 | Sustained data transfer | Throughput and loss log |
| FPGA-07 | FIFO/backpressure behavior | Status and test log |
| FPGA-08 | End-to-end processing | Input/output correlation |

## Implementation metrics

| Metric | Result | Report path |
|---|---|---|
| LUT utilization | TBD | TBD |
| Flip-flop utilization | TBD | TBD |
| BRAM utilization | TBD | TBD |
| DSP utilization | TBD | TBD |
| Timing slack | TBD | TBD |
| Achieved clock | TBD | TBD |
| Pipeline latency | TBD | TBD |
| Throughput | TBD | TBD |

## Acceptance

A test is passed only when the expected behavior is defined before execution and the result is supported by saved evidence. Synthesis success alone does not prove correct board-level operation.
