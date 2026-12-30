# Hardware Architecture

## 1. Hardware composition

The proposed hardware platform comprises a contactless sensor assembly, a custom interface PCB, an STM32 controller, a PYNQ-Z2 FPGA development board and a Raspberry Pi 3 supervisory computer.

## 2. Sensor subsystem

The sensor subsystem must be selected based on the physical parameter to be measured. For each channel, document the measurement principle, range, resolution, accuracy, bandwidth, output type, supply requirements, environmental rating, mounting geometry and calibration method.

No specific sensor model is fixed in this design baseline.

## 3. Interface PCB

The PCB is intended to provide:
- Sensor and board connectors.
- Voltage-domain compatibility and level translation where required.
- Signal conditioning appropriate to the selected sensor output.
- Power distribution and decoupling.
- Protection against electrical faults and transients where appropriate.
- Test points and clear connector labels.

The schematic and layout must be checked using KiCad ERC and DRC. The power budget, grounding strategy, connector pinout and electrical protection must be reviewed before fabrication.

## 4. STM32

The STM32 is assigned sensor-side acquisition and control responsibilities. The exact part number, clock tree, peripheral allocation, firmware framework and communication interface remain to be selected.

## 5. PYNQ-Z2

The PYNQ-Z2 provides a Zynq-7000 processing system and programmable logic. The proposed design uses programmable logic for selected deterministic processing functions. Clock frequency, pin assignments, AXI topology, constraints and reset strategy must be taken from the final Vivado design rather than assumed.

## 6. Raspberry Pi 3

The Raspberry Pi 3 is intended for supervisory application tasks including data reception, logging, visualization and report generation. Hard real-time functions should not be assigned to it unless their timing behavior is measured and shown to be suitable.

## 7. Electrical integration checklist

- Confirm every signal voltage and direction.
- Verify GPIO tolerance and level-shifting needs.
- Define common ground or isolation strategy.
- Calculate power and current budgets.
- Check connector pinouts and polarity.
- Include ESD and transient protection as required.
- Verify startup and reset sequencing.
- Test each board independently before interconnection.
