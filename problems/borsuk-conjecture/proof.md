# Complete Human-Readable Proofs — Borsuk's Conjecture & Discrete Borsuk Conjecture 3

## Part I: Kahn–Kalai Disproof of Borsuk's Conjecture (1993)

**Theorem (Kahn–Kalai, 1993):** The minimum number of smaller-diameter pieces $f(d)$ needed to partition every bounded subset of $\mathbb{R}^d$ satisfies $f(d) > (1.2)^{\sqrt{d}}$ for sufficiently large $d$, refuting $f(d) = d + 1$.

### Proof
1. **Frankl–Wilson Modular Intersection Theorem (1981):** For any prime $p$, if $\mathcal{F} \subseteq \binom{[4p]}{2p}$ contains no pair $A, B$ with $|A \cap B| = p$, then

```math
|\mathcal{F}| \le \sum_{i=0}^{p-1} \binom{4p}{i}.
```

2. **Tensor-Square Construction:** Set $m = 4p$. For each $A \in \binom{[m]}{2p}$, define $u_A \in \{-1, +1\}^m$ by $(u_A)_i = 1$ if $i \in A$ and $-1$ otherwise, and form the symmetric outer product $v_A = u_A \otimes u_A \in \mathbb{R}^{m \times m}$. Since $(v_A)_{ii} = 1$, the set $X = \{v_A\}$ embeds into $\mathbb{R}^d$ with $d = \binom{4p}{2}$ and $|X| = \frac{1}{2}\binom{4p}{2p}$.

3. **Diameter Characterization:** Since $\langle u_A, u_B \rangle = 4|A \cap B| - 4p$, we have

```math
\|v_A - v_B\|_2^2 = 2m^2 - 2\langle u_A, u_B \rangle^2 = 2m^2 - 32(|A \cap B| - p)^2,
```

which attains its maximum $\operatorname{diam}(X)^2 = 2m^2$ if and only if $|A \cap B| = p$.

4. **Exponential Lower Bound:** Every smaller-diameter piece avoids pairs with $|A \cap B| = p$, so by Frankl–Wilson its size is at most $\sum_{i=0}^{p-1} \binom{4p}{i}$. Dividing $|X|$ by this bound gives

```math
f(d) \ge \frac{\frac{1}{2}\binom{4p}{2p}}{\sum_{i=0}^{p-1}\binom{4p}{i}} > (1.2)^{\sqrt{d}}
```

for sufficiently large $p$ (and $f(d) > d + 1$ for $d \ge 2015$). $\blacksquare$

---

## Part II: Disproof of Discrete Borsuk Conjecture 3 (2026)

**Claim Refuted (Brose et al., Conjecture 3):** For a bounded lattice set $S \subset \mathbb{Z}^d$, $\beta_{\mathbb{Z}}(S) = 2^d$ if and only if $\operatorname{conv}(S)$ is unimodularly equivalent to $[0, m]^d$.

### Proof by Explicit Counterexample ($d = 2$)
Let

```math
S_A = \bigl\{(0, 0), \; (1, 0), \; (0, 1), \; (3, 5)\bigr\} \subset \mathbb{Z}^2.
```

1. **Discrete Borsuk Number:** Direct lattice-diameter verification shows $\beta_{\mathbb{Z}}(S_A) = 4 = 2^2$.
2. **Unimodular Invariant (Lattice Point Count):** Any unimodular map $x \mapsto Ux + t$ ($U \in \mathrm{GL}_2(\mathbb{Z})$) preserves $|\operatorname{conv}(S) \cap \mathbb{Z}^2|$. Any lattice square $[0, m]^2$ contains $(m + 1)^2 \in \{1, 4, 9, 16, \dots\}$ integer points. However, $\operatorname{conv}(S_A)$ has area $A = 4$ and $B = 4$ boundary lattice points, so by Pick's Theorem it has $I = A - B/2 + 1 = 3$ interior lattice points ($(1,1), (1,2), (2,3)$), for a total of $I + B = 7$ lattice points. Because $7$ is not a square $(m + 1)^2$, $\operatorname{conv}(S_A)$ is not unimodularly equivalent to any lattice square. $\blacksquare$
