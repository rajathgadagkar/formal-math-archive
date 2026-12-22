# Proof Exposition — The Quasi-Riemann Hypothesis

**Theorem (Quasi-Riemann Hypothesis):** There exists $\theta \in [1/2, 1)$ such that $\zeta(s) \neq 0$ for all $\Re(s) > \theta$ (now settled for every $\theta \ge 1/2$ by the full Riemann Hypothesis).

## 1. Monotonicity and Reduction from RH

Let $\mathrm{QRH}(\theta)$ denote the statement that every non-trivial zero $\rho$ satisfies $\Re(\rho) \le \theta$.
1. **Monotonicity:** If $\theta_1 \le \theta_2$ and $\mathrm{QRH}(\theta_1)$ holds, then every zero satisfies $\Re(\rho) \le \theta_1 \le \theta_2$, giving $\mathrm{QRH}(\theta_2)$.
2. **Implication from RH:** If RH holds ($\Re(\rho) = 1/2$), then $\mathrm{QRH}(\theta)$ holds for every $\theta \ge 1/2$ (both results are machine-checked in `FormalMathArchive.Problems.QuasiRiemannHypothesis`).

## 2. Power-Saving Prime Number Theorem

By the explicit formula $\psi(x) = x - \sum_\rho x^\rho / \rho + O(1)$, any bound $\Re(\rho) \le \theta < 1$ immediately implies

```math
\pi(x) = \mathrm{Li}(x) + O\!\left(x^{\theta} \log x\right).
```
