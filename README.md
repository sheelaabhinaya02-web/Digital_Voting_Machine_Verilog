# Digital_Voting_Machine_Verilog
Digital Voting Machine using Verilog HDL and GTKWave
Digital Voting Machine Using Verilog HDL

1. Project Overview

The Digital Voting Machine is a digital logic design project developed using Verilog Hardware Description Language (HDL).

The project implements an electronic voting system that allows votes to be registered for four different candidates. It counts votes, identifies the winning candidate, detects ties, and generates seven-segment display outputs.

The design is simulated and verified using Icarus Verilog and GTKWave.

2. Objectives

- Design a digital voting machine using Verilog HDL.
- Implement vote counting for four candidates.
- Develop winner detection logic.
- Implement tie detection.
- Design seven-segment display decoding.
- Verify the design using simulation and testbenches.
- Analyze digital waveforms using GTKWave.

3. Features

- Four candidate voting system (A, B, C and D).
- Automatic vote counting.
- Clock-based voting logic.
- Reset functionality.
- Winner detection.
- Tie detection.
- Seven-segment display decoder.
- Testbench-based verification.
- GTKWave waveform analysis.

4. Software Requirements

Software| Purpose
Visual Studio Code| Verilog code development
Icarus Verilog| Compilation and simulation
GTKWave| Waveform visualization
Windows 11| Development environment

5. Project Architecture

The system consists of the following modules:

1. Voting Machine: Registers and counts votes for four candidates.
2. Winner Detector: Identifies the candidate with the highest vote count and detects ties.
3. Top-Level Module: Connects the voting machine and winner detector.
4. Seven-Segment Decoder: Converts winner information into display segment patterns.
5. Testbenches: Verify the functionality of the individual modules and integrated design.

6. Project File Structure

Digital-Voting-Machine-Verilog/
│
├── voting_machine.v
├── voting_machine_tb.v
├── winner_detector.v
├── voting_system_top.v
├── voting_system_top_tb.v
├── seven_segment.v
├── seven_segment_tb.v
├── voting.vcd
├── seven_segment.vcd
└── README.md

7. Simulation Results

The voting machine was tested with the following sample votes:

Candidate| Votes
Candidate A| 2
Candidate B| 1
Candidate C| 1
Candidate D| 1

Total Votes: 5

Winning Candidate: Candidate A

The simulation also verifies the winner detection output and tie status for the tested voting scenario.

8. How to Run the Project

Step 1: Compile the voting machine

iverilog -o voting_test voting_machine.v voting_machine_tb.v

Step 2: Run the simulation

vvp voting_test

Step 3: Compile the integrated design

iverilog -g2012 -s voting_system_top_tb -o integration_test voting_machine.v winner_detector.v voting_system_top.v voting_system_top_tb.v

Step 4: Run integration simulation

vvp integration_test

Step 5: Simulate the seven-segment decoder

iverilog -o seven_segment_test seven_segment.v seven_segment_tb.v
vvp seven_segment_test

Step 6: Open waveforms

gtkwave voting.vcd

gtkwave seven_segment.vcd

9. Learning Outcomes

Through this project, I gained practical knowledge of:

- Verilog HDL programming.
- Digital logic design.
- RTL design concepts.
- Sequential and combinational circuits.
- Testbench development.
- Simulation and debugging.
- Waveform analysis.
- Hardware description and verification.

10. Future Enhancements

- Administrator authentication.
- Improved reset protection.
- Button debouncing.
- Additional candidate support.
- Enhanced tie-handling logic.
- Physical FPGA implementation.
- Improved voting security and validation.

11. Limitations

This project is an educational digital design prototype. It has been simulated using Icarus Verilog and GTKWave. It has not been deployed or tested on a physical FPGA board.

12. Conclusion

The Digital Voting Machine demonstrates the implementation of a basic electronic voting system using Verilog HDL. The design includes vote counting, winner detection, tie detection and seven-segment display decoding.

The project provided practical experience in digital system design, Verilog coding, simulation and verification.

---

Project Title: Digital Voting Machine Using Verilog HDL

Development Tools: VS Code, Icarus Verilog and GTKWave

Platform: Windows 11

Project Type: Digital Electronics / RTL Design / Verilog HDL