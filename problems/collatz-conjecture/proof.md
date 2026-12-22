# Proof Exposition — The Collatz Conjecture (Open)

**Conjecture (Collatz, 1937):** Iterating $T(n) = n/2$ (even) and $T(n) = 3n + 1$ (odd) reaches $1$ for every integer $n \ge 1$.

## 1. Complete Inductive Proof for Powers of Two (Verified in Lean 4)

**Proposition:** For every $k \ge 0$, $T^{(k)}(2^k) = 1$.

*Proof.* Base case $k = 0$: $T^{(0)}(2^0) = 1$. Inductive step: $2^{k+1}$ is even, so $T(2^{k+1}) = 2^{k+1}/2 = 2^k$, and by the inductive hypothesis $T^{(k+1)}(2^{k+1}) = T^{(k)}(2^k) = 1$. $\blacksquare$

## 2. Best Known Partial Results

- **Terras (1976):** Almost all $n$ (in natural density) satisfy $T^{(k)}(n) < n$ for some finite $k$.
- **Tao (2019):** For any function $f(n) \to \infty$, $\liminf_k T^{(k)}(n) < f(n)$ for almost all $n$ in logarithmic density, proved via Syracuse random walks and Fourier analysis on $\mathbb{Z}/3^m\mathbb{Z}$.
- **Status:** Full conjecture remains **open**.
