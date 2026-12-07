# 8-bit ALU & Traffic Light Controller FSM (Cyclone IV E)

Two digital designs written in Verilog HDL, simulated in ModelSim and synthesised in Quartus Prime Lite for the Cyclone IV E FPGA.

## 8-bit ALU (alu/)
- Operations: ADD, SUB, AND, OR, XOR, shift left, shift right (3-bit opcode)
- Flags: zero, carry-out, overflow
- Testbench: alu_tb.v covers all opcodes and edge cases
- ModelSim waveform setup: wavealu.do

## Traffic Light Controller FSM (fsm/)
- Four states: RED, RED+YELLOW, GREEN, YELLOW
- Configurable timing per state (set by parameters)
- Testbench: traffic_tb.v
- ModelSim waveform setup: wavefsm.do

## Documentation (docs/)
- alu_rtl.pdf: RTL diagram of the ALU
- fsm.pdf: state diagram of the FSM
- timing_alu.pdf and timing_fsm.pdf: post-synthesis timing reports

## Tools
Verilog HDL, ModelSim, Quartus Prime Lite, Cyclone IV E FPGA

## How to simulate
1. Open ModelSim and compile the design file and its testbench (for example alu.v and alu_tb.v).
2. Run the testbench with vsim, then load the waveform setup with do wavealu.do (or do wavefsm.do).
