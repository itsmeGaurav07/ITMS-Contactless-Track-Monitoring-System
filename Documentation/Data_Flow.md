# Data Flow and Interface Design

## 1. Functional data path

```mermaid
sequenceDiagram
    participant S as Sensor
    participant P as Interface PCB
    participant M as STM32
    participant F as PYNQ-Z2 FPGA
    participant R as Raspberry Pi 3
    S->>P: Physical measurement signal
    P->>M: Conditioned / interfaced signal
    M->>F: Acquired sample or packet
    F->>F: Validate and process
    F->>R: Result and status record
    R->>R: Store, visualize and export
```

The sequence is conceptual. The actual interface between PYNQ-Z2 and Raspberry Pi 3 may require a host-side bridge or a different connection topology.

## 2. Candidate physical interfaces

| Link | Candidate options | Decision status |
|---|---|---|
| Sensor to PCB | Analog, I2C, SPI, UART or other | To be selected |
| PCB to STM32 | MCU peripheral interface | To be finalized |
| STM32 to PYNQ-Z2 | UART, SPI, GPIO or other | To be finalized |
| PYNQ-Z2 to Raspberry Pi 3 | Ethernet, USB, UART or other | To be finalized |
| Raspberry Pi to user | Web dashboard / local interface | To be finalized |

## 3. Packet structure proposal

```text
+----------+---------+----------+-----------+---------+----------+
| Preamble | Version | Sequence | Timestamp | Payload | Checksum |
+----------+---------+----------+-----------+---------+----------+
```

Specify packet length, byte order, sequence rollover, timestamp units, CRC polynomial and parameters, timeout behavior and resynchronization strategy.

## 4. Fault handling

The system should detect and report sensor disconnect, out-of-range values, malformed frames, checksum failures, sequence discontinuities, communication timeouts, buffer overflow, controller reset and storage errors.

Missing or invalid measurements must not be silently replaced with plausible values.
