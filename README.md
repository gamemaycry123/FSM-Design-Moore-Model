# FSM-Design-Moore-Model
# Moore FSM Sequence Detector (101)

## 📌 Overview
This project implements a **Moore Finite State Machine (FSM)** in Verilog to detect the binary sequence **101**.

The output is based only on the current state (Moore Model), making it stable and predictable.

---

## ⚙️ Features
- Moore FSM Design
- Sequence Detection (101)
- Synthesizable Verilog Code
- Simple and Modular Design

---

## 🧠 FSM Design

### States:
- S0: Initial State
- S1: Detected '1'
- S2: Detected '10'
- S3: Detected '101' (Output = 1)

---

## 🔁 State Transition

| Current State | Input (x) | Next State |
|--------------|----------|------------|
| S0           | 0        | S0         |
| S0           | 1        | S1         |
| S1           | 0        | S2         |
| S1           | 1        | S1         |
| S2           | 0        | S0         |
| S2           | 1        | S3         |
| S3           | 0        | S2         |
| S3           | 1        | S1         |

---

## 📤 Output Logic
- Output = 1 only in state **S3**
- Output = 0 for all other states

---

## ▶️ How to Run
1. Compile using any Verilog simulator (ModelSim, Vivado, etc.)
2. Apply clock and reset
3. Provide input sequence
4. Observe output `y`

---

## 🚀 Applications
- Sequence detection
- Digital circuit design
- Communication systems
- Pattern recognition

---

## 👨‍💻 Author
sathyajith s 
