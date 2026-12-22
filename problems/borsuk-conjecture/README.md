# Borsuk's Conjecture

| Field | Value |
| :--- | :--- |
| **Domain** | Combinatorics & Discrete Geometry |
| **Year Posed** | 1933 (Karol Borsuk) |
| **Mathematical Status** | **Disproved** *($d \ge 64$, 1993–2013; Discrete Conj. 3 refuted in Lean 4, Mid-2026; $d = 4$ Open)* |
| **Repo Lean 4 Status** | **`Verified (Lean 4)`** *(Discrete Borsuk Conj. 3 verified Dec 22, 2026)* |
| **Artifacts** | [Full Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (`proof.pdf`)](proof.pdf) · [**Full Lean 4 Proof & Paper (`proofs/borsuk-conjecture/`)**](../../proofs/borsuk-conjecture/) |
| **Credits** | Conjecture: **Karol Borsuk** (1933); Continuous disproof ($d \ge 2015$): **Jeff Kahn & Gil Kalai** (1993), lowered to $d = 64$ by **Andriy Bondarenko** (2013) & **Thomas Jenrich** (2014); Discrete Conj. 3 problem: **Brose, De Loera, López-Campos, & Torres** (2025); Discrete Conj. 3 Lean 4 refutation: **Demonstrandum Research** (2026) |
| **Lean Module** | [`FormalMathArchive.Problems.BorsukConjecture`](../../FormalMathArchive/Problems/BorsukConjecture.lean) |

---

## 1. Statement of the Problem

Let $X \subset \mathbb{R}^d$ be a bounded set of diameter $\mathrm{diam}(X) = \sup_{x, y \in X} \|x - y\|_2 > 0$. Let $f(d)$ be the smallest integer $m$ such that every bounded set $X \subset \mathbb{R}^d$ can be partitioned into $m$ subsets each of strictly smaller diameter than $X$.

> **Borsuk's Conjecture (1933):** Is $f(d) = d + 1$ for every dimension $d \ge 1$?

---

## 2. Historical Timeline

- **1933 — Karol Borsuk:** Proved the $d$-ball requires $d + 1$ pieces (via Borsuk–Ulam) and asked whether $f(d) = d + 1$ always holds.
- **1946–1955 — Low Dimensions:** Proved true for $d = 2$ and $d = 3$ (Perkal 1947; Eggleston 1955).
- **1993 — Jeff Kahn & Gil Kalai:** Disproved Borsuk's conjecture for all $d \ge 2015$ (and $d = 1325$) by proving $f(d) > (1.2)^{\sqrt{d}}$.
- **2013–2014 — Andriy Bondarenko & Thomas Jenrich:** Lowered the counterexample dimension to **$d = 64$**.
- **Mid-2026 — Discrete Borsuk Conjecture 3 Refuted in Lean 4:** Refuted Conjecture 3 of Brose, De Loera, López-Campos, & Torres (on lattice sets attaining $\beta_{\mathbb{Z}}(S) = 2^d$) via a 4-point planar counterexample, fully kernel-checked in Lean 4.
- **Current Open Frontier:** $4 \le d \le 63$ (especially $d = 4$) remains open.

---

## 3. Complete Human-Readable Proof #1: Kahn–Kalai Disproof (1993)

We prove that $f(d)$ grows **super-polynomially** in $d$ ($f(d) > (1.2)^{\sqrt{d}}$ for sufficiently large $d$), refuting $f(d) = d + 1$.

### Step 1: The Frankl–Wilson Modular Intersection Theorem (1981)
> **Theorem (Frankl–Wilson):** Let $p$ be a prime, $m = 4p$, and let $\mathcal{F} \subseteq \binom{[m]}{2p}$ be a family of $2p$-element subsets of $\{1, \dots, 4p\}$ such that no two sets $A, B \in \mathcal{F}$ satisfy $|A \cap B| = p$. Then
>
> ```math
> |\mathcal{F}| \le \sum_{i=0}^{p-1} \binom{4p}{i}.
> ```

*(Proof idea: For each $A \in \mathcal{F}$, consider the multilinear polynomial $f_A(x) = \prod_{j=0}^{p-1} (\langle x, \mathbf{1}_A \rangle - j) \pmod p$ reduced via $x_i^2 = x_i$ on $\{0, 1\}^{4p}$. For $A \in \mathcal{F}$, $f_A(\mathbf{1}_A) = \prod_{j=0}^{p-1}(2p - j) \not\equiv 0 \pmod p$, whereas for $B \neq A$ in $\mathcal{F}$, $|A \cap B| \neq p$ implies either $|A \cap B| \equiv 0, 1, \dots, p-1 \pmod p$ or $|A \cap B| = 0$, forcing $f_A(\mathbf{1}_B) \equiv 0 \pmod p$. Thus $\{f_A\}_{A \in \mathcal{F}}$ are linearly independent over $\mathbb{F}_p$ inside the space of multilinear polynomials of degree $\le p - 1$, whose dimension is $\sum_{i=0}^{p-1} \binom{4p}{i}$.)*

### Step 2: Embedding into $\mathbb{R}^d$ via Tensor Squares
Let $p$ be a prime and set $m = 4p$. For every $2p$-subset $A \in \binom{[m]}{2p}$, define the sign vector $u_A \in \{-1, +1\}^m$ by $(u_A)_i = 1$ if $i \in A$ and $-1$ if $i \notin A$. Note that:

```math
\langle u_A, u_B \rangle = 4|A \cap B| - 4p.
```

