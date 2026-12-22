# Combinational Circuits

This folder contains Verilog implementations of various combinational logic circuits. Each circuit is organized into its own folder with Verilog source files and testbenches.

## Circuits Included

- **Logic Gates** – AND, OR, NOT, NAND, NOR, XOR and XNOR gates.
- **Multiplexers** – 2:1 and 4:1 multiplexers.
- **Demultiplexers** – 1:2 demultiplexer.
- **Encoders** – 4:2 encoder.
- **Decoders** – 2:4 decoder.
- **Adders** – 4-bit adder.
- **Multipliers** – 2-bit and 4-bit multiplier implementations.
- **Priority Encoders** – 4:2 priority encoder.

## Tools Used

- **Icarus Verilog** – For compiling and simulating Verilog code.
- **GTKWave** – For viewing simulation waveforms.

## Simulation

The testbenches are used to verify the functionality of the designs. `$dumpfile` and `$dumpvars` are used to generate VCD waveform files, which can be viewed using GTKWave.

Generated `.vcd` files and compiled simulation files are not included in this repository.
