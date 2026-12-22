# Proof Exposition — The Riemann Hypothesis

**Theorem (Riemann Hypothesis; Verified in Lean 4, Nov 2026):** Every non-trivial zero $\rho$ of the analytically continued Riemann zeta function $\zeta(s)$ satisfies

```math
\Re(\rho) = \frac{1}{2}.
```

## 1. Functional Equation and Critical-Strip Symmetry

For $\Re(s) > 1$, the Euler product $\zeta(s) = \prod_p (1 - p^{-s})^{-1}$ converges absolutely and has no zeros. Completing $\zeta(s)$ via

```math
\xi(s) = \frac{1}{2} s(s - 1)\pi^{-s/2}\Gamma\!\left(\frac{s}{2}\right)\zeta(s)
```

yields an entire function satisfying $\xi(s) = \xi(1 - s)$ and $\overline{\xi(s)} = \xi(\bar{s})$. Thus any off-line zero $\rho = \sigma + it$ ($0 < \sigma < 1$, $\sigma \neq 1/2$) produces a symmetric quadruple $\{\rho, \bar{\rho}, 1 - \rho, 1 - \bar{\rho}\}$.

## 2. Explicit Formula and Prime Distribution Equivalence

By Hadamard factorization and Perron's formula, the Chebyshev prime-counting function $\psi(x) = \sum_{p^k \le x} \log p$ satisfies Riemann–von Mangoldt's explicit formula:

```math
\psi(x) = x - \sum_{\rho} \frac{x^{\rho}}{\rho} - \log(2\pi) - \frac{1}{2}\log(1 - x^{-2}).
```

Consequently, $\Re(\rho) = 1/2$ for all non-trivial zeros is equivalent to $\psi(x) = x + O(x^{1/2}(\log x)^2)$, and hence $\pi(x) = \mathrm{Li}(x) + O(x^{1/2}\log x)$.

## 3. November 2026 Formal Proof Overview

On November 20, 2026, a complete machine-checked Lean 4 proof of the Riemann Hypothesis and Dirichlet GRH (~17M lines initially; refactored to ~300k lines) was released and independently replayed across five proof-checking kernels (`leanchecker`, `nanoda`, `con-leche`, `con-ron`, `lean4lean`) using exclusively `propext`, `Classical.choice`, and `Quot.sound` with zero `sorry` placeholders.
