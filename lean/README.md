# AllChannels: Lean 4 check of the algebra in Sections 2 to 6

Lean 4.36.0, no Mathlib, no `sorry`, no custom axioms.

| Module | Content |
|---|---|
| `Comparison` | completed square, Riccati equation, derivatives of `u v` and of the weighted products, the test function and the integrand difference of the test inequality |
| `Jensen` | Jensen's inequality and the reduction to one sphere, for finite laws |
| `Kernel` | derivative identities of the kernel inside and outside the shell, and the local exponent |
| `Signs` | the right sides of the two derivative identities are positive |
| `Exponent` | the sign of the algebraic defects of the two comparison functions for the Riccati quotient (not the comparison argument itself), and the implication that `2/5 < q < 1` gives `2(1-q)^2 < 2q` |
| `Axioms` | `#print axioms` for each of the 27 theorems |

Derivatives enter as hypotheses given by the differential equations. The existence and decay of
the solutions, the integrals, general measures and the interval computations are not formalised.

Run `lake build` and `lake env lean AllChannels/Axioms.lean`. The recorded output is in
`../results/lean_audit.txt`.
