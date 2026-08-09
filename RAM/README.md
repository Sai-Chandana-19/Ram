# 16×8 RAM Using Verilog HDL

## 📌 Project Overview

This project implements a **16×8 Random Access Memory (RAM)** using Verilog HDL.

RAM is a memory device that allows data to be **written into and read from memory locations**.

In this project, the RAM contains **16 memory locations**, and each location stores **8 bits of data**.

### Project Specifications

* Memory type: RAM
* Number of locations: 16
* Data width: 8 bits
* Address width: 4 bits
* Design language: Verilog HDL
* Design type: Synchronous write, asynchronous read
* Testbench: Self-checking
* Simulation tools: Icarus Verilog and GTKWave

## 🎯 Objectives

The objectives of this project are:

* Understand the basic operation of RAM.
* Design a 16×8 RAM using Verilog HDL.
* Implement read and write operations.
* Create a self-checking testbench.
* Verify multiple memory locations.
* Generate and analyze simulation waveforms.

## 🔷 What is RAM?

**RAM stands for Random Access Memory.**

RAM allows data to be stored at a particular address and retrieved later using the same address.

Unlike ROM, RAM supports both:

* **Write operation**
* **Read operation**

## 🔌 Block Diagram

```text
                    ┌─────────────────────┐
                    │                     │
 Address [3:0] ────►│                     │
                    │       16 × 8 RAM    │────► Data Out [7:0]
 Data In [7:0] ────►│                     │
                    │                     │
 Write Enable ─────►│                     │
                    │                     │
 Clock ────────────►│                     │
                    └─────────────────────┘
```

## 💻 Inputs and Outputs

| Signal | Direction | Width  | Description        |
| ------ | --------- | ------ | ------------------ |
| `clk`  | Input     | 1 bit  | Clock signal       |
| `we`   | Input     | 1 bit  | Write enable       |
| `addr` | Input     | 4 bits | Memory address     |
| `din`  | Input     | 8 bits | Data to write      |
| `dout` | Output    | 8 bits | Data read from RAM |

## 🧠 Working Principle

### Write Operation

When `we = 1`, data is written into the selected memory location on the rising edge of the clock.

For example:

```text
Address = 0011
Data In = A5
WE = 1
```

After the rising clock edge:

```text
RAM[3] = A5
```

### Read Operation

When `we = 0`, the data stored at the selected address is available at the output.

For example:

```text
Address = 0011
Dout = A5
```

## 🔢 Memory Organization

The RAM has:

```text
16 locations × 8 bits
```

Therefore:

```text
Address range = 0 to 15
Data range    = 8 bits
```

Example:

| Address | Stored Data |
| ------: | ----------- |
|       0 | 10          |
|       1 | 20          |
|       2 | 30          |
|       3 | 40          |
|       4 | 50          |
|     ... | ...         |
|      15 | F0          |

## 🧪 Testbench

The self-checking testbench verifies:

1. Writing data to different addresses.
2. Reading data from those addresses.
3. Writing different values to the same addresses.
4. Checking that the new values are stored correctly.
5. Comparing expected and actual data.
6. Reporting `PASS` or `FAIL`.
7. Generating a VCD waveform file.

## ▶️ Simulation Using Icarus Verilog

Compile the design and testbench:

```bash
iverilog -o ram_sim ram.v ram_tb.v
```

Run the simulation:

```bash
vvp ram_sim
```

A waveform file will be generated:

```text
ram.vcd
```

Open the waveform using GTKWave:

```bash
gtkwave ram.vcd
```

## 📊 Expected Simulation

Example write operation:

```text
Write Address = 0
Write Data    = A5
Result        = PASS

Write Address = 1
Write Data    = 3C
Result        = PASS
```

Example read operation:

```text
Read Address = 0
Expected     = A5
Actual       = A5
Result       = PASS

Read Address = 1
Expected     = 3C
Actual       = 3C
Result       = PASS
```

## 📁 Project Files

```text
16x8-RAM-Verilog/
│
├── README.md
├── ram.v
├── ram_tb.v
│
└── simulation/
    ├── simulation_results.txt
    └── waveform_description.txt
```

## 🛠️ Tools Used

* Verilog HDL
* Icarus Verilog
* GTKWave
* GitHub

## 📚 Applications of RAM

RAM is commonly used in:

* Microprocessors
* Embedded systems
* Computers
* Digital signal processing
* Cache systems
* Data buffering
* FPGA-based systems

## 🎓 Learning Outcomes

After completing this project, you will understand:

* RAM organization
* Memory addressing
* Read and write operations
* Verilog memory arrays
* Synchronous write operation
* Asynchronous read operation
* Self-checking testbenches
* Waveform analysis
* GitHub project organization

## ✅ Conclusion

A 16×8 RAM was successfully designed using Verilog HDL. The self-checking testbench verifies both write and read operations and confirms that data is correctly stored and retrieved from different memory locations.
