Write Verilog – Simulated Digital Controller

SWYNEX Technologies | VLSI Design Internship

1. Project Overview

This project implements a small synthesizable digital controller using Verilog HDL. The project is based on fictional practice data provided as part of the VLSI Design Internship assignment.

The main objective is to design a combinational logic module using four inputs: reset, enable, input_a and input_b, and generate the required output.

2. Project Objectives

- Understand the fundamentals of Verilog HDL.
- Design a synthesizable digital logic module.
- Implement Boolean logic using Verilog.
- Validate the design using different test cases.
- Compare expected and observed outputs.
- Document the design, assumptions and limitations.

3. Input and Output Description

Signal| Description
reset| Active-high reset input
enable| Enables the controller
input_a| First logic input
input_b| Second logic input
output_y| Generated output

4. Boolean Expression

The controller follows the Boolean expression:

Y = NOT reset AND enable AND input_a AND input_b

Mathematically:

Y = R' · E · A · B

The output becomes HIGH only when reset is LOW, enable is HIGH and both inputs are HIGH.

For all other input combinations, the output remains LOW.

5. Working Principle

1. When reset is HIGH, the output is LOW.
2. When enable is LOW, the output is LOW.
3. When input_a or input_b is LOW, the output is LOW.
4. When reset is LOW, enable is HIGH and both inputs are HIGH, the output becomes HIGH.

6. Repository Structure

write-verilog-digital-controller/
│
├── README.md
├── .gitignore
│
├── rtl/
│   └── digital_controller.v
│
├── testbench/
│   └── digital_controller_tb.v
│
├── data/
│   └── working_output.csv
│
└── docs/
    └── Write_Verilog_Complete_Submission.pdf

7. Implementation

The Verilog source code is available in:

"rtl/digital_controller.v"

The design uses:

- Combinational logic.
- An always block.
- A case statement.
- A default LOW output assignment.

The implementation is written using synthesizable Verilog-2001 constructs.

8. Validation and Testing

The design is checked using the following test cases:

Test Case| Condition| Expected Output
T08| Normal active condition| 1
T07| One input LOW| 0
T16| Reset asserted| 0
T17| Missing input (X)| 0
T18| Invalid input (Z)| 0

The testbench is available in:

"testbench/digital_controller_tb.v"

9. Simulation Instructions

The project can be simulated using Icarus Verilog.

Compile the Verilog files:

iverilog -g2012 -o controller_sim rtl/digital_controller.v testbench/digital_controller_tb.v

Run the simulation:

vvp controller_sim

The expected testbench summary is:

TOTAL=5 PASS=5 FAIL=0

Note: Run the simulation and attach the actual terminal output screenshot as validation evidence. The expected summary above is not a substitute for an actual simulator run.

10. Tools and Technologies

- Verilog HDL
- Icarus Verilog Simulator
- GitHub
- CSV dataset
- Digital Logic Design

11. Assumptions and Limitations

Assumptions:

- Reset is active-high.
- The design is combinational.
- Inputs are single-bit binary signals.
- The practice dataset contains fictional values.

Limitations:

- No clock or sequential logic is specified.
- No physical hardware implementation is performed.
- Timing constraints and hardware measurements are outside the project scope.
- X and Z values are used only for simulation validation.

12. Expected Outcome

The design produces the correct output according to the specified Boolean expression and the 16 supplied practice records.

Only one of the 16 binary combinations produces a HIGH output.

13. Conclusion

This project demonstrates the implementation and validation of a simple digital controller using Verilog HDL. It provides practical understanding of combinational logic, Boolean expressions, synthesizable coding, simulation and verification.

The project also demonstrates the importance of maintaining structured source files, test cases and technical documentation.

---

Project: Write Verilog – Digital Controller
Organization: SWYNEX Technologies
Domain: VLSI Design and Digital Electronics# SWANEX_-task_2_write_verilog