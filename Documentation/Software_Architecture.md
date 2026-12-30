# Software and Firmware Architecture

## 1. STM32 firmware

Proposed layers:
- Application state machine.
- Acquisition scheduler.
- Sensor drivers.
- Data validation and packaging.
- Communication manager.
- Diagnostics and fault manager.
- Hardware abstraction or low-level peripheral drivers.

Suggested states are BOOT, SELF_TEST, IDLE, ACQUIRE, VALIDATE, TRANSMIT, FAULT and RECOVERY. Exact transitions and safe behavior must be implemented and tested.

## 2. FPGA RTL

The proposed RTL pipeline may include:
- Input capture.
- Packet or sample parser.
- Framing and integrity validation.
- Sequence checking.
- Data conditioning.
- Measurement computation.
- Event evaluation.
- FIFO or buffering.
- Host interface and status reporting.

These are functional blocks, not confirmation that source modules already exist. Each block requires an interface definition, simulation testbench and implementation evidence.

## 3. Raspberry Pi software

Proposed software services:
- Device communication service.
- Packet decoder and validator.
- Application/session manager.
- Database or file-storage layer.
- Event and alert manager.
- Dashboard API and user interface.
- Data export and report generator.

The software stack and database are open decisions. Preserve raw and processed measurements separately where practical.

## 4. Data record

A proposed record should include:
- Sequence identifier.
- Timestamp and timebase.
- Distance or position, if available.
- Channel identifier.
- Raw measurement.
- Processed measurement.
- Status flags.
- Calibration/configuration identifier.
- Integrity field, if used.

The final packet schema must define field widths, units, byte order, framing, CRC parameters and versioning.

## 5. Software quality

Use version control, reproducible builds, explicit configuration, error handling, structured logs and test automation. Do not store credentials in the repository.
