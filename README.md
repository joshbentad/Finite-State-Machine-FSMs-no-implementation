# Lab 7 – Finite State Machines (FSMs)

## Introduction

The purpose of this lab is to understand the design and implementation of finite state machines (FSMs) using Verilog. Finite state machines are commonly used in digital systems to control operations based on current inputs and previously stored states.

This lab consists of two parts. The first part focuses on implementing two provided finite state machine designs, while the second part involves designing a custom sequence detector that detects three consecutive zeros or ones.

Both parts are verified through Verilog testbenches and simulation without FPGA implementation.

## Objectives

- Understand the functionality of finite state machines.
- Implement state transitions using Verilog.
- Understand the relationship between present states, next states, inputs, and outputs.
- Design sequence detectors using finite state machines.
- Understand overlapping sequence detection.
- Verify FSM functionality through testbench simulations.

---

## Part 1 – Finite State Machine Implementation

### Dual Sequence Detector

The first finite state machine is implemented in the `dual_sequence_detector.v` module.

The purpose of a dual sequence detector is to monitor a serial binary input and detect two predefined sequences. The FSM transitions between different states depending on the current state and incoming input.

When one of the specified sequences is detected, the corresponding output is asserted.

The design consists of three main components:

- State register that stores the current state.
- Next-state logic that determines the next state based on the current state and input.
- Output logic that determines the output of the FSM.

### Testbench and Simulation

The testbench is used to verify that the dual sequence detector correctly transitions between states and detects the specified sequences.

The expected functionality includes:

- Correct initialization of the FSM.
- Correct state transitions based on the input.
- Correct detection of the specified sequences.
- Correct output assertion when a sequence is detected.
- Correct reset functionality.

<img width="314" height="149" alt="image" src="https://github.com/user-attachments/assets/3fc92e3d-cc5b-4ca2-a0e8-1a555c7ee763" />


### Even/Odd Consecutive Zero Detector

The second finite state machine is implemented in the `even_odd_conseq00.v` module.

The purpose of this FSM is to distinguish between even and odd numbers of consecutive zeros in a binary input sequence.

The FSM uses different states to keep track of the received inputs. Depending on the current state and incoming bit, the machine transitions to another state and generates the appropriate output.

This design demonstrates how finite state machines can store information about previous inputs without storing the entire input sequence.

### Testbench and Simulation

The expected functionality includes:

- Correct detection of consecutive zeros.
- Correct distinction between even and odd numbers of consecutive zeros.
- Correct state transitions when the input changes.
- Correct output generation.
- Correct reset functionality.

<img width="316" height="172" alt="image" src="https://github.com/user-attachments/assets/80698956-0d2e-46ea-8502-b7857ab32cd7" />


---

## Part 2 – Consecutive Sequence Detector

### Objective

The objective of this part is to design a finite state machine that detects three consecutive identical binary inputs. The FSM should detect both the `000` and `111` sequences while allowing overlapping sequences.

The design is implemented in the `conseq_sequence.v` module.

### Design Specifications

| Signal | Description |
|---|---|
| `clk` | System clock |
| `reset_n` | Active-low reset |
| `x` | Serial binary input |
| `y` | Sequence detection output |

The output `y` is asserted whenever the input contains at least three consecutive zeros or three consecutive ones.

If additional identical bits are received, the output remains asserted. When the input changes, the FSM begins tracking the new sequence.

### State Machine Implementation

One possible implementation uses seven states to track the number of consecutive zeros or ones received.

| State | Description | Output |
|---|---|---:|
| S0 | Initial state | 0 |
| S1 | One consecutive zero received | 0 |
| S2 | Two consecutive zeros received | 0 |
| S3 | Three or more consecutive zeros received | 1 |
| S4 | One consecutive one received | 0 |
| S5 | Two consecutive ones received | 0 |
| S6 | Three or more consecutive ones received | 1 |

The FSM transitions between states based on the input received during each clock cycle.

When three consecutive zeros or ones are detected, the FSM enters a detection state and asserts the output. If the same input continues to be received, the FSM remains in the detection state.

When the input changes, the FSM transitions to the state representing the first occurrence of the opposite input.

### Overlapping Sequence Detection

Overlapping sequence detection allows the FSM to detect multiple occurrences of a sequence without requiring the machine to return to its initial state after every detection.

For example, the input sequence `11111` contains three overlapping occurrences of `111`. Therefore, the output remains asserted after the third consecutive one is received.

The same behavior applies to consecutive zeros.

### Example Input and Output Sequences

| Input Sequence | Expected Output Sequence |
|---|---|
| 000 | 001 |
| 111 | 001 |
| 00000 | 00111 |
| 11111 | 00111 |
| 010101 | 000000 |
| 000111 | 001001 |
| 111000 | 001001 |
| 11000111 | 00001001 |

The output sequences represent the expected output after each corresponding input bit is sampled, starting from the initial state.

### Testbench and Simulation

The testbench is used to verify that the FSM correctly detects three or more consecutive identical inputs.

The expected functionality includes:

- Correct detection of the `000` sequence.
- Correct detection of the `111` sequence.
- Correct detection of overlapping sequences.
- Output remains asserted when additional identical bits are received.
- Output is deasserted when the input changes.
- No detection when fewer than three consecutive identical bits are received.
- Correct reset functionality.


<img width="314" height="146" alt="image" src="https://github.com/user-attachments/assets/aef5847b-76f3-4b65-9b44-71f03b6f5202" />


---

## Verilog Modules

| File | Description |
|---|---|
| `dual_sequence_detector.v` | Detects two predefined binary sequences |
| `even_odd_conseq00.v` | Tracks even and odd consecutive zeros |
| `conseq_sequence.v` | Detects three or more consecutive zeros or ones |

## FPGA Implementation

FPGA implementation is not required for either part of this lab. The functionality of each finite state machine is verified through Verilog testbenches and behavioral simulations in Vivado.

---

## Conclusion

This lab demonstrates the design and implementation of finite state machines using Verilog. Through the implementation of multiple sequence detectors, the lab explores how digital systems use states to store information about previous inputs and determine appropriate outputs.

The consecutive sequence detector also demonstrates the concept of overlapping sequence detection, allowing the FSM to continuously detect sequences without returning to its initial state after each successful detection.

This lab reinforces the concepts of state registers, next-state logic, output logic, synchronous digital design, and behavioral simulation. These concepts are important for developing more complex digital control systems and FPGA applications.
