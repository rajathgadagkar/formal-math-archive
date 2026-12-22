# Complete Human-Readable Proofs — The Jacobian Conjecture

**Statement:** Let $F : \mathbb{C}^n \to \mathbb{C}^n$ be a polynomial map with $\det J(F) \in \mathbb{C}^\times$. Must $F$ have a polynomial inverse?

**Status (July 2026):** **True** for $n = 1$ and for all quadratic maps ($\deg F \le 2$); **Disproved** for all $n \ge 3$ via explicit $\mathbb{C}^3$ counterexamples (July 2026); **Open** for $n = 2$.

## 1. Complete Proof of Wang's Quadratic Theorem (1980)

**Theorem:** Every polynomial map $F : \mathbb{C}^n \to \mathbb{C}^n$ of degree $\le 2$ with $\det J(F) \in \mathbb{C}^\times$ is a polynomial automorphism.

*Proof.* By Białynicki-Birula–Rosenlicht (1962), injective polynomial endomorphisms of $\mathbb{C}^n$ are automorphisms. Suppose $F(a) = F(b)$ with $v = b - a \neq 0$. Expanding $g(t) = F(a + tv) - F(a)$ to degree $2$ gives $g(t) = t J(F)(a)v + t^2 q$. Since $g(1) = 0$, $q = -J(F)(a)v$. Differentiating at $t = 1/2$ yields

```math
J(F)\!\left(a + \frac{1}{2}v\right) v = g'\!\left(\frac{1}{2}\right) = J(F)(a)v + q = 0,
```

contradicting $\det J(F) \neq 0$. Hence $F$ is injective and thus invertible. $\blacksquare$

## 2. Dimension Lifting of the July 2026 $\mathbb{C}^3$ Counterexamples

Given a non-bijective $F : \mathbb{C}^3 \to \mathbb{C}^3$ with $\det J(F) = 1$, extending by the identity on $n - 3$ extra coordinates gives $\widetilde{F}(x_1, x_2, x_3, x_4, \dots, x_n) = (F(x_1, x_2, x_3), x_4, \dots, x_n)$ with $\det J(\widetilde{F}) = 1$ and non-bijective restriction, disproving $\mathrm{JC}_n$ for all $n \ge 3$ (machine-checked in `FormalMathArchive.Problems.JacobianConjecture`). $\blacksquare$
