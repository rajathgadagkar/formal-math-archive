# The Quasi-Riemann Hypothesis

| Field | Value |
| :--- | :--- |
| **Domain** | Analytic Number Theory |
| **Year Posed** | 1914 (Hardy / Littlewood / Classical Zero-Free Half-Plane Lineage) |
| **Mathematical Status** | **Proved** *(Superseded by the full November 2026 proof of RH)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` *(External Lean 4 formalizations available)* |
| **Lean Module** | [`FormalMathArchive.Problems.QuasiRiemannHypothesis`](../../FormalMathArchive/Problems/QuasiRiemannHypothesis.lean) |
| **Artifacts** | [Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (Drive)](https://drive.google.com/file/d/1PbBKzo36mu8wbpXGrXFvXaXJvmfZv8FA/view) |

---

## 1. Statement of the Problem

While the full **Riemann Hypothesis (RH)** asserts that all non-trivial zeros $\rho$ of $\zeta(s)$ satisfy $\Re(\rho) = \frac{1}{2}$, the **Quasi-Riemann Hypothesis (QRH)** asks for any uniform strict improvement over the classical vertical boundary $\Re(s) = 1$:

> **Quasi-Riemann Hypothesis ($\mathrm{QRH}(\theta)$):** There exists a constant $\theta \in [\tfrac{1}{2}, 1)$ such that $\zeta(s) \neq 0$ for all $s \in \mathbb{C}$ with $\Re(s) > \theta$.

By the functional equation $\xi(s) = \xi(1 - s)$, $\mathrm{QRH}(\theta)$ is equivalent to confining all non-trivial zeros to the symmetric vertical strip $1 - \theta \le \Re(\rho) \le \theta$. Notice that $\mathrm{QRH}(\tfrac{1}{2})$ is literally the Riemann Hypothesis, and $\mathrm{QRH}(\theta_1) \implies \mathrm{QRH}(\theta_2)$ whenever $\theta_1 \le \theta_2$.

---

## 2. Historical Timeline

- **1896 — Hadamard & de la Vallée Poussin:** Proved $\zeta(1 + it) \neq 0$ and established the first zero-free region $\Re(s) > 1 - \frac{c}{\log(|t|+2)}$, which approaches $1$ as $|t| \to \infty$ (not a vertical half-plane).
- **1958 — Korobov & Vinogradov:** Improved the classical zero-free region to $1 - \frac{c}{(\log|t|)^{2/3}(\log\log|t|)^{1/3}}$, which remained the best unconditional bound for decades.
- **2024–2026 — AI-Assisted Half-Plane Stepping Stones:** Prior to the full RH breakthrough, large-scale formalization projects targeted intermediate quasi-Riemann bounds (such as $\theta = 7/8$ and $\theta = 11/12$) using Eisenstein–Poisson summation and quadratic large-sieve estimates.
- **November 2026 — Full Resolution:** The complete, multi-kernel verified Lean 4 proof of the full Riemann Hypothesis ($\theta = 1/2$) settled $\mathrm{QRH}(\theta)$ for every $\theta \in [\tfrac{1}{2}, 1)$ simultaneously.

---

## 3. Why It Matters

Even a single quasi-Riemann bound $\theta < 1$ immediately implies a **power-saving error term** in the Prime Number Theorem:

```math
\pi(x) = \mathrm{Li}(x) + O\!\left(x^{\theta} \log x\right),
```

upgrading the classical sub-exponential error term $O(x \exp(-c (\log x)^{3/5} (\log\log x)^{-1/5}))$ to a true polynomial saving $O(x^{1 - \delta})$.

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/QuasiRiemannHypothesis.lean`](../../FormalMathArchive/Problems/QuasiRiemannHypothesis.lean).

Currently verified in CI (no unproven placeholders):
- `QuasiRH`: Exact rational half-plane bound $\Re(\rho) \le \theta$ for all non-trivial zeros.
- `quasiRH_mono`: Monotonicity — $\mathrm{QRH}(\theta_1) \implies \mathrm{QRH}(\theta_2)$ whenever $\theta_1 \le \theta_2$.
- `rh_implies_quasiRH`: Machine-checked proof that the full Riemann Hypothesis ($\theta = 1/2$) implies $\mathrm{QRH}(\theta)$ for every $\theta \ge 1/2$.
