# The Jacobian Conjecture

| Field | Value |
| :--- | :--- |
| **Domain** | Algebra & Algebraic Geometry |
| **Year Posed** | 1939 (Ott-Heinrich Keller) |
| **Mathematical Status** | **Partially Resolved** *(Disproved for $n \ge 3$ in July 2026; Planar $n = 2$ Open)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` |
| **Lean Module** | [`FormalMathArchive.Problems.JacobianConjecture`](../../FormalMathArchive/Problems/JacobianConjecture.lean) |
| **Artifacts** | [Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (Drive)](https://drive.google.com/file/d/1v0_ZA9ERfjWgDUlYi9J9YH02Mvub4RzM/view) |

---

## 1. Statement of the Problem

Let $k$ be a field of characteristic $0$ (typically $k = \mathbb{C}$), and let $F = (F_1, \dots, F_n) : k^n \to k^n$ be a polynomial map with Jacobian matrix $J(F) = \left(\frac{\partial F_i}{\partial x_j}\right)$.

> **Jacobian Conjecture ($\mathrm{JC}_n$):** If $\det J(F) \in k^\times$ is a non-zero constant, must $F$ admit a polynomial inverse?

---

## 2. Historical Timeline

- **1939 — Ott-Heinrich Keller:** Posed the conjecture.
- **1980 — Stuart Sui-Sheng Wang:** Proved $\mathrm{JC}_n$ for all quadratic polynomial maps ($\deg F \le 2$) in every dimension $n$.
- **1982 — Bass, Connell, & Wright (and Yagzhev):** Proved the cubic-homogeneous reduction.
- **1994 — Pinchuk:** Disproved the real strong Jacobian conjecture in $\mathbb{R}^2$.
- **July 2026 — Disproof for $n \ge 3$:** Levent Alpöge (with Claude Fable 5) constructed explicit CAS-verified polynomial counterexamples in $\mathbb{C}^3$, refuting $\mathrm{JC}_n$ for all $n \ge 3$. The planar case ($n = 2$) remains open.

---

## 3. Complete Human-Readable Proofs of Core Results

### Theorem 1: Easy Direction (Chain Rule)
If $F$ has a polynomial inverse $G$ ($G \circ F = \mathrm{id}$), then by the chain rule $J(G)(F(x)) \cdot J(F)(x) = I_n$, hence $\det J(G)(F(x)) \cdot \det J(F)(x) = 1$ in $k[x_1, \dots, x_n]$. Since the only units of a polynomial ring over a field are nonzero constants, $\det J(F) \in k^\times$. $\blacksquare$

### Theorem 2: Complete Proof of the $n = 1$ Case ($\mathrm{char} k = 0$)
Let $f(x) = \sum_{i=0}^d c_i x^i \in k[x]$ satisfy $f'(x) = c \in k^\times$. Then $f'(x) = \sum_{i=1}^d i c_i x^{i-1} = c$, so $i c_i = 0$ for every $i \ge 2$. Since $\mathrm{char} k = 0$, $i \neq 0$ in $k$, forcing $c_i = 0$ for all $i \ge 2$ and $c_1 = c \neq 0$. Thus $f(x) = c_1 x + c_0$, which has the explicit polynomial inverse $g(y) = c_1^{-1}(y - c_0)$. $\blacksquare$

### Theorem 3: Complete Proof of Wang's Quadratic Theorem (1980)
> **Theorem (Wang, 1980):** Over $\mathbb{C}$, every polynomial map $F : \mathbb{C}^n \to \mathbb{C}^n$ of degree $\le 2$ with $\det J(F) \in \mathbb{C}^\times$ is invertible (with a polynomial inverse).

**Proof:**
By the **Białynicki-Birula–Rosenlicht Theorem** (1962), any injective polynomial map $F : \mathbb{C}^n \to \mathbb{C}^n$ is automatically a polynomial automorphism. Thus it suffices to prove $F$ is **injective**.

Suppose for contradiction that $F(a) = F(b)$ for two distinct points $a \neq b \in \mathbb{C}^n$. Write $v = b - a \neq 0$, and consider the univariate quadratic map along the line through $a$ and $b$:

```math
g(t) := F(a + tv) - F(a) \quad (t \in \mathbb{C}).
```

Because $\deg F \le 2$, Taylor's formula around $t = 0$ terminates at degree $2$:

```math
g(t) = t \cdot J(F)(a) v + t^2 \cdot q,
```

for some constant vector $q \in \mathbb{C}^n$. Differentiating gives:

```math
g'(t) = J(F)(a + tv) v = J(F)(a) v + 2t \cdot q.
```

Now use $F(b) = F(a)$, i.e., $g(1) = 0$:

```math
0 = g(1) = J(F)(a) v + q \implies q = -J(F)(a) v.
```

Evaluating $g'(t)$ at $t = \frac{1}{2}$ yields:

```math
J(F)\!\left(a + \frac{1}{2}v\right) v = g'\!\left(\frac{1}{2}\right) = J(F)(a) v + 2 \cdot \frac{1}{2} \cdot \bigl(-J(F)(a) v\bigr) = 0.
```

Since $v \neq 0$, the matrix $J(F)\!\left(a + \frac{1}{2}v\right)$ has a nonzero kernel, contradicting $\det J(F) \in \mathbb{C}^\times$! Therefore $F$ is injective, and hence a polynomial automorphism. $\blacksquare$

### Theorem 4: Dimension Lifting of the July 2026 $\mathbb{C}^3$ Counterexamples
Given any non-bijective polynomial map $F : \mathbb{C}^3 \to \mathbb{C}^3$ with $\det J(F) = 1$, for every $n \ge 3$ the lifted map

```math
\widetilde{F}(x_1, x_2, x_3, x_4, \dots, x_n) = \bigl(F(x_1, x_2, x_3), x_4, \dots, x_n\bigr)
```

has block-diagonal Jacobian $\mathrm{diag}(J(F), I_{n-3})$, so $\det J(\widetilde{F}) = \det J(F) = 1$, while $\widetilde{F}$ fails to be bijective (verified formally in `dimension_lifting_counterexample`). Hence $\mathrm{JC}_n$ is false for all $n \ge 3$. $\blacksquare$

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/JacobianConjecture.lean`](../../FormalMathArchive/Problems/JacobianConjecture.lean).

Currently verified in CI (no unproven placeholders):
- `det_invertible_of_polyAutomorphism`, `polyAutomorphism_comp`, `dimension_lifting_counterexample`.
