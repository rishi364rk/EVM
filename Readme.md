# FPGA Based Electronic Voting Machine (EVM) using Verilog

## Overview

This project implements a simple **Electronic Voting Machine (EVM)** using Verilog HDL. The design allows users to cast votes for four different candidates using push buttons. The system also provides a result display mode to view the vote count of each candidate.

The project is designed for FPGA implementation and simulation using tools such as Vivado.

---

## Features

* Voting support for **4 candidates**
* Push-button based vote casting
* Vote validation through button press duration checking
* Vote counting and storage
* Result display mode
* LED indication when a vote is successfully registered
* Fully synthesizable Verilog design

---

## Project Structure

```
├── voting_machine.v      // Top-level module
├── buttoncontrol.v       // Button validation logic
├── votelogger.v          // Vote counting module
├── modecontrol.v         // Voting/Result display controller
├── voting_machine_tb.v   // Testbench
└── README.md
```

---

## Module Description

### 1. voting_machine

Top-level module that integrates all submodules.

#### Inputs

* `clk` : System clock
* `reset` : System reset
* `mode` : Operating mode

  * `0` → Voting Mode
  * `1` → Result Mode
* `button1` : Vote for Candidate 1
* `button2` : Vote for Candidate 2
* `button3` : Vote for Candidate 3
* `button4` : Vote for Candidate 4

#### Output

* `leds[7:0]` : Status/Result display

---

### 2. buttoncontrol

Validates a button press.

A vote is considered valid only if the corresponding button remains pressed long enough to satisfy the internal counter condition.

#### Output

* `valid_vote`

---

### 3. votelogger

Maintains vote counts for all candidates.

#### Vote Counters

* `can1_vote_total`
* `can2_vote_total`
* `can3_vote_total`
* `can4_vote_total`

Votes are counted only when:

* System is in Voting Mode (`mode = 0`)
* A valid vote signal is received

---

### 4. modecontrol

Controls system behavior based on mode selection.

#### Voting Mode (`mode = 0`)

* LEDs turn ON briefly after a successful vote.
* Provides visual confirmation of vote registration.

#### Result Mode (`mode = 1`)

* Press Candidate 1 button → Display Candidate 1 votes.
* Press Candidate 2 button → Display Candidate 2 votes.
* Press Candidate 3 button → Display Candidate 3 votes.
* Press Candidate 4 button → Display Candidate 4 votes.

The vote count is displayed on the LED output bus.

---

## Simulation

The testbench performs the following operations:

1. System reset.
2. Vote casting for different candidates.
3. Multiple vote scenarios.
4. Result mode activation.
5. Displaying vote counts through LEDs.

Run the simulation using:

```
Run Behavioral Simulation
```

in Vivado.

---

## Example Operation

### Voting Mode

```
mode = 0
button1 pressed
→ Candidate 1 vote count increases
→ LEDs glow briefly
```

### Result Mode

```
mode = 1
button2 pressed
→ LEDs display Candidate 2 total votes
```

---

## Technology Used

* Verilog HDL
* Xilinx Vivado
* FPGA Development Board

---

## Future Improvements

* Button debouncing
* Password-protected result mode
* LCD/OLED result display
* Vote storage using external memory
* Multiple voting sessions
* UART communication for result monitoring

---

## Author

**Rishi Ranjan Kumar**
B.Tech Electronics and VLSI Engineering
