# Simulation Results and Test Plan

## Status

This file is a test-record template. No simulation results are claimed until actual simulator outputs, waveforms and test logs are added.

## RTL simulation plan

| Test ID | Test | Expected result | Evidence to attach |
|---|---|---|---|
| SIM-01 | Reset and initialization | Defined reset state | Waveform |
| SIM-02 | Valid input record | Correct parsed output | Waveform/log |
| SIM-03 | Invalid framing | Error or rejection flag | Waveform/log |
| SIM-04 | Integrity error | Corrupted record rejected or flagged | Test vector/log |
| SIM-05 | Sequence discontinuity | Missing/repeated sequence detected if implemented | Waveform/log |
| SIM-06 | Arithmetic boundary | Defined overflow/saturation behavior | Waveform |
| SIM-07 | FIFO full/empty | No silent overwrite or invalid read | Waveform |
| SIM-08 | Sustained traffic | Expected throughput and loss behavior | Simulation log |

## Required evidence

For each test, preserve:
- Simulator and version.
- RTL revision.
- Testbench revision.
- Input vectors.
- Expected output.
- Actual output.
- Pass/fail status.
- Waveform or log file.
- Known deviations.

## Results table

| Test ID | Result | Evidence path | Notes |
|---|---|---|---|
| SIM-01 | Not yet recorded | TBD | Add after execution |
| SIM-02 | Not yet recorded | TBD | Add after execution |
| SIM-03 | Not yet recorded | TBD | Add after execution |
