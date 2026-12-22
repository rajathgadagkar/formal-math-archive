# The Erdős Unit Distance Problem

| Field | Value |
| :--- | :--- |
| **Domain** | Discrete Geometry / Algebraic Number Theory |
| **Year Posed** | 1946 (Paul Erdős) |
| **Mathematical Status** | **Disproved** *(May 2026)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` *(Full Lean 4 formalization underway)* |
| **Lean Module** | [`FormalMathArchive.Problems.ErdosUnitDistance`](../../FormalMathArchive/Problems/ErdosUnitDistance.lean) |
| **Artifacts** | [Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (Drive)](https://drive.google.com/file/d/1xpdFAB_vJ-UzIwexOJ59swIEWNb2IOl3/view) |

---

## 1. Statement of the Problem

Given a set $P$ of $n$ distinct points in the Euclidean plane $\mathbb{R}^2$, let $u(P)$ denote the number of unordered pairs $\{p, q\} \subset P$ at Euclidean distance $1$:

```math
u(P) = \bigl|\bigl\{\{p, q\} \subset P : \|p - q\|_2 = 1\bigr\}\bigr|.
```

Let $u(n) = \max_{|P| = n} u(P)$.

> **Erdős's Unit Distance Conjecture (1946):** Does $u(n)$ grow at most like the integer grid lower bound,
>
> ```math
> u(n) \le n^{1 + c / \log \log n}
> ```
> for some constant $c > 0$?

---

## 2. Historical Timeline

- **1946 — Paul Erdős:** Posed the problem, proved the lower bound $u(n) \ge n^{1 + c/\log\log n}$ using a scaled $\sqrt{n} \times \sqrt{n}$ integer lattice (counting representations as a sum of two squares), and proved $u(n) = O(n^{3/2})$.
- **1984 — Spencer, Szemerédi, & Trotter:** Proved the celebrated upper bound $u(n) = O(n^{4/3})$ via point–circle incidence bounds (later given a short crossing-number proof by Székely, 1997).
- **1984–2025 — Four-Decade Stalemate:** Neither the $n^{1 + c/\log\log n}$ lower bound nor the $O(n^{4/3})$ upper bound saw an asymptotic exponent improvement in the Euclidean plane.
- **May 2026 — Disproof of Erdős's Conjecture:** An AI-assisted mathematical breakthrough disproved Erdős's 80-year-old conjecture by constructing planar point sets achieving $u(n) \ge n^{1 + \delta}$ for an explicit $\delta > 0$. The construction leverages **infinite unramified towers of totally real number fields** and **Golod–Shafarevich theory** to embed high-degree algebraic unit configurations into $\mathbb{R}^2$ with far more unit-distance incidences than any integer lattice.

---

## 3. Intuition & Proof Overview

### Why Lattices Hit a Ceiling
In a scaled integer grid $\frac{1}{\sqrt{r}}\mathbb{Z}^2$, the number of lattice points at distance $1$ from the origin equals the number of representations $r = a^2 + b^2$. By classical divisor bounds, the maximum number of such representations is $\exp(O(\log r / \log\log r))$, which yields $n^{1 + c/\log\log n}$ total unit distances.

### Breaking the Lattice Barrier (2026)
To exceed $n^{1 + o(1)}$, a point set must exploit multiplicative structures richer than $\mathbb{Z}[i]$:
1. Construct an infinite unramified tower of totally real number fields $K_0 \subset K_1 \subset K_2 \subset \cdots$ using **Golod–Shafarevich** $p$-class field tower criteria.
2. Control the root discriminant across the tower so that unit vectors in the Minkowski/real embeddings remain densely packed without collapsing.
3. Project carefully chosen algebraic sums of unit vectors into $\mathbb{R}^2$, yielding $n$ distinct planar points with $\Omega(n^{1+\delta})$ unit-distance pairs.

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/ErdosUnitDistance.lean`](../../FormalMathArchive/Problems/ErdosUnitDistance.lean).

Currently verified in CI (no unproven placeholders):
- Formal model of finite unit-distance graphs (`UnitDistGraph`) with symmetry and irreflexivity axioms.
- `triangle_has_three_unit_edges`: Verified 3-point unit-distance configuration ($K_3$, the equilateral triangle) achieving the maximum $3$ unit-distance pairs on $3$ points.
- `unitDist_symmetric` and `unitDist_irrefl`: Structural lemmas for unit-distance relations.
