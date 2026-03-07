# Up/Down Counter Verification Project

A **SystemVerilog verification environment** for a **4-bit Up/Down Counter**, implemented and simulated on **EDA Playground** using **Aldec Riviera Pro**.

---

## 🚀 Quick Run

You can view and run this project directly in your browser here:

https://www.edaplayground.com/x/tncT

---

## 🛠️ Verification Features

- **Randomized Stimulus**  
  Uses a SystemVerilog transaction class with `rand` variables to generate randomized values for `enable` and `up_down`.

- **Reference Model (Golden Model)**  
  A reference counter inside the testbench calculates the **expected counter value** and compares it with the DUT output.

- **Assertions (SystemVerilog Assertions - SVA)**  
  Assertions automatically check:
  - Counter holds value when `enable = 0`
  - Counter increments when `enable = 1` and `up_down = 1`
  - Counter decrements when `enable = 1` and `up_down = 0`

- **Functional Coverage**  
  A `covergroup` verifies that all important scenarios are exercised including:
  - `enable` values
  - `up_down` direction
  - counter states from **0 to 15**

- **Waveform Analysis**  
  Simulation generates waveforms which can be viewed using **EPWave / GTKWave** to observe signal transitions.

---

## 📁 Project Structure

- `design.sv` : RTL design of the 4-bit up/down counter  
- `testbench.sv` : SystemVerilog testbench with stimulus generation, assertions, and coverage  
- `dump.vcd` : Waveform file generated during simulation  

---

## 📊 Counter Behavior

| Condition | Operation |
|----------|-----------|
| `rst = 1` | Counter resets to `0` |
| `enable = 1` & `up_down = 1` | Counter increments |
| `enable = 1` & `up_down = 0` | Counter decrements |
| `enable = 0` | Counter holds previous value |

### Wrap Around Behavior

| Operation | Result |
|----------|--------|
| `15 + 1` | `0` |
| `0 - 1` | `15` |

---

## 📊 How to View Coverage

The simulation prints coverage information in the console.

1. Run the simulation.
2. Scroll to the bottom of the log.
3. Check the **Functional Coverage Percentage**.

Example output:
Simulation Completed
Coverage = 100.00%

---

## 🐞 Bug Detection Capability

If a design bug is introduced (for example incorrect increment/decrement logic), the **SystemVerilog Assertions** will immediately report failures in the simulation log. This demonstrates how assertions help detect functional violations early during verification.

---

## 🎯 Concepts Demonstrated

This project demonstrates important **Design Verification concepts**:

- SystemVerilog Testbench Development
- Class-based Random Stimulus
- SystemVerilog Assertions (SVA)
- Functional Coverage
- Reference Model Based Checking
- Waveform Debugging

## 👩‍💻 Author

**Ahalya Sivakumar**  
Design Verification Engineer  
SystemVerilog | SVA | Functional Coverage | UVM (Learning)
