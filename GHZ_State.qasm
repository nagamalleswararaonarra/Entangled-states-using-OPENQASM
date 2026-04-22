//GHZ State Generation using a Quantum Circuit
//This program demonstrates the creation of a 3-qubit GHZ (Greenberger–Horne–Zeilinger) state.
//The GHZ state is a maximally entangled quantum state of the form:
//|ψ⟩ = (|000⟩ + |111⟩) / √2
//The circuit applies a Hadamard gate to the first qubit and CNOT gates to entangle
//the remaining qubits, resulting in correlated measurement outcomes.
//Expected Result: Equal probability of measuring '000' and '111'.
//Tools Used: Python, Qiskit (Quantum Computing Framework)

OPENQASM 2.0;
include "qelib1.inc";

qreg q[4];
creg c[4];
//we use hadamard gate to create a superposition
h q[2];
//CNOT gates are used to create entanglement 
cx q[2], q[1];
cx q[2], q[0];
//The resulting state represents coherent superposition across all qubits.
measure q[0] -> c[0];
measure q[1] -> c[1];
measure q[2] -> c[2];
