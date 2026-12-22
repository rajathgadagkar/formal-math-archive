# Sendov's Conjecture

| Field | Value |
| :--- | :--- |
| **Domain** | Complex Analysis / Geometry of Polynomials |
| **Year Posed** | 1958 (Blagovest Sendov) |
| **Mathematical Status** | **Proved** *(Lech Mazur, 2026; Formalized in Lean 4, August 2026)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` *(External full Lean 4 proof verified Aug 2026)* |
| **Lean Module** | [`FormalMathArchive.Problems.SendovConjecture`](../../FormalMathArchive/Problems/SendovConjecture.lean) |

---

## 1. Statement of the Problem

Let $p(z) = \prod_{k=1}^n (z - r_k) \in \mathbb{C}[z]$ be a complex polynomial of degree $n \ge 2$ whose roots $r_1, \dots, r_n$ all lie in the closed unit disk $\overline{\mathbb{D}} = \{z \in \mathbb{C} : |z| \le 1\}$.

By the **Gauss–Lucas Theorem**, all critical points (roots of $p'(z)$) lie in the convex hull of $\{r_1, \dots, r_n\}$, and hence inside $\overline{\mathbb{D}}$.

> **Sendov's Conjecture:** For every root $r_k$ of $p$, there exists at least one critical point $c$ (with $p'(c) = 0$) such that
> $$|c - r_k| \le 1.$$

The bound $1$ is sharp: for $p(z) = z^n - 1$, all roots lie on the unit circle $|r_k| = 1$ while the sole critical point is $c = 0$, giving $|c - r_k| = 1$.

---

## 2. Historical Timeline

- **1958 — Blagovest Sendov:** Proposed the conjecture (long misattributed to Ilieff in early literature).
- **1969–2002 — Low-Degree Cases:** Proved incrementally for $n \le 5$ (Meir–Sharma 1969), $n = 6$ (Brown 1991), $n = 7$ (Borcea 1996), and $n = 8$ (Brown–Xiang 1999).
- **2020 — Terence Tao:** Proved Sendov's Conjecture for all **sufficiently large degrees** $n \ge n_0$ via compactness, potential theory, and logarithmic-derivative estimates.
- **2026 — Full Proof & Lean 4 Formalization:** Following Lech Mazur's complete resolution of Sendov's Conjecture (and Tao's expository digestion), an autonomous Lean 4 formalization package was completed in **August 2026**, verifying both Sendov's Conjecture and the strengthened Phelps–Rodriguez conjecture using only standard axioms.

---

## 3. Human-Readable Proof of the Base Case ($n = 2$)

For $n = 2$, write $p(z) = (z - r_1)(z - r_2)$ with $|r_1| \le 1$ and $|r_2| \le 1$. Differentiating gives:
$$p'(z) = 2z - (r_1 + r_2),$$
whose unique root is the midpoint $c = \frac{r_1 + r_2}{2}$. Then:
$$|c - r_1| = \left|\frac{r_2 - r_1}{2}\right| \le \frac{|r_2| + |r_1|}{2} \le \frac{1 + 1}{2} = 1,$$
and symmetrically $|c - r_2| \le 1$. $\blacksquare$

*(For general $n$, the proof combines extremal polynomial analysis on $\overline{\mathbb{D}}$, Schmeisser/Bojanov–Rahman–Szynal bounds on critical-point moduli, and refined logarithmic-derivative estimates.)*

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/SendovConjecture.lean`](../../FormalMathArchive/Problems/SendovConjecture.lean).

Currently verified in CI (no unproven placeholders):
- Exact 2D Gaussian-scaled point model (`DiskPoint`) with squared Euclidean norm `normSq` and squared distance `distSq`.
- `sendov_degree_two`: Complete machine-checked proof of the degree-$2$ Sendov inequality—for any two points in the closed disk of radius $R$, their midpoint lies within distance $R$ of both roots (verified via the exact parallelogram bound $(x_2 - x_1)^2 + (y_2 - y_1)^2 \le 4R^2$).
