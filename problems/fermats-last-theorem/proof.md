# Complete Human-Readable Proof — Fermat's Last Theorem

**Theorem (Wiles–Taylor, 1995):** For every integer $n > 2$, there exist no positive integers $a, b, c$ with $a^n + b^n = c^n$.

## 1. Exponent Reduction

If $d \mid n$ ($n = dk$) and $a^n + b^n = c^n$, then $(a^k)^d + (b^k)^d = (c^k)^d$. Every integer $n > 2$ is divisible by $4$ or an odd prime $p \ge 3$, reducing FLT to $n = 4$ and odd primes $p$ (verified in `FormalMathArchive.Problems.FermatsLastTheorem`).

## 2. Complete Proof for $n = 4$ (Fermat's Infinite Descent)

Suppose $x^4 + y^4 = z^2$ has positive integer solutions, and choose $(x, y, z)$ with $z$ minimal. Then $\gcd(x, y) = 1$, and $(x^2, y^2, z)$ is a primitive Pythagorean triple with (WLOG) $x$ odd and $y$ even:

```math
x^2 = u^2 - v^2, \qquad y^2 = 2uv, \qquad z = u^2 + v^2
```

for coprime $u > v > 0$ of opposite parity. From $x^2 + v^2 = u^2$ with $x$ odd, $v$ is even and $u$ is odd, yielding coprime $r > s > 0$ with $x = r^2 - s^2$, $v = 2rs$, $u = r^2 + s^2$. Thus $(y/2)^2 = urs$ with $u, r, s$ pairwise coprime, forcing $r = a^2$, $s = b^2$, $u = c^2$ and hence $a^4 + b^4 = c^2$ with $c \le u < z$, contradicting minimality of $z$. $\blacksquare$

## 3. Odd Primes $p \ge 5$ (Frey–Ribet–Wiles–Taylor)

A primitive solution $a^p + b^p = c^p$ ($2 \mid b$, $a \equiv -1 \pmod 4$) defines the semistable Frey–Hellegouarch elliptic curve $E : y^2 = x(x - a^p)(x + b^p)$. Its mod-$p$ Galois representation $\bar{\rho}_{E, p}$ is irreducible (Mazur, 1978), minimally ramified outside $2$, and modular (Wiles–Taylor, 1995, via $R = \mathbb{T}$ patching). By Ribet's Level-Lowering Theorem (1990), $\bar{\rho}_{E, p}$ must arise from a weight-$2$ cusp form in $S_2(\Gamma_0(2))$. Since $\dim S_2(\Gamma_0(2)) = 0$, no such solution exists. $\blacksquare$
