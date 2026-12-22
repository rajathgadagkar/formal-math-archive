# Fermat's Last Theorem

| Field | Value |
| :--- | :--- |
| **Domain** | Number Theory (Algebraic Number Theory / Arithmetic Geometry) |
| **Year Posed** | 1637 (Pierre de Fermat) |
| **Mathematical Status** | **Proved** *(Wiles & Taylor, 1995; Full Lean 4 verification, September 2026)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` *(External full Lean 4 proof verified Sep 2026)* |
| **Lean Module** | [`FormalMathArchive.Problems.FermatsLastTheorem`](../../FormalMathArchive/Problems/FermatsLastTheorem.lean) |
| **Artifacts** | [Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (Drive)](https://drive.google.com/file/d/1VAllRsvPI608DSE31HkQ9fpl8EnB9fI_/view) |

---

## 1. Statement of the Problem

> **Fermat's Last Theorem (FLT):** For every integer $n > 2$, there exist no positive integers $a, b, c \in \mathbb{Z}_{>0}$ such that
>
> ```math
> a^n + b^n = c^n.
> ```

---

## 2. Historical Timeline

- **c. 1637 — Pierre de Fermat:** Wrote his marginal note in Diophantus's *Arithmetica* and left a complete proof for $n = 4$ via infinite descent.
- **1770 — Euler ($n = 3$)**, **1825 — Dirichlet & Legendre ($n = 5$)**, **1839 — Lamé ($n = 7$)**.
- **1847–1850 — Ernst Kummer:** Invented ideal numbers and proved FLT for all **regular primes**.
- **1984–1986 — Frey, Serre, & Ribet:** Proved that modularity of semistable elliptic curves over $\mathbb{Q}$ implies FLT.
- **1994–1995 — Andrew Wiles & Richard Taylor:** Proved the Modularity Theorem for semistable elliptic curves over $\mathbb{Q}$, completing the proof of FLT.
- **2025 — Regular Primes in Lean 4** (Best, Birkbeck, Brasca, Rodriguez Boidi, Van de Velde, Yang).
- **September 2026 — Full End-to-End Lean 4 Proof:** Autonomous AI-assisted formalization (~13 million lines, 29,500 intermediate theorems, zero `sorry`, standard axioms only).

---

## 3. Complete Human-Readable Proof

### Part A: Exponent Reduction (Verified in This Repo)
If $d \mid n$ (say $n = dk$) and $a^n + b^n = c^n$, then $(a^k)^d + (b^k)^d = (c^k)^d$. Every integer $n > 2$ is divisible either by $4$ or by an odd prime $p \ge 3$. Thus it suffices to prove FLT for $n = 4$ and for odd primes $p \ge 3$ (in fact $p \ge 5$, given Euler's proof for $n = 3$).

### Part B: Complete Proof of $n = 4$ (Fermat's Infinite Descent)
We prove the stronger statement: *the equation $x^4 + y^4 = z^2$ has no solutions in positive integers $x, y, z$.* (This immediately rules out $x^4 + y^4 = w^4$ by setting $z = w^2$.)

Suppose for contradiction that positive integer solutions exist, and choose one $(x, y, z)$ with **$z$ minimal**.
1. **Coprimality:** If a prime $q$ divides $\gcd(x, y)$, then $q^4 \mid z^2 \implies q^2 \mid z$, so $(x/q, y/q, z/q^2)$ is a smaller solution, contradicting minimality of $z$. Hence $\gcd(x, y) = 1$, and $(x^2, y^2, z)$ is a **primitive Pythagorean triple**.
2. **Parametrization:** Without loss of generality $x$ is odd and $y$ is even. By the classification of primitive Pythagorean triples, there exist coprime integers $u > v > 0$ of opposite parity such that:

   ```math
   x^2 = u^2 - v^2, \qquad y^2 = 2uv, \qquad z = u^2 + v^2.
   ```

3. **Second Pythagorean Triple:** From $x^2 + v^2 = u^2$ with $\gcd(u, v) = 1$ and $x$ odd, $v$ must be even and $u$ odd (since $x^2 \equiv 1 \pmod 4$ and $u^2 - v^2 \equiv 1 \pmod 4$). Thus $(x, v, u)$ is again a primitive Pythagorean triple, so there exist coprime integers $r > s > 0$ of opposite parity with:

   ```math
   x = r^2 - s^2, \qquad v = 2rs, \qquad u = r^2 + s^2.
   ```

4. **Descent:** Substituting into $y^2 = 2uv$ gives:

   ```math
   \left(\frac{y}{2}\right)^2 = \frac{2uv}{4} = u \cdot r \cdot s.
   ```

   Because $\gcd(r, s) = 1$ and $u = r^2 + s^2$, the three positive integers $u, r, s$ are **pairwise coprime**. Since their product is a perfect square, each must individually be a perfect square:

   ```math
   r = a^2, \qquad s = b^2, \qquad u = c^2 \qquad (a, b, c \in \mathbb{Z}_{>0}).
   ```

   Substituting into $u = r^2 + s^2$ yields:

   ```math
   a^4 + b^4 = c^2.
   ```

   Finally, $c \le c^2 = u < u^2 + v^2 = z$, contradicting the minimality of $z$! $\blacksquare$

### Part C: Odd Primes $p \ge 5$ (Frey–Ribet–Wiles–Taylor)
Suppose $a^p + b^p = c^p$ has a primitive non-trivial solution for an odd prime $p \ge 5$. Since $a, b, c$ are pairwise coprime, one of them is even; by permuting and negating if needed, assume $2 \mid b$ and $a \equiv -1 \pmod 4$.

1. **The Frey–Hellegouarch Curve:** Define the elliptic curve over $\mathbb{Q}$:

   ```math
   E : y^2 = x(x - a^p)(x + b^p).
   ```

   Its discriminant is $\Delta_E = 16(abc)^{2p}$, and a local Tate-algorithm calculation shows $E$ is **semistable** (only multiplicative reduction at primes dividing $abc$, and good reduction elsewhere) with conductor $N_E = \mathrm{rad}(abc)$ (adjusted by a bounded power of $2$).
2. **Properties of the Mod-$p$ Galois Representation:** Let $\bar{\rho}_{E, p} : G_{\mathbb{Q}} \to \mathrm{GL}_2(\mathbb{F}_p)$ be the Galois action on the $p$-torsion $E[p]$.
   - By **Mazur's Theorem** on rational isogenies (1978), $\bar{\rho}_{E, p}$ is **irreducible** for $p \ge 5$.
   - Because $\Delta_E = 16(abc)^{2p}$ is a $p$-th power up to $16$, $\bar{\rho}_{E, p}$ is **unramified** at every odd prime $\ell \neq p$ and finite flat at $p$.
3. **Modularity (Wiles 1995; Taylor–Wiles 1995):** Using Galois deformation theory, Wiles and Taylor constructed a Taylor–Wiles patching system establishing an isomorphism $R_{\mathcal{D}} \xrightarrow{\sim} \mathbb{T}_{\mathcal{D}}$ between the universal deformation ring and the Hecke algebra, proving that **every semistable elliptic curve over $\mathbb{Q}$ is modular**. Hence $\bar{\rho}_{E, p}$ arises from a weight-$2$ newform $f \in S_2(\Gamma_0(N_E))$.
4. **Ribet's Level-Lowering Theorem (1990):** Because $\bar{\rho}_{E, p}$ is irreducible, modular, unramified at all odd primes $\ell \neq p$, and finite flat at $p$, Ribet's theorem strips every odd prime from the level $N_E$, forcing $\bar{\rho}_{E, p}$ to arise from a weight-$2$ cusp form in $S_2(\Gamma_0(2))$.
5. **Contradiction:** By the Riemann–Hurwitz genus formula, the modular curve $X_0(2)$ has genus $g(X_0(2)) = 0$, so $\dim_{\mathbb{C}} S_2(\Gamma_0(2)) = 0$. No nonzero weight-$2$ cusp form of level $2$ exists—contradiction! $\blacksquare$

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/FermatsLastTheorem.lean`](../../FormalMathArchive/Problems/FermatsLastTheorem.lean).

Currently verified in CI (no unproven placeholders):
- `FermatsLastTheoremFor`, `FermatsLastTheorem`, `flt_of_dvd`, `pythagorean_triple_exists`, `flt_for_mul_four`.
