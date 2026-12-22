# The Jacobian Conjecture

| Field | Value |
| :--- | :--- |
| **Domain** | Algebraic Geometry / Commutative Algebra |
| **Year Posed** | 1939 (Ott-Heinrich Keller) |
| **Mathematical Status** | **Partially Resolved** *(Disproved for $n \ge 3$ in July 2026; Planar $n = 2$ Open)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` |
| **Lean Module** | [`FormalMathArchive.Problems.JacobianConjecture`](../../FormalMathArchive/Problems/JacobianConjecture.lean) |

---

## 1. Statement of the Problem

Let $k$ be a field of characteristic $0$ (typically $k = \mathbb{C}$), and let $F = (F_1, \dots, F_n) : k^n \to k^n$ be a polynomial map where each $F_i \in k[x_1, \dots, x_n]$. Its **Jacobian matrix** is

$$J(F) = \left( \frac{\partial F_i}{\partial x_j} \right)_{1 \le i, j \le n}.$$

By the chain rule, if $F$ has a polynomial inverse $G : k^n \to k^n$ (so $G \circ F = \mathrm{id}$), then $\det J(G)(F(x)) \cdot \det J(F)(x) = 1$, forcing $\det J(F) \in k^\times$ to be a non-zero constant.

> **Jacobian Conjecture ($\mathrm{JC}_n$):** Conversely, if $\det J(F) \in k^\times$ is a non-zero constant, must $F$ admit a polynomial inverse?

*(In characteristic $p > 0$, the conjecture is easily false: $F(x) = x + x^p$ has $F'(x) = 1$ yet is not invertible.)*

---

## 2. Historical Timeline

- **1939 — Ott-Heinrich Keller:** Formulated the conjecture for integer-coefficient polynomial maps with $\det J(F) = 1$.
- **1955–1973 — Numerous False Proofs:** The problem became infamous for subtle flaws in published proofs.
- **1980 — Stuart Sui-Sheng Wang:** Proved the conjecture for all quadratic polynomial maps ($\deg F \le 2$) in every dimension $n$.
- **1982 — Bass, Connell, & Wright (and Yagzhev):** Proved the **Cubic-Homogeneous Reduction**: if $\mathrm{JC}_n$ holds for all $n$ for maps of the form $F(x) = x + H(x)$ where $H$ is homogeneous of degree $3$ (and $J(H)$ is nilpotent), then $\mathrm{JC}_n$ holds in full generality.
- **1994 — Pinchuk:** Disproved the *real* strong Jacobian conjecture (where $\det J(F)(x) \neq 0$ for all $x \in \mathbb{R}^n$, not necessarily constant) in $\mathbb{R}^2$.
- **1998 — Stephen Smale:** Included the Jacobian Conjecture as Problem #16 on his list of mathematical problems for the 21st century.
- **July 2026 — Disproof for All Dimensions $n \ge 3$:** Levent Alpöge, using Anthropic's AI model *Claude Fable 5*, constructed explicit polynomial counterexamples in $\mathbb{C}^3$ with constant non-zero Jacobian determinant that fail to be bijective (and therefore have no polynomial inverse). Because counterexamples lift trivially from dimension $3$ to any $n \ge 3$ via $(F(x_1, x_2, x_3), x_4, \dots, x_n)$, the general Jacobian Conjecture is **false** for all $n \ge 3$. The counterexamples were rapidly verified by standard computer algebra systems.
- **Current Status:** Disproved for $n \ge 3$; the **planar Jacobian Conjecture ($n = 2$)** remains an isolated open problem.

---

## 3. Human-Readable Explanation & Structural Results

### The Easy Direction (Chain Rule)
If $F$ is a polynomial automorphism with polynomial inverse $G$, then differentiating $G(F(x)) = x$ yields:
$$J(G)(F(x)) \cdot J(F)(x) = I_n \implies \det J(G)(F(x)) \cdot \det J(F)(x) = 1.$$
Since both determinants are polynomials in $k[x_1, \dots, x_n]$ whose product is $1$, both must be units in $k[x_1, \dots, x_n]$, i.e., non-zero constants in $k^\times$.

### The $n = 1$ Case (True)
Over any field of characteristic $0$, a univariate polynomial $f(x) = \sum_{i=0}^d c_i x^i$ has constant non-zero derivative $f'(x) = c_1 \neq 0$ if and only if $d = 1$ (since $i \cdot c_i = 0 \implies c_i = 0$ for all $i \ge 2$). Hence $f(x) = c_1 x + c_0$, which has the explicit polynomial inverse $g(y) = c_1^{-1}(y - c_0)$.

### Why $n \ge 3$ Counterexamples Lift Automatically
If $F : \mathbb{C}^3 \to \mathbb{C}^3$ has $\det J(F) = 1$ and is not invertible, then for any $n > 3$, the map
$$\widetilde{F}(x_1, x_2, x_3, x_4, \dots, x_n) = (F(x_1, x_2, x_3), x_4, \dots, x_n)$$
has block-diagonal Jacobian $\operatorname{diag}(J(F), I_{n-3})$, so $\det J(\widetilde{F}) = \det J(F) = 1$, yet $\widetilde{F}$ cannot be invertible (its restriction to the first three coordinates is $F$).

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/JacobianConjecture.lean`](../../FormalMathArchive/Problems/JacobianConjecture.lean).

Currently verified in CI (`zero sorry`):
- Abstract framework for polynomial endomorphisms with Jacobian determinant obeying the chain rule (`DiffMapSystem`).
- `det_invertible_of_polyAutomorphism`: Machine-checked proof of the easy direction (every invertible polynomial map has invertible Jacobian determinant).
- `polyAutomorphism_comp`: Closure of polynomial automorphisms under composition.
- `dimension_lifting_counterexample`: Formal proof that a counterexample in dimension $m$ yields a counterexample in any higher dimension $m + k$ via product extension with the identity.

---

## 5. External Artifacts

| Artifact | Location | SHA-256 | Status |
| :--- | :--- | :--- | :--- |
| Explicit $\mathbb{C}^3$ counterexample polynomial coefficients & CAS check | Google Drive Archive *(pending upload)* | `TBD` | Planned |
