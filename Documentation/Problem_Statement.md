# Problem Statement

## Background

Railway track condition monitoring requires repeatable acquisition of physical measurements and reliable interpretation of those measurements over an inspection route. A monitoring platform must coordinate sensors, acquisition electronics, processing hardware and a supervisory application while preserving the association between measurements and inspection time or position.

## Problem

A modular prototype is required to investigate how contactless sensing, embedded acquisition and FPGA-based processing can be integrated into a practical railway track monitoring architecture. The design must address sensor interfacing, data synchronization, deterministic processing, communication integrity, logging, visualization and testability.

## Engineering challenges

1. Selecting contactless sensor technologies suitable for the intended track parameters.
2. Establishing sensor mounting geometry and a repeatable measurement reference.
3. Acquiring and transporting sensor data without unreported loss.
4. Partitioning tasks between STM32 firmware, FPGA programmable logic and Raspberry Pi supervisory software.
5. Defining packet formats, timing behavior, error detection and fault handling.
6. Designing a PCB that safely interfaces the selected electrical domains.
7. Establishing calibration and validation procedures against a suitable reference.

## Problem definition

The project aims to design a modular contactless track-monitoring prototype that can acquire selected track-related measurements, process defined data paths using embedded and FPGA resources, and preserve measurement records for visualization and subsequent engineering analysis.

The exact measured parameters, sensor models, operating range and acceptance criteria remain to be finalized. No claim of defect-detection capability or measurement accuracy should be made until supported by a validated measurement method and experimental evidence.
