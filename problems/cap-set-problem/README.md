# The Cap Set Problem

| Field | Value |
| :--- | :--- |
| **Domain** | Combinatorics & Discrete Geometry (Additive Combinatorics) |
| **Year Posed** | 1971 (Pellegrino / Meshulam / Erdős–Turán lineage) |
| **Mathematical Status** | **Proved** *(Ellenberg & Gijswijt, 2016)* |
| **Repo Lean 4 Status** | **`Verified (Lean 4)`** *(Independently verified Dec 22, 2026)* |
| **Artifacts** | [Full Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (`proof.pdf`)](proof.pdf) · [**Full Lean 4 Proof (`proofs/cap-set-problem/`)**](../../proofs/cap-set-problem/) |
| **Credits** | Mathematical proof: **Jordan Ellenberg & Dion Gijswijt** (2016), building on **Croot–Lev–Pach** (2016) & **Terence Tao** (slice rank); Zero-dependency Lean 4 formalization: **Richord Li** (`fields-capset-lean4`); Original Lean 3 formalization: **Dahmen, Hölzl, & Lewis** (2019) |
| **Lean Module** | [`FormalMathArchive.Problems.CapSetProblem`](../../FormalMathArchive/Problems/CapSetProblem.lean) |

---

## 1. Statement of the Problem

A **cap set** in $\mathbb{F}_3^n$ is a subset $A \subseteq \mathbb{F}_3^n$ containing no three distinct elements forming a 3-term arithmetic progression (equivalently, no three distinct $x, y, z \in A$ with $x + y + z = 0$, i.e., no affine line in $\mathbb{F}_3^n$).

> **Cap Set Theorem (Ellenberg–Gijswijt, 2016):** Every cap set $A \subseteq \mathbb{F}_3^n$ satisfies
>
> ```math
> |A| \le 3 \cdot c^n, \qquad c = \inf_{0 < t < 1} \frac{1 + t + t^2}{t^{2/3}} = \frac{3}{8^{1/3}} \left(\text{at } t = \frac{\sqrt{33} - 1}{8}\right) \approx 2.75510461 < 3.
> ```

---

## 2. Historical Timeline

- **1971 — Giuseppe Pellegrino:** Determined that the maximum cap set size in $\mathbb{F}_3^4$ is $20$.
- **1995 — Roy Meshulam:** Used Fourier analysis on $\mathbb{F}_3^n$ to prove $|A| \le 2 \cdot 3^n / n$.
- **2012 — Michael Bateman & Nets Katz:** Improved the upper bound to $O(3^n / n^{1+\epsilon})$.
- **May 2016 — Ernie Croot, Vsevolod Lev, & Péter Pach:** Introduced the polynomial method over $\mathbb{Z}_4^n$, proving an exponential upper bound $4^{0.926n}$.
- **May 2016 — Jordan Ellenberg & Dion Gijswijt:** Adapted the Croot–Lev–Pach polynomial method to $\mathbb{F}_3^n$, proving $|A| \le 3 \cdot (2.7552)^n$.
- **2016 — Terence Tao:** Recast the proof cleanly using the **slice rank** of 3-tensors.
- **2019–2026 — Formal Verification & Lower Bounds:** Formally verified in Lean (Dahmen–Hölzl–Lewis, 2019) and ported to zero-dependency Lean 4 (`fields-capset-lean4`); AI-guided search (FunSearch and successors) discovered record cap sets in $\mathbb{F}_3^8$ (size $512$), pushing the asymptotic lower bound above $2.2202^n$.

---

## 3. Complete Human-Readable Proof (Ellenberg–Gijswijt / Tao Slice-Rank Method)

### Step 1: Equivalence of 3-APs and $x + y + z = 0$ in $\mathbb{F}_3^n$
In $\mathbb{F}_3$, $2 \equiv -1 \pmod 3$. Thus three points $x, y, z \in \mathbb{F}_3^n$ satisfy the arithmetic progression equation $x + z = 2y$ if and only if $x + y + z = 0$. Moreover, if $x + y + z = 0$ and any two of $x, y, z$ are equal (say $x = y$), then $2x + z = 0 \implies z = -2x = x$, so all three are equal. Therefore:
> $A \subseteq \mathbb{F}_3^n$ is a cap set if and only if for all $x, y, z \in A$,
>
> ```math
> x + y + z = 0 \iff x = y = z.
> ```

