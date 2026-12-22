# The Collatz Conjecture

| Field | Value |
| :--- | :--- |
| **Domain** | Number Theory / Discrete Dynamical Systems |
| **Year Posed** | 1937 (Lothar Collatz) |
| **Mathematical Status** | **Open** |
| **Repo Lean 4 Status** | `Statement & Lemmas` |
| **Lean Module** | [`FormalMathArchive.Problems.CollatzConjecture`](../../FormalMathArchive/Problems/CollatzConjecture.lean) |
| **Artifacts** | [Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (Drive)](https://drive.google.com/file/d/1FMD8TV34ugMGa22G6L-pqvFstVc5cb3s/view) |

---

## 1. Statement of the Problem

Define the **Collatz map** $T : \mathbb{Z}_{>0} \to \mathbb{Z}_{>0}$ by:

```math
T(n) = \begin{cases} n / 2 & \text{if } n \text{ is even}, \\ 3n + 1 & \text{if } n \text{ is odd}. \end{cases}
```

> **Collatz Conjecture ($3n + 1$ Problem):** For every positive integer $n \ge 1$, there exists a finite number of steps $k \ge 0$ such that $T^{(k)}(n) = 1$.

Equivalently, the Collatz map has **no divergent trajectories** and **no non-trivial cycles** other than $1 \to 4 \to 2 \to 1$.

---

## 2. Historical Timeline

- **1937 — Lothar Collatz:** Introduced the $3n + 1$ iteration (also known as the Ulam, Kakutani, Thwaites, or Syracuse problem).
- **1972 — John Conway:** Proved that a natural generalization of Collatz-type piecewise-linear maps is **undecidable** (capable of simulating arbitrary Minsky machines).
- **1976 — Riho Terras:** Proved that almost all positive integers have a finite stopping time ($T^{(k)}(n) < n$).
- **2019 — Terence Tao:** Proved that **almost all** Collatz orbits attain almost bounded values: for any function $f(n) \to \infty$, $\liminf_k T^{(k)}(n) < f(n)$ for almost all $n$ (in logarithmic density).
- **2020–2026 — Computational Verification:** Verified directly for all $n < 2^{68}$ (and beyond), yet a complete proof for all $n \in \mathbb{Z}_{>0}$ remains **open**.

---

## 3. Heuristic Intuition

Starting from an odd integer $n$, one step yields the even integer $3n + 1$, followed by $v_2(3n + 1)$ divisions by $2$. On average, a random even number is divisible by $2$ with expected exponent $\sum_{j=1}^\infty j \cdot 2^{-j} = 2$, so the expected multiplicative factor per odd step is $3 / 2^2 = 3/4 < 1$. Thus trajectories drift downward geometrically—yet ruling out rare conspiratorial cycles or divergent orbits requires controlling the interplay of base-$2$ and base-$3$ arithmetic.

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/CollatzConjecture.lean`](../../FormalMathArchive/Problems/CollatzConjecture.lean).

Currently verified in CI (no unproven placeholders):
- Executable Collatz step `collatzStep`, $k$-fold iteration `collatzIter`, `ReachesOne`, and `CollatzConjecture`.
- `collatz_cycle_one`: Machine-checked proof that $1 \to 4 \to 2 \to 1$ has period 3 (`collatzIter 3 1 = 1`).
- `reachesOne_pow_two`: Complete inductive proof that **every power of two** $2^k$ reaches $1$ in exactly $k$ steps.
- `reachesOne_7` and `reachesOne_15`: Verified trajectory witnesses for $n = 7$ (16 steps) and $n = 15$ (17 steps).
