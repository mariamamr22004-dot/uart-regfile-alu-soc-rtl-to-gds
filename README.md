# UART-controlled system with register file and ALU

This is my project from the Digital IC Design Diploma. It is a small system that you control over UART. You send commands to it, and it can write and read a register file or run operations on an ALU. I took it from RTL all the way to layout.

## What the system does

- The UART RX gets a command frame from outside.
- The system controller decodes the command and decides what to do: write a register, read a register, or run an ALU operation.
- Results go back out through the UART TX.
- Two clock domains are used, so data crosses between them using synchronizers and an asynchronous FIFO. There is also a clock divider, clock gating and reset synchronizers.

## Folders

- `rtl/` Verilog source and testbenches for each block: ALU, ASYNC_FIFO, Clock_Divider, Clock_Gating, DATA_SYNC, PULSE_GEN, RST_SYNC, RegFile, SYS_CTRL and SYS_TOP.
- `lint/` lint and CDC check reports, with the constraint files used.
- `pnr/` place and route export: scripts, reports (clock, timing, antenna, geometry) and the final design.
- `docs/` the final system report (PDF).

## Flow

RTL design, simulation, lint and CDC checks, synthesis, DFT (scan insertion), formal equivalence checking, gate-level simulation, then place and route.

The backend files (synthesis, DFT, Formality, gate-level simulation) are in `backend/` as zip files. The large waveform files are left out.

Mariam Amr