### Step 2: Slice Rank of a 3-Tensor
Let $\mathbb{F}$ be a field and $A$ a finite set. A function $T : A \times A \times A \to \mathbb{F}$ has **slice rank $1$** if it is nonzero and can be written in one of the three factored forms:

```math
f(x)g(y, z), \qquad f(y)g(x, z), \qquad \text{or} \qquad f(z)g(x, y).
```

The **slice rank** $\mathrm{sr}(T)$ is the minimum integer $r \ge 0$ such that $T$ is a sum of $r$ slice-rank-$1$ functions.

### Step 3: Diagonal Tensor Lemma
> **Lemma 1:** Let $\delta : A^3 \to \mathbb{F}$ be the diagonal tensor $\delta(x, y, z) = 1$ if $x = y = z$, and $0$ otherwise. Then $\mathrm{sr}(\delta) = |A|$.

**Proof:**
The upper bound $\mathrm{sr}(\delta) \le |A|$ is immediate: $\delta(x, y, z) = \sum_{a \in A} \mathbf{1}_{x=a} \cdot \mathbf{1}_{y=z=a}$.

For the lower bound, suppose $\delta$ is a sum of $r = r_1 + r_2 + r_3$ slices:

```math
\delta(x, y, z) = \sum_{i=1}^{r_1} f_i(x) g_i(y, z) + \sum_{j=1}^{r_2} h_j(y) p_j(x, z) + \sum_{k=1}^{r_3} q_k(z) s_k(x, y).
```

Consider the vector space $V = \mathbb{F}^A$ of all functions $v : A \to \mathbb{F}$ ($\dim V = |A|$). Let $W \subseteq V$ be the subspace of functions $v : A \to \mathbb{F}$ satisfying the $r_1$ linear equations

```math
\sum_{x \in A} v(x) f_i(x) = 0 \quad \text{for all } i = 1, \dots, r_1.
```

Then $\dim W \ge |A| - r_1$. Any subspace $W \subseteq \mathbb{F}^A$ of dimension $d = \dim W$ contains a vector $v \in W$ with $|\mathrm{supp}(v)| \ge d$ (by Gaussian elimination / row-echelon form on a $d \times |A|$ basis matrix, taking a linear combination of the $d$ pivot rows that is nonzero on all $d$ pivot coordinates).

Choose such a $v \in W$ with $|\mathrm{supp}(v)| \ge |A| - r_1$, and contract the first coordinate of $\delta$ against $v$ to form the $|A| \times |A|$ matrix $M$:

```math
M(y, z) := \sum_{x \in A} v(x) \delta(x, y, z) = \begin{cases} v(y) & \text{if } y = z, \\ 0 & \text{if } y \neq z. \end{cases}
```

On the one hand, $M$ is a diagonal matrix with $|\mathrm{supp}(v)|$ nonzero diagonal entries, so:

```math
\mathrm{rank}(M) = |\mathrm{supp}(v)| \ge |A| - r_1.
```

On the other hand, substituting the slice decomposition into $M(y, z)$ eliminates the entire first sum (since $v \in W$):

```math
M(y, z) = \sum_{j=1}^{r_2} h_j(y) \underbrace{\left(\sum_{x \in A} v(x) p_j(x, z)\right)}_{\tilde{p}_j(z)} + \sum_{k=1}^{r_3} q_k(z) \underbrace{\left(\sum_{x \in A} v(x) s_k(x, y)\right)}_{\tilde{s}_k(y)}.
```

Each term is a rank-$1$ matrix, so $\mathrm{rank}(M) \le r_2 + r_3$. Combining the two inequalities:

```math
|A| - r_1 \le \mathrm{rank}(M) \le r_2 + r_3 \implies |A| \le r_1 + r_2 + r_3 = r. \quad \blacksquare
```

### Step 4: Polynomial Representation & Degree Partition
Let $A \subseteq \mathbb{F}_3^n$ be a cap set. Define the polynomial $P \in \mathbb{F}_3[x_1, \dots, x_n, y_1, \dots, y_n, z_1, \dots, z_n]$ by:

