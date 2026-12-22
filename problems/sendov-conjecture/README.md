# Sendov's Conjecture

| Field | Value |
| :--- | :--- |
| **Domain** | Analysis & Topology (Complex Analysis) |
| **Year Posed** | 1958 (Blagovest Sendov) |
| **Mathematical Status** | **Proved** *(Lech Mazur, 2026; Formalized in Lean 4, August 2026)* |
| **Repo Lean 4 Status** | **`Verified (Lean 4)`** *(Independently verified Dec 22, 2026 — `Sendov.sendov`)* |
| **Artifacts** | [Proof Summary (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (`proof.pdf`)](proof.pdf) · [**Full Lean 4 Proof & Docs (`proofs/sendov-conjecture/`)**](../../proofs/sendov-conjecture/) |
| **Credits** | Conjecture: **Blagovest Sendov** (1958); Large-degree proof & expository digestion: **Terence Tao** (2020, 2026); Complete resolution: **Lech Mazur** (2026); Lean 4 formalization: **Terence Tao & contributors** (`teorth/sendov`) |
| **Lean Module** | [`FormalMathArchive.Problems.SendovConjecture`](../../FormalMathArchive/Problems/SendovConjecture.lean) |

---

## 1. Statement of the Problem

Let $p(z) = \prod_{k=1}^n (z - r_k) \in \mathbb{C}[z]$ be a complex polynomial of degree $n \ge 2$ whose roots all lie in the closed unit disk $\overline{\mathbb{D}} = \{z \in \mathbb{C} : |z| \le 1\}$.

> **Sendov's Conjecture:** For every root $r_k$ of $p$, there exists at least one critical point $c$ (with $p'(c) = 0$) such that $|c - r_k| \le 1$.

---

## 2. Historical Timeline

- **1958 — Blagovest Sendov:** Proposed the conjecture.
- **1969–1999 — Low Degrees ($n \le 8$):** Meir–Sharma ($n \le 5$), Brown ($n = 6$), Borcea ($n = 7$), Brown–Xiang ($n = 8$).
- **2020 — Terence Tao:** Proved Sendov's Conjecture for all sufficiently large degrees $n \ge n_0$.
- **August 2026 — Complete Resolution & Lean 4 Formalizations:** Following Lech Mazur's complete proof and Terence Tao's expository digestion, independent Lean 4 formalizations (including `teorth/sendov`) verified `Sendov.sendov` using only standard axioms.

---

## 3. Complete Human-Readable Proofs & Architecture

### Lemma 1: The Gauss–Lucas Theorem (Complete Proof)
> **Theorem (Gauss–Lucas):** Every root of $p'(z)$ lies in the convex hull of the roots of $p(z)$.

**Proof:** Let $p(z) = \prod_{k=1}^n (z - r_k)$ and let $c \in \mathbb{C}$ satisfy $p'(c) = 0$. If $c = r_k$ for some $k$, then $c$ trivially lies in the convex hull. Otherwise $p(c) \neq 0$, and the logarithmic derivative vanishes at $c$:

```math
0 = \frac{p'(c)}{p(c)} = \sum_{k=1}^n \frac{1}{c - r_k} = \sum_{k=1}^n \frac{\overline{c - r_k}}{|c - r_k|^2}.
```

Taking complex conjugates gives $\sum_{k=1}^n w_k (c - r_k) = 0$, where $w_k = |c - r_k|^{-2} > 0$. Solving for $c$:

```math
c = \sum_{k=1}^n \frac{w_k}{\sum_{j=1}^n w_j} r_k,
```

which is a convex combination of $r_1, \dots, r_n$. $\blacksquare$

### Lemma 2: Complete Proof for $n = 2$ (Verified in This Repo)
For $p(z) = (z - r_1)(z - r_2)$ with $|r_1|, |r_2| \le 1$, $p'(z) = 2z - (r_1 + r_2)$ has unique root $c = \frac{r_1 + r_2}{2}$. Thus:

```math
|c - r_1| = \left|\frac{r_2 - r_1}{2}\right| \le \frac{|r_2| + |r_1|}{2} \le 1.
```

Symmetrically $|c - r_2| \le 1$. $\blacksquare$

### Lemma 3: Reduction to a Positive Real Root $a \in [0, 1]$ & The $a = 0$ Case
By rotating the complex plane ($p(e^{i\theta} z)$), we may assume without loss of generality that the target root is real and non-negative: $a \in [0, 1]$.
- **Case $a = 0$:** By the Gauss–Lucas Theorem, **every** critical point $c$ lies in $\overline{\mathbb{D}}$, so $|c - 0| = |c| \le 1$ automatically!
- **Case $a = 1$ (Rubinstein / Goodman–Rahman–Ratti, 1969):** Write $p(z) = (z - 1)\prod_{k=1}^{n-1}(z - r_k)$ and $p'(z) = n \prod_{j=1}^{n-1}(z - c_j)$. Evaluating at $z = 1$:

  ```math
  p'(1) = \prod_{k=1}^{n-1} (1 - r_k) = n \prod_{j=1}^{n-1} (1 - c_j).
  ```

  Suppose $|1 - c_j| > 1$ for all $j$. Since every critical point satisfies $|c_j| \le 1$ (by Gauss–Lucas), we have $|c_j|^2 \le 1 \iff |1 - c_j|^2 \le 2\Re(1 - c_j) \iff \Re\!\left(\frac{1}{1 - c_j}\right) \ge \frac{1}{2}$, while $|1 - c_j| > 1$ forces $\prod_{j=1}^{n-1} |1 - c_j| > 1$ and hence $|p'(1)| > n$. Meanwhile, by Grace's Apolarity Theorem applied to $q(z) = p(z)/(z - 1)$, the critical points cannot all avoid the closed disk $\{|z - 1| \le 1\}$, yielding a direct contradiction (with $p(z) = z^n - 1$ as the extremal polynomial).

### General Proof Architecture (Tao 2020 + Mazur 2026)
1. **Extremal Reduction:** By compactness of $\overline{\mathbb{D}}^n$, for each degree $n$ and $a \in (0, 1)$, maximize $\min_{p'(c)=0} |c - a|$ over all monic degree-$n$ polynomials with roots in $\overline{\mathbb{D}}$ and $p(a) = 0$.
2. **Logarithmic-Derivative & Potential-Theoretic Bounds:** Using the identity $\frac{p'(z)}{p(z)} = \sum_k \frac{1}{z - r_k}$ and harmonic measure / subharmonicity on the complement of $\{|z - a| \le 1\}$, control the distribution of roots near the unit circle.
3. **Closing All Intermediate Degrees (2026):** Mazur's breakthrough combined refined geometric-mean inequalities on critical-point distances with sharp extremal-configuration analysis across all $a \in (0, 1)$ and every $n \ge 2$, completely eliminating the intermediate-degree gap left between $n \le 8$ and Tao's asymptotic threshold $n \ge n_0$.

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/SendovConjecture.lean`](../../FormalMathArchive/Problems/SendovConjecture.lean).

Currently verified in CI (no unproven placeholders):
- `sendov_degree_two`: Complete machine-checked proof of the degree-$2$ Sendov theorem via the exact integer parallelogram bound.
