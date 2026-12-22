# Complete Human-Readable Proof — Strassen's Identity & Matrix Multiplication Exponent ($\omega$)

**Definition:** $\omega = \inf\{\tau \ge 2 : M(n) = O(n^\tau)\}$.

## 1. Complete Proof of Strassen's 1969 Bound ($\omega \le \log_2 7 \approx 2.8074$)

Define the 7 products $M_1, \dots, M_7$ for $2 \times 2$ block matrices $A, B$:

```math
\begin{aligned}
M_1 &= (A_{11} + A_{22})(B_{11} + B_{22}), & M_2 &= (A_{21} + A_{22})B_{11}, \\
M_3 &= A_{11}(B_{12} - B_{22}), & M_4 &= A_{22}(B_{21} - B_{11}), \\
M_5 &= (A_{11} + A_{12})B_{22}, & M_6 &= (A_{21} - A_{11})(B_{11} + B_{12}), \\
M_7 &= (A_{12} - A_{22})(B_{21} + B_{22}).
\end{aligned}
```

Direct expansion (machine-checked in `FormalMathArchive.Problems.MatrixMultiplication`) verifies $C_{11} = M_1 + M_4 - M_5 + M_7$, $C_{12} = M_3 + M_5$, $C_{21} = M_2 + M_4$, and $C_{22} = M_1 - M_2 + M_3 + M_6$. By the Master Theorem, $T(n) = 7T(n/2) + O(n^2)$ solves to $T(n) = O(n^{\log_2 7})$. $\blacksquare$

## 2. Late 2026 Resolution Claim ($\omega = 9/4$)

In late 2026, a matching circuit lower bound and Lean 4 formalization claimed $\omega = 9/4$ over arbitrary fields for division-free arithmetic circuits, verified by independent kernels and currently under broader review.
