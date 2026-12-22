# Borsuk's Conjecture

| Field | Value |
| :--- | :--- |
| **Domain** | Discrete & Convex Geometry |
| **Year Posed** | 1933 (Karol Borsuk) |
| **Mathematical Status** | **Disproved** *($d \ge 64$, 1993–2013; Discrete Conj. 3 refuted in Lean 4, Mid-2026; $d = 4$ Open)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` *(External Lean 4 refutation of Discrete Conj. 3 verified 2026)* |
| **Lean Module** | [`FormalMathArchive.Problems.BorsukConjecture`](../../FormalMathArchive/Problems/BorsukConjecture.lean) |

---

## 1. Statement of the Problem

Let $X \subset \mathbb{R}^d$ be a bounded set of diameter $\operatorname{diam}(X) = \sup_{x, y \in X} \|x - y\|_2 > 0$. Let $f(d)$ be the smallest integer $m$ such that every bounded set $X \subset \mathbb{R}^d$ can be partitioned into $m$ subsets each of strictly smaller diameter than $X$.

> **Borsuk's Conjecture (1933):** Is $f(d) = d + 1$ for every dimension $d \ge 1$?

Since a regular $d$-simplex in $\mathbb{R}^d$ has $d + 1$ vertices all at mutual distance $1$, any partition into smaller-diameter pieces puts at most one vertex in each piece, so $f(d) \ge d + 1$ trivially.

---

## 2. Historical Timeline

- **1933 — Karol Borsuk:** Proved the $d$-dimensional ball requires $d + 1$ pieces (via the Borsuk–Ulam theorem) and asked whether $d + 1$ pieces always suffice.
- **1946–1955 — Low Dimensions ($d = 2, 3$):** Proved true for $d = 2$ (Borsuk / Hadwiger) and $d = 3$ (Perkal 1947; Eggleston 1955).
- **1993 — Jeff Kahn & Gil Kalai:** Sensational **disproof**! Using the Frankl–Wilson intersection theorem on $\{0, 1\}$-vectors, they proved $f(d) > (1.2)^{\sqrt{d}}$, disproving Borsuk's conjecture for all $d \ge 2015$ (and $d = 1325$).
- **2013–2014 — Andriy Bondarenko & Thomas Jenrich:** Using strongly regular graphs and Leech-lattice constructions, pushed the counterexample dimension all the way down to **$d = 64$**.
- **Mid-2026 — Discrete Borsuk Conjecture 3 Refuted in Lean 4:** A counterexample refuting Conjecture 3 on discrete Borsuk numbers (Brose, De Loera, López-Campos, & Torres, concerning cube characterizations for lattice sets attaining the $2^d$ bound) was fully formalized and kernel-checked in Lean 4.
- **Current Open Frontier:** Exact status for $4 \le d \le 63$—in particular **$d = 4$**—remains open.

---

## 3. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/BorsukConjecture.lean`](../../FormalMathArchive/Problems/BorsukConjecture.lean).

Currently verified in CI (no unproven placeholders):
- Exact 1D interval partition model proving **$f(1) = 2$** (`borsuk_dim_one`): any bounded subset of an integer interval $[a, b]$ with $b - a \ge 2$ splits into two pieces of strictly smaller diameter.
- `simplex_lower_bound`: Formal pigeonhole proof that a $(d + 1)$-point equidistant set (a regular $d$-simplex) cannot be partitioned into $d$ pieces without placing two equidistant vertices in the same piece.
