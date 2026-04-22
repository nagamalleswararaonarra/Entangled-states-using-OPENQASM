# Bell State Generation using OpenQASM 

## Overview
This repository demonstrates the implementation of Bell States using OpenQASM.  
Bell States are fundamental two-qubit maximally entangled states that play a crucial role in quantum communication and quantum information processing.

---

## What are Bell States?

Bell States are the simplest examples of quantum entanglement between two qubits.  
The four Bell States are:

- |Φ⁺⟩ = (|00⟩ + |11⟩) / √2  
- |Φ⁻⟩ = (|00⟩ - |11⟩) / √2  
- |Ψ⁺⟩ = (|01⟩ + |10⟩) / √2  
- |Ψ⁻⟩ = (|01⟩ - |10⟩) / √2  

---

##  Implementation Details

The circuit is implemented at the **quantum assembly level** using OpenQASM.

### Steps:
1. Initialize two qubits
2. Apply Hadamard (H) gate to the first qubit
3. Apply Controlled-NOT (CX) gate to entangle qubits
4. Apply additional gates (Z/X) to generate different Bell states
5. Measure the qubits

---

##  Expected Output

Depending on the Bell state:
- Correlated results such as `00` and `11`
- Or anti-correlated results such as `01` and `10`

---

## Requirements

- OpenQASM-compatible simulator (e.g., Qiskit Aer)

---

## How to Run

1. Load the `.qasm` file into a simulator
2. Execute the circuit
3. Observe measurement results

---

## Applications

- Quantum teleportation  
- Superdense coding  
- Quantum cryptography  
- Bell inequality experiments  

---

## 🔗 Future Work
- GHZ State implementation
- Quantum Teleportation
- Quantum Key Distribution (QKD)