```math
P(x, y, z) = \prod_{i=1}^n \left(1 - (x_i + y_i + z_i)^2\right).
```

For any $u \in \mathbb{F}_3$, $u^2 = 0$ if $u = 0$ and $u^2 = 1$ if $u \in \{1, 2\}$. Hence $1 - (x_i + y_i + z_i)^2 = \mathbf{1}_{x_i + y_i + z_i = 0}$, and taking the product over $i = 1, \dots, n$ yields:

```math
P(x, y, z) = \mathbf{1}_{x + y + z = 0}.
```

Restricted to $x, y, z \in A$, Step 1 gives $P(x, y, z) = \delta(x, y, z)$.

Now expand $P(x, y, z)$ as a linear combination of monomials $x^\alpha y^\beta z^\gamma$ with $\alpha, \beta, \gamma \in \{0, 1, 2\}^n$. Every factor $1 - (x_i + y_i + z_i)^2$ has total degree $2$, so every monomial in the expansion satisfies:

```math
|\alpha| + |\beta| + |\gamma| \le 2n, \qquad \text{where } |\alpha| = \sum_{i=1}^n \alpha_i.
```

By the pigeonhole principle, for every monomial appearing in $P$, at least one of $|\alpha|, |\beta|, |\gamma|$ is at most $\lfloor 2n / 3 \rfloor$. Partition all monomials of $P$ into three groups according to whether $|\alpha| \le 2n/3$, else $|\beta| \le 2n/3$, else $|\gamma| \le 2n/3$. Grouping terms by the low-degree monomial gives:

```math
P(x, y, z) = \sum_{\substack{\alpha \in \{0,1,2\}^n \\ |\alpha| \le 2n/3}} x^\alpha g_\alpha(y, z) + \sum_{\substack{\beta \in \{0,1,2\}^n \\ |\beta| \le 2n/3}} y^\beta h_\beta(x, z) + \sum_{\substack{\gamma \in \{0,1,2\}^n \\ |\gamma| \le 2n/3}} z^\gamma q_\gamma(x, y).
```

Each summand has slice rank at most $1$. Letting $M_n = \bigl|\{\alpha \in \{0, 1, 2\}^n : |\alpha| \le 2n/3\}\bigr|$, we obtain:

```math
|A| = \mathrm{sr}(\delta) = \mathrm{sr}(P|_{A^3}) \le 3 M_n.
```

### Step 5: Exact Generating-Function / Chernoff Bound
For any $t \in (0, 1)$, every $\alpha \in \{0, 1, 2\}^n$ with $|\alpha| \le 2n/3$ satisfies $t^{|\alpha| - 2n/3} \ge 1$. Therefore:

```math
M_n \le \sum_{\alpha \in \{0, 1, 2\}^n} t^{|\alpha| - 2n/3} = t^{-2n/3} \prod_{i=1}^n (1 + t + t^2) = \left(\frac{1 + t + t^2}{t^{2/3}}\right)^n.
```

Differentiating $\phi(t) = (1 + t + t^2) t^{-2/3}$ and setting $\phi'(t) = 0$ gives:

```math
4t^2 + t - 2 = 0 \implies t^* = \frac{-1 + \sqrt{33}}{8} \approx 0.59307033.
```

Evaluating at $t^*$ yields $\phi(t^*) \approx 2.75510461 < 2.756$, hence:

```math
|A| \le 3 \cdot (2.75510461)^n. \quad \blacksquare
```

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/CapSetProblem.lean`](../../FormalMathArchive/Problems/CapSetProblem.lean).

Currently verified in CI (no unproven placeholders):
- Concrete $\mathbb{F}_3$ arithmetic (`Z3`) and vector space `VecF3 n`.
- `is3AP_iff_sum_zero`: Machine-checked proof that three vectors in $\mathbb{F}_3^n$ satisfy $x + z = 2y$ iff $x + y + z = 0$.
- `capSet_subset`: Every subset of a cap set is a cap set.
- `dim1_cap_size_two` and `dim1_all_not_capSet`: Complete machine-checked proof that the maximum cap set in $\mathbb{F}_3^1$ has size $2$.
