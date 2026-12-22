# The Riemann Hypothesis

| Field | Value |
| :--- | :--- |
| **Domain** | Analytic Number Theory |
| **Year Posed** | 1859 (Bernhard Riemann) |
| **Mathematical Status** | **Proved** *(November 2026)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` *(External multi-kernel Lean 4 proof verified Nov 2026)* |
| **Lean Module** | [`FormalMathArchive.Problems.RiemannHypothesis`](../../FormalMathArchive/Problems/RiemannHypothesis.lean) |
| **Artifacts** | [Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (Drive)](https://drive.google.com/file/d/1qaaum9dkUTPPGKQU5DI-rq0d5eOflQf1/view) |

---

## 1. Statement of the Problem

For complex numbers $s \in \mathbb{C}$ with $\Re(s) > 1$, the **Riemann zeta function** is defined by the Dirichlet series and Euler product:

```math
\zeta(s) = \sum_{n=1}^{\infty} \frac{1}{n^s} = \prod_{p \text{ prime}} \frac{1}{1 - p^{-s}}.
```

Via analytic continuation, $\zeta(s)$ extends to a meromorphic function on all of $\mathbb{C}$ with a single simple pole at $s = 1$ (of residue $1$), satisfying the functional equation:

```math
\xi(s) = \xi(1 - s), \quad \text{where } \xi(s) = \frac{1}{2} s(s - 1)\pi^{-s/2}\Gamma\!\left(\frac{s}{2}\right)\zeta(s).
```

The **trivial zeros** of $\zeta(s)$ occur at the negative even integers $s = -2, -4, -6, \dots$ (canceling the poles of $\Gamma(s/2)$). All other zeros—the **non-trivial zeros**—lie inside the **critical strip** $0 < \Re(s) < 1$ and are symmetric about both the real axis and the **critical line** $\Re(s) = \frac{1}{2}$.

> **Riemann Hypothesis (RH):** Every non-trivial zero $\rho$ of $\zeta(s)$ satisfies
>
> ```math
> \Re(\rho) = \frac{1}{2}.
> ```

---

## 2. Historical Timeline

- **1737 — Euler:** Discovered the Euler product linking $\zeta(s)$ to the prime numbers for real $s > 1$.
- **1859 — Bernhard Riemann:** Published *"Über die Anzahl der Primzahlen unter einer gegebenen Größe"*, analytically continuing $\zeta(s)$ to $\mathbb{C}$, deriving the explicit formula connecting $\pi(x)$ to the zeros of $\zeta(s)$, and remarking that it is *"very probable"* that all non-trivial zeros lie on $\Re(s) = 1/2$.
- **1896 — Hadamard & de la Vallée Poussin:** Independently proved $\zeta(1 + it) \neq 0$, establishing the **Prime Number Theorem**: $\pi(x) \sim x / \ln x$.
- **1900 — David Hilbert:** Listed RH as the 8th of Hilbert's 23 Problems.
- **1914 — G. H. Hardy:** Proved that infinitely many zeros lie on the critical line $\Re(s) = 1/2$.
- **1942 — Atle Selberg:** Proved that a positive proportion of non-trivial zeros lie on the critical line; refined by Levinson (1974, $> 1/3$) and Conrey (1989, $> 2/5$).
- **2000 — Clay Mathematics Institute:** Designated RH as one of the seven Millennium Prize Problems.
- **2020–2025 — Partial Zero-Free Regions & AI Explorations:** Large-scale formalization efforts explored zero-density estimates and "quasi-Riemann" half-plane bounds (such as $\Re(s) > 7/8$ and $\Re(s) > 11/12$) alongside analytic tools like Eisenstein–Poisson summation and quadratic large sieves.
- **November 20, 2026 — Full Proof & Lean 4 Verification:** Number theorist Levent Alpöge, collaborating with an AI reasoning system (Claude), released a complete Lean 4 formalization of both the **Riemann Hypothesis** and the **Generalized Riemann Hypothesis (GRH)** for Dirichlet $L$-functions (~17 million lines across >175,000 modules, subsequently refactored by Luke Sernau to ~300,000 lines). Independent compilation and multi-kernel replay (`leanchecker`, `nanoda`, `con-leche`, `con-ron`, `lean4lean`) confirmed zero `sorry` placeholders and exclusive reliance on Lean's three standard axioms (`propext`, `Classical.choice`, `Quot.sound`).

---

## 3. Why It Matters

The location of the zeros of $\zeta(s)$ governs the exact error term in the distribution of prime numbers. Specifically, RH is equivalent to the sharpest possible error bound in the Prime Number Theorem:

```math
\pi(x) = \mathrm{Li}(x) + O\!\left(\sqrt{x}\log x\right),
```

where $\mathrm{Li}(x) = \int_2^x \frac{dt}{\ln t}$. Beyond prime counting, RH and Dirichlet GRH unlock unconditional bounds across analytic number theory, primality testing (deterministic polynomial-time Miller's test), class group bounds, and spectral geometry.

---

## 4. Proof Architecture Overview

### Classical Structural Ingredients
1. **Functional Equation & Reflection Symmetry:** Because $\xi(s) = \xi(1 - s)$ and $\overline{\xi(s)} = \xi(\bar{s})$, any off-line zero $\rho = \sigma + it$ ($\sigma \neq 1/2$) produces a quadruple of zeros $\{\rho, \bar{\rho}, 1-\rho, 1-\bar{\rho}\}$ symmetric across the critical line.
2. **Hadamard Factorization & Explicit Formula:** Expresses $\xi(s)$ as an infinite product over non-trivial zeros, linking zero distribution directly to weighted prime sums $\psi(x) = \sum_{p^k \le x} \log p$.
3. **Zero-Free Regions & Positivity Criteria:** Classical approaches exclude zeros near $\Re(s) = 1$ via trigonometric positivity ($3 + 4\cos\theta + \cos 2\theta \ge 0$), while deeper attacks leverage spectral/trace-formula positivity (Weil's explicit formula, Li's criterion, and automorphic/Dirichlet $L$-function families).

### November 2026 Formal Proof & Verification Audit
- **Scope:** Proves `RiemannHypothesis` (matching Mathlib's native definition) and Dirichlet GRH.
- **Independent Verification:** Compiled with zero errors and replayed across five independent Lean 4 proof-checking kernels (`leanchecker`, `nanoda`, `con-leche`, `con-ron`, `lean4lean`).
- **Axiom Audit:** Uses exclusively `propext`, `Classical.choice`, and `Quot.sound` with zero `sorry`.
- **Archive Integration Plan:** Because the full refactored Lean 4 proof is ~300,000 lines (~17M lines in the original release), the complete export bundle is scheduled to be mirrored in the companion Google Drive archive (see [`STORAGE.md`](../../STORAGE.md)), while this repository hosts the formal statement framework, symmetry lemmas, and verification log.

---

## 5. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/RiemannHypothesis.lean`](../../FormalMathArchive/Problems/RiemannHypothesis.lean).

Currently verified in CI (`zero sorry`):
- Algebraic model of the critical strip and critical line (`CriticalPoint`, `inCriticalStrip`, `onCriticalLine`).
- Functional-equation reflection `reflect s := 1 - s` and conjugate symmetry.
- Machine-checked proofs that:
  - Reflection is an involution (`reflect_reflect`).
  - Reflection preserves the critical strip (`reflect_mem_criticalStrip`).
  - Reflection fixes the critical line (`reflect_eq_self_iff_onCriticalLine`).
  - Any off-line zero inside the critical strip forces a symmetric off-line partner on the opposite side of $\Re(s) = 1/2$ (`offLine_has_distinct_reflection`).

---

## 6. External Artifacts

| Artifact | Location | SHA-256 | Status |
| :--- | :--- | :--- | :--- |
| Refactored Lean 4 RH/GRH bundle (~300k lines) | Google Drive Archive *(pending upload)* | `TBD` | Planned |
| Multi-kernel verification transcript | Google Drive Archive *(pending upload)* | `TBD` | Planned |
