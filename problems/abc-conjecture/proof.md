# Proof Exposition — The $abc$ Conjecture (and Complete Proof of Mason–Stothers)

**Conjecture (Masser–Oesterlé, 1985):** For every $\varepsilon > 0$, there exists $K_\varepsilon > 0$ such that for all coprime positive integers $a + b = c$,

```math
c < K_\varepsilon \cdot \mathrm{rad}(abc)^{1 + \varepsilon}.
```

## 1. Complete Proof of the Polynomial Analogue (Mason–Stothers Theorem, 1981)

**Theorem:** Let $a(t), b(t), c(t) \in \mathbb{C}[t]$ be coprime polynomials, not all constant, with $a + b = c$. Then

```math
\max\{\deg a, \deg b, \deg c\} \le n_0(abc) - 1,
```

where $n_0(f)$ is the number of distinct roots of $f$.

*Proof.* Differentiate $a + b = c$ to get $a' + b' = c'$, and consider the Wronskian $W = ab' - a'b$. Since $a, b$ are coprime and not both constant, $W \neq 0$ (otherwise $(a/b)' = 0$, forcing $a/b$ constant). Also $W = a(c' - a') - a'(c - a) = ac' - a'c$. For any root $\alpha$ of $a$ of multiplicity $m \ge 1$, $(t - \alpha)^{m-1}$ divides $\gcd(a, a')$ and hence divides $W$; similarly for roots of $b$ and $c$. Since $a, b, c$ are pairwise coprime, the product $\frac{a}{\mathrm{rad}(a)} \cdot \frac{b}{\mathrm{rad}(b)} \cdot \frac{c}{\mathrm{rad}(c)}$ divides $W$. Comparing degrees:

```math
\deg a + \deg b + \deg c - n_0(abc) \le \deg W \le \deg a + \deg b - 1 \implies \deg c \le n_0(abc) - 1. \quad \blacksquare
```

## 2. Integer $abc$ Status (2026)

For integers, $(1, 8, 9)$ and $(5, 27, 32)$ already show $K = 1, \varepsilon = 0$ fails (verified in `FormalMathArchive.Problems.ABCConjecture`). Following the disputed 2012 IUT claim, a December 2026 explicit-bound preprint with partial Lean 4 formalization is currently under community review.
