# The Köthe Conjecture

| Field | Value |
| :--- | :--- |
| **Domain** | Noncommutative Ring Theory / Algebra |
| **Year Posed** | 1930 (Gottfried Köthe) |
| **Mathematical Status** | **Open** |
| **Repo Lean 4 Status** | `Statement & Lemmas` |
| **Lean Module** | [`FormalMathArchive.Problems.KotheConjecture`](../../FormalMathArchive/Problems/KotheConjecture.lean) |
| **Artifacts** | [Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (Drive)](https://drive.google.com/file/d/1DAAZwbil5zO-i93YYj3KTu6UMHx1CKsJ/view) |

---

## 1. Statement of the Problem

Let $R$ be an associative ring (not necessarily commutative or unital). An element $x \in R$ is **nilpotent** if $x^k = 0$ for some $k \ge 1$. A left/right/two-sided ideal $I \subseteq R$ is **nil** if every element of $I$ is nilpotent.

> **Köthe's Conjecture (1930):** If an associative ring $R$ has no nonzero nil two-sided ideals, then $R$ has no nonzero nil one-sided ideals.
>
> **Equivalent Formulation:** In any associative ring $R$, the sum $I + J$ of two nil left ideals $I$ and $J$ is again a nil left ideal.

---

## 2. Historical Timeline

- **1930 — Gottfried Köthe:** Formulated the conjecture while studying the upper nil radical $\mathrm{Nil}^*(R)$.
- **1964 — Golod & Shafarevich:** Constructed finitely generated nil rings that are not nilpotent, showing the subtle gulf between nil and nilpotent ideals.
- **1972 — Jan Krempa:** Proved that Köthe's Conjecture is equivalent to: *for every nil ring $R$, the matrix ring $M_2(R)$ is nil* (and also equivalent to: *for every nil ring $R$, the polynomial ring $R[x]$ is Jacobson radical*).
- **2001 — Smoktunowicz:** Resolved related radical questions (constructing a nil ring $R$ such that $R[x]$ is not nil), narrowing the structural landscape around Köthe's Conjecture.
- **Current Status:** Remains **open** in full generality (known to hold for commutative rings, Noetherian rings, PI-rings, and algebras over uncountable fields via Amitsur's theorem).

---

## 3. Why It Holds Immediately for Commutative Rings (Verified in This Repo)

If $R$ is commutative and $a^m = 0$, $b^n = 0$, then in $(a + b)^{m + n - 1}$ every binomial term $a^i b^j$ has $i + j = m + n - 1$, forcing either $i \ge m$ (so $a^i = 0$) or $j \ge n$ (so $b^j = 0$). Hence $(a + b)^{m + n - 1} = 0$, so the sum of any two nil ideals in a commutative ring is nil. The entire difficulty of Köthe's Conjecture lies in **noncommutativity**!

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/KotheConjecture.lean`](../../FormalMathArchive/Problems/KotheConjecture.lean).

Currently verified in CI (no unproven placeholders):
- Abstract associative ring structure (`AssocRing`), `IsNilpotent`, `IsLeftIdeal`, `IsTwoSidedIdeal`, `IsNilIdeal`, and `KotheConjecture`.
- `nilpotent_zero`: $0$ is nilpotent in every associative ring.
- `commutative_leftIdeal_is_twoSided`: In any commutative ring, every left ideal is automatically two-sided, immediately proving Köthe's Conjecture for commutative rings (`kothe_for_commutative`).