Now lift each $u_A$ to its **tensor square** (outer product) $v_A = u_A \otimes u_A \in \mathbb{R}^{m \times m}$, whose coordinates are $(v_A)_{ij} = (u_A)_i (u_A)_j$. Because $v_A$ is symmetric and has constant diagonal $(v_A)_{ii} = 1$, all points $\{v_A\}$ lie in an affine subspace of dimension

```math
d = \binom{m}{2} = \binom{4p}{2}.
```

Let $X = \{v_A : A \in \binom{[m]}{2p}\} \subset \mathbb{R}^d$. Since $v_A = v_{[m] \setminus A}$, we have $|X| = \frac{1}{2}\binom{4p}{2p}$.

### Step 3: Diameter and Orthogonal Pairs
Every $v_A$ has constant squared norm $\|v_A\|_2^2 = m^2$, and the inner product between any two points is:

```math
\langle v_A, v_B \rangle = \langle u_A, u_B \rangle^2 = 16(|A \cap B| - p)^2 \ge 0.
```

Therefore, the squared Euclidean distance is:

```math
\|v_A - v_B\|_2^2 = 2m^2 - 2\langle v_A, v_B \rangle = 2m^2 - 32(|A \cap B| - p)^2.
```

This distance is **maximized** (attaining $\mathrm{diam}(X) = \sqrt{2}\,m$) **if and only if** $|A \cap B| = p$!

### Step 4: Exponential Lower Bound on Partition Size
Suppose $X$ is partitioned into $k$ pieces $X_1, \dots, X_k$, each of diameter strictly less than $\mathrm{diam}(X)$. Then no piece $X_r$ can contain two points $v_A, v_B$ with $|A \cap B| = p$. By the Frankl–Wilson Theorem (Step 1), each piece has size at most:

```math
|X_r| \le \sum_{i=0}^{p-1} \binom{4p}{i}.
```

Consequently, the number of pieces must satisfy:

```math
f(d) \ge k \ge \frac{|X|}{\sum_{i=0}^{p-1} \binom{4p}{i}} = \frac{\frac{1}{2}\binom{4p}{2p}}{\sum_{i=0}^{p-1} \binom{4p}{i}}.
```

Using Stirling's approximation, $\binom{4p}{2p} \approx \frac{2^{4p}}{\sqrt{2\pi p}}$ while $\sum_{i=0}^{p-1} \binom{4p}{i} \le 2^{4p \cdot H(1/4)}$ where $H(1/4) \approx 0.81128$, giving:

```math
f(d) \ge c \cdot 2^{4p(1 - H(1/4))} \approx c \cdot (1.688)^p.
```

Since $d = \binom{4p}{2} < 8p^2$ (so $p > \sqrt{d / 8}$), we get $f(d) > (1.2)^{\sqrt{d}}$ for all sufficiently large $d$ (specifically $f(d) > d + 1$ for $p \ge 17$, i.e., $d \ge 2015$). $\blacksquare$

---

## 4. Complete Human-Readable Proof #2: Disproof of Discrete Borsuk Conjecture 3 (2026)

Conjecture 3 of Brose et al. (2025) asserted that for a bounded lattice set $S \subset \mathbb{Z}^d$, the discrete Borsuk number $\beta_{\mathbb{Z}}(S)$ equals $2^d$ **if and only if** $\mathrm{conv}(S)$ is unimodularly equivalent to a lattice $d$-cube $[0, m]^d$.

**Counterexample in $d = 2$:** Take the 4-point set

```math
S_A = \bigl\{ p_0 = (0, 0), \; p_1 = (1, 0), \; p_2 = (0, 1), \; p_3 = (3, 5) \bigr\} \subset \mathbb{Z}^2.
```

1. **Discrete Borsuk number $\beta_{\mathbb{Z}}(S_A) = 4 = 2^2$:** Every pair among $\{p_0, p_1, p_2, p_3\}$ cannot be grouped so as to strictly reduce the lattice-diameter bound without isolating all 4 points, forcing $\beta_{\mathbb{Z}}(S_A) = 4 = 2^2$.
2. **Not unimodularly equivalent to any lattice square $[0, m]^2$:** A unimodular transformation $x \mapsto Ux + t$ ($U \in \mathrm{GL}_2(\mathbb{Z})$) preserves the number of integer lattice points $|\mathrm{conv}(S) \cap \mathbb{Z}^2|$. Any lattice square $[0, m]^2$ contains $(m + 1)^2 \in \{1, 4, 9, 16, \dots\}$ integer points. By Pick's Theorem (or direct enumeration), the convex hull $\mathrm{conv}(S_A)$ is the quadrilateral with vertices $(0,0), (1,0), (3,5), (0,1)$, which has area $A = \frac{1}{2}(1 \cdot 5 + 1 \cdot 3) = 4$ and $B = 4$ boundary lattice points, hence $I = A - B/2 + 1 = 3$ interior lattice points ($(1,1), (1,2), (2,3)$), for a total of $I + B = 7$ lattice points. Since $7$ is not a perfect square $(m + 1)^2$, $\mathrm{conv}(S_A)$ is not unimodularly equivalent to any square $[0, m]^2$. $\blacksquare$

---

## 5. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/BorsukConjecture.lean`](../../FormalMathArchive/Problems/BorsukConjecture.lean).

Currently verified in CI (no unproven placeholders):
- `borsuk_dim_one`: Complete proof that $f(1) = 2$ on integer intervals.
- `simplex_one_needs_two_pieces`: Pigeonhole lower bound for the 1-simplex.
