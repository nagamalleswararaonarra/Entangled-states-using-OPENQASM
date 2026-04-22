// Bell State Generation using OpenQASM

// Description:
// This program generates Bell States, which are maximally entangled
// two-qubit quantum states. These states are fundamental in quantum
// information processing and quantum communication.

// Bell States:
// |Φ+⟩ = (|00⟩ + |11⟩) / √2
// |Φ-⟩ = (|00⟩ - |11⟩) / √2
// |Ψ+⟩ = (|01⟩ + |10⟩) / √2
// |Ψ-⟩ = (|01⟩ - |10⟩) / √2

// Working Principle:
// 1. Apply Hadamard (H) gate on the first qubit to create superposition
// 2. Apply Controlled-NOT (CX) gate to entangle the second qubit
// 3. Additional gates (Z/X) can be used to generate all four Bell states

// Expected Output:
// Measurement results show strong correlation between qubits,
// depending on the Bell state prepared.

// Language:
// OpenQASM (Quantum Assembly Language)

// |Φ⁺⟩ = (|00⟩ + |11⟩) / √2
OPENQASM 2.0;
include "qelib1.inc";

qreg q[2];
creg c[2];

h q[1];
cx q[1], q[0];
measure q[0] -> c[0];
measure q[1] -> c[1];


// |Φ⁻⟩ = (|00⟩ - |11⟩) / √2

OPENQASM 2.0;
include "qelib1.inc";

qreg q[2];
creg c[2];

h q[1];
x q[1];
cx q[1], q[0];
measure q[0] -> c[0];
measure q[1] -> c[1]

// |Ψ⁺⟩ = (|01⟩ + |10⟩) / √2

OPENQASM 2.0;
include "qelib1.inc";

qreg q[2];
creg c[2];

h q[1];
x q[0];
cx q[1], q[0];
measure q[0] -> c[0];
measure q[1] -> c[1];

// |Ψ⁻⟩ = (|01⟩ - |10⟩) / √2

OPENQASM 2.0;
include "qelib1.inc";

qreg q[2];
creg c[2];

h q[1];
x q[1];
x q[0];
cx q[1], q[0];
measure q[0] -> c[0];
measure q[1] -> c[1];
