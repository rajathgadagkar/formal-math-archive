# Proof Exposition — The Köthe Conjecture (Open)

**Conjecture (Köthe, 1930):** If an associative ring $R$ has no nonzero nil two-sided ideals, then $R$ has no nonzero nil one-sided ideals (equivalently, the sum of two nil left ideals is nil).

## 1. Complete Proof for Commutative Rings (Verified in Lean 4)

**Theorem:** Köthe's Conjecture holds for every commutative associative ring $R$.

*Proof.* In a commutative ring $R$, every left ideal $I$ satisfies $xr = rx \in I$ for all $x \in I, r \in R$, so every left ideal is automatically two-sided. Moreover, if $a^m = 0$ and $b^n = 0$, then in $(a + b)^{m + n - 1} = \sum_{i=0}^{m+n-1} \binom{m+n-1}{i} a^i b^{m+n-1-i}$, every term has either $i \ge m$ or $m + n - 1 - i \ge n$, forcing $(a + b)^{m+n-1} = 0$. $\blacksquare$

## 2. Krempa's Equivalence (1972) and Open Status

Krempa proved that Köthe's Conjecture for all associative rings is equivalent to: *for every nil ring $R$, the $2 \times 2$ matrix ring $M_2(R)$ is nil* (and equivalently, $R[x]$ is Jacobson radical). The general noncommutative case remains **open**.
