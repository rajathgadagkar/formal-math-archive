# Proof Exposition — The Erdős Unit Distance Problem

**Statement (Erdős, 1946):** Conjectured $u(n) \le n^{1 + c/\log\log n}$ unit-distance pairs among $n$ planar points. **Disproved in May 2026.**

## 1. Complete Proof of Erdős's $O(n^{3/2})$ Upper Bound

The unit-distance graph $G$ of $n$ points in $\mathbb{R}^2$ contains no $K_{2, 3}$, because two distinct unit circles intersect in at most $2$ points. Counting cherries (paths of length $2$) centered at each vertex gives

```math
\sum_{v \in V} \binom{\deg(v)}{2} \le 2 \binom{n}{2} < n^2.
```

By Cauchy–Schwarz, $\frac{(2|E|)^2}{2n} - |E| \le n^2$, yielding $|E| = O(n^{3/2})$. (Spencer–Szemerédi–Trotter 1984 / Székely 1997 refined this to $O(n^{4/3})$ via the crossing-number lemma.) $\blacksquare$

## 2. May 2026 Disproof Overview

In May 2026, Erdős's conjecture was disproved by constructing planar point sets with $u(n) \ge n^{1 + \delta}$ ($\delta > 0$) via **infinite unramified towers of totally real number fields** (Golod–Shafarevich theory), embedding dense algebraic unit-vector sums into $\mathbb{R}^2$.
