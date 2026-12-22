# The Cap Set Problem

| Field | Value |
| :--- | :--- |
| **Domain** | Additive Combinatorics |
| **Year Posed** | 1971 (Pellegrino / Meshulam / Erdős–Turán lineage) |
| **Mathematical Status** | **Proved** *(Ellenberg & Gijswijt, 2016)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` *(Complete Lean proof formalized by Dahmen, Hölzl, & Lewis)* |
| **Lean Module** | [`FormalMathArchive.Problems.CapSetProblem`](../../FormalMathArchive/Problems/CapSetProblem.lean) |

---

## 1. Statement of the Problem

A **cap set** in $\mathbb{F}_3^n$ is a subset $A \subseteq \mathbb{F}_3^n$ containing no three distinct elements forming a 3-term arithmetic progression (equivalently, no three distinct $x, y, z \in A$ with $x + y + z = 0$, i.e., no affine line in $\mathbb{F}_3^n$).

In the card game *SET*, each card corresponds to a point in $\mathbb{F}_3^4$, and a valid "set" is an affine line; thus a cap set is a collection of cards containing no *SET*.

> **Cap Set Theorem (Ellenberg–Gijswijt, 2016):** Every cap set $A \subseteq \mathbb{F}_3^n$ satisfies
> $$|A| \le 3 \cdot \left(\frac{3}{2^{2/3}} \cdots \right)^n \le 2.756^n.$$
> More precisely, $|A| \le 3 \cdot c^n$ where $c = \inf_{0 < x < 1} \frac{1 + x + x^2}{x^{2/3}} \approx 2.75510461 < 3$.

---

## 2. Historical Timeline

- **1971 — Giuseppe Pellegrino:** Determined the exact maximum cap set size in $\mathbb{F}_3^4$ is $20$ (the maximum number of *SET* cards with no set).
- **1995 — Roy Meshulam:** Used Fourier analysis on $\mathbb{F}_3^n$ to prove $|A| \le 2 \cdot 3^n / n$.
- **2012 — Michael Bateman & Nets Katz:** Improved the bound to $O(3^n / n^{1+\epsilon})$, a tour de force of additive combinatorics.
- **May 2016 — Ernie Croot, Vsevolod Lev, & Péter Pach:** Introduced a breakthrough polynomial method proving an exponential upper bound $4^{0.926 n}$ for 3-AP-free sets in $\mathbb{Z}_4^n$.
- **May 2016 — Jordan Ellenberg & Dion Gijswijt:** Within days, adapted the Croot–Lev–Pach polynomial method to $\mathbb{F}_3^n$, resolving the decades-old Cap Set Problem with $|A| \le 2.756^n$.
- **2016 — Terence Tao:** Reformulated the Ellenberg–Gijswijt proof cleanly via the **slice rank** of tensors.
- **2019 — Dahmen, Hölzl, & Lewis:** Completed a full formal verification of the Ellenberg–Gijswijt theorem in Lean.
- **2023–2026 — AI Lower-Bound Discoveries:** LLM-guided program search (FunSearch and successors) discovered record-breaking large cap sets in $\mathbb{F}_3^8$ (size $512$), reviving interest in the lower-bound constant (currently $> 2.2202^n$).

---

## 3. Complete Human-Readable Proof (Tao's Slice-Rank Formulation)

### Key Characterization in $\mathbb{F}_3^n$
In $\mathbb{F}_3$, $2 \equiv -1 \pmod 3$, so three elements $x, y, z \in \mathbb{F}_3^n$ satisfy $x + z = 2y$ if and only if $x + y + z = 0$. Therefore, $A \subseteq \mathbb{F}_3^n$ is a cap set if and only if for all $x, y, z \in A$:
$$x + y + z = 0 \iff x = y = z.$$

### Definition: Slice Rank
A function $T : A \times A \times A \to \mathbb{F}_3$ has **slice rank 1** if it can be written in one of the three factored forms:
$$f(x)g(y, z), \quad f(y)g(x, z), \quad \text{or} \quad f(z)g(x, y).$$
The **slice rank** $\operatorname{sr}(T)$ is the minimum number of slice-rank-1 functions whose sum is $T$.

### Lemma 1 (Diagonal Tensor Lemma)
If $T(x, y, z) = \mathbf{1}_{x = y = z}$ on $A^3$, then $\operatorname{sr}(T) = |A|$.
*(Proof sketch: Any decomposition into $r_1 + r_2 + r_3$ slices of the three types defines subspaces of functions on $A$; choosing a vector $v : A \to \mathbb{F}_3$ orthogonal to the $r_2 + r_3$ slices of types 2 and 3 with support size $\ge |A| - r_2 - r_3$ forces the contracted matrix $M(y, z) = \sum_x v(x) T(x, y, z) = \operatorname{diag}(v)$ to have rank $\le r_1$, hence $|A| - r_2 - r_3 \le r_1$, so $r_1 + r_2 + r_3 \ge |A|$.)*

### Lemma 2 (Polynomial Upper Bound on Slice Rank)
For any cap set $A \subseteq \mathbb{F}_3^n$, consider the polynomial over $\mathbb{F}_3$:
$$P(x, y, z) = \prod_{i=1}^n \left(1 - (x_i + y_i + z_i)^2\right).$$
Because $u^2 \in \{0, 1\}$ in $\mathbb{F}_3$, we have $1 - u^2 = 1$ if $u = 0$ and $0$ otherwise. Thus for $x, y, z \in A$:
$$P(x, y, z) = \mathbf{1}_{x + y + z = 0} = \mathbf{1}_{x = y = z}.$$
Now expand $P(x, y, z)$ as a sum of monomials of total degree $\le 2n$ in $(x, y, z)$ (reducing each variable's degree mod $3$ so every variable has degree $\le 2$). In every monomial $x^\alpha y^\beta z^\gamma$, since $|\alpha| + |\beta| + |\gamma| \le 2n$, at least one of $|\alpha|, |\beta|, |\gamma|$ is $\le \lfloor 2n / 3 \rfloor$. Grouping terms by that low-degree monomial shows:
$$\operatorname{sr}(P) \le 3 \cdot M_n,$$
where $M_n$ is the number of monomials in $n$ variables of individual degree $\le 2$ and total degree $\le 2n / 3$.

### Conclusion
Combining Lemma 1 and Lemma 2 gives $|A| = \operatorname{sr}(P) \le 3 \cdot M_n$. Applying the Chernoff / generating-function bound:
$$M_n \le \inf_{0 < t < 1} \frac{(1 + t + t^2)^n}{t^{2n/3}} = \left(\inf_{0 < t < 1} \frac{1 + t + t^2}{t^{2/3}}\right)^n \approx 2.755105^n,$$
completing the proof. $\blacksquare$

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/CapSetProblem.lean`](../../FormalMathArchive/Problems/CapSetProblem.lean).

Currently verified in CI (`zero sorry`):
- Concrete $\mathbb{F}_3$ arithmetic (`Z3`) and vector space `VecF3 n`.
- `is3AP_iff_sum_zero`: Machine-checked proof that three vectors in $\mathbb{F}_3^n$ satisfy $x + z = 2y$ iff $x + y + z = 0$.
- `capSet_subset`: Every subset of a cap set is a cap set.
- `dim1_cap_size_two`: Explicit cap set of size $2$ in $\mathbb{F}_3^1$ (`{0, 1}`), verified cap-free.
- `dim1_no_cap_size_three`: Machine-checked proof that all of $\mathbb{F}_3^1$ (size $3$) is **not** a cap set, establishing $\max |A| = 2$ for $n = 1$.
