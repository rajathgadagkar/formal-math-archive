# Fermat's Last Theorem

| Field | Value |
| :--- | :--- |
| **Domain** | Algebraic Number Theory / Arithmetic Geometry |
| **Year Posed** | 1637 (Pierre de Fermat) |
| **Mathematical Status** | **Proved** *(Wiles & Taylor, 1995; Full Lean 4 verification, September 2026)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` *(External full Lean 4 proof verified Sep 2026)* |
| **Lean Module** | [`FormalMathArchive.Problems.FermatsLastTheorem`](../../FormalMathArchive/Problems/FermatsLastTheorem.lean) |

---

## 1. Statement of the Problem

> **Fermat's Last Theorem (FLT):** For every integer $n > 2$, there exist no positive integers $a, b, c \in \mathbb{Z}_{>0}$ such that
> $$a^n + b^n = c^n.$$

Note that the condition $n > 2$ is sharp: for $n = 2$, infinitely many Pythagorean triples exist (e.g., $3^2 + 4^2 = 5^2$).

---

## 2. Historical Timeline

- **c. 1637 — Pierre de Fermat:** Wrote his famous marginal note in Diophantus's *Arithmetica* claiming a "truly marvelous proof" too large for the margin. Fermat himself left a complete proof for $n = 4$ via **infinite descent**.
- **1770 — Leonhard Euler:** Proved the case $n = 3$ (with a gap in unique factorization later clarified via Eisenstein integers $\mathbb{Z}[\omega]$).
- **1825 — Dirichlet & Legendre:** Proved $n = 5$.
- **1839 — Gabriel Lamé:** Proved $n = 7$.
- **1847–1850 — Ernst Kummer:** Invented ideal numbers (the birth of modern algebraic number theory) and proved FLT for all **regular primes** (primes $p$ not dividing the class number of $\mathbb{Q}(\zeta_p)$).
- **1984–1986 — Frey, Serre, & Ribet:** Gerhard Frey suggested that a counterexample $a^p + b^p = c^p$ yields a semistable elliptic curve $E : y^2 = x(x - a^p)(x + b^p)$ that cannot be modular; Ken Ribet (proving Serre's epsilon conjecture) proved that modularity of semistable elliptic curves implies FLT.
- **1994–1995 — Andrew Wiles & Richard Taylor:** Proved the **Modularity Theorem** for semistable elliptic curves over $\mathbb{Q}$, completing the human proof of Fermat's Last Theorem.
- **2025 — Regular Primes in Lean 4:** A community team (Best, Birkbeck, Brasca, Rodriguez Boidi, Van de Velde, Yang) completed the Lean 4 formalization of FLT for regular primes.
- **September 2026 — Full End-to-End Lean 4 Proof:** An autonomous AI-assisted formalization effort produced the first complete, end-to-end machine-checked proof of Fermat's Last Theorem in Lean 4 (~13 million lines of code, 29,500 intermediate theorems), verified with zero `sorry` and strictly Lean's three standard axioms.

---

## 3. Human-Readable Proof Architecture

### Step 1: Elementary Exponent Reduction (Verified in this Repo)
If FLT holds for an exponent $d$, then it automatically holds for every multiple $n = d \cdot k$, because:
$$a^{dk} + b^{dk} = c^{dk} \implies (a^k)^d + (b^k)^d = (c^k)^d.$$
Every integer $n > 2$ is either divisible by $4$ or divisible by an odd prime $p \ge 3$. Thus it suffices to prove FLT for:
1. $n = 4$ (Fermat's infinite descent on $x^4 + y^4 = z^2$), and
2. Odd primes $p \ge 3$ (or $p \ge 5$, given Euler's proof for $p = 3$).

### Step 2: The Frey–Hellegouarch Curve & Ribet's Level-Lowering Theorem
Suppose $a^p + b^p = c^p$ has a primitive non-trivial solution for an odd prime $p \ge 5$, arranged so $2 \mid b$ and $a \equiv -1 \pmod 4$. Consider the semistable elliptic curve:
$$E_{a,b,c} : y^2 = x(x - a^p)(x + b^p).$$
Its mod-$p$ Galois representation $\bar{\rho}_{E, p} : \operatorname{Gal}(\overline{\mathbb{Q}}/\mathbb{Q}) \to \operatorname{GL}_2(\mathbb{F}_p)$ is irreducible and minimally ramified outside $2$. By **Ribet's Level-Lowering Theorem**, if $E_{a,b,c}$ is modular, then $\bar{\rho}_{E, p}$ must arise from a weight-$2$ cusp form of level $N = 2$.

### Step 3: Modularity of Semistable Elliptic Curves (Wiles–Taylor)
Wiles and Taylor proved an $R = \mathbb{T}$ theorem identifying a universal deformation ring $R$ with a Hecke algebra $\mathbb{T}$, establishing that every semistable elliptic curve over $\mathbb{Q}$ is modular.

### Step 4: Contradiction
The space of weight-$2$ cusp forms of level $2$, $S_2(\Gamma_0(2))$, has dimension **$0$** (the modular curve $X_0(2)$ has genus $0$). Hence no such cusp form exists—contradiction!

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/FermatsLastTheorem.lean`](../../FormalMathArchive/Problems/FermatsLastTheorem.lean).

Currently verified in CI (`zero sorry`):
- Formal definitions `FermatsLastTheoremFor (n : Nat)` and `FermatsLastTheorem`.
- `flt_of_dvd`: Complete machine-checked proof of the exponent-divisibility reduction ($d \mid n \implies \text{FLT}(d) \implies \text{FLT}(n)$).
- `pythagorean_triple_exists`: Machine-checked witness showing `¬ FermatsLastTheoremFor 2` ($3^2 + 4^2 = 5^2$).
- `flt_for_all_even_ge_four`: Reduction of all multiples of $4$ to $n = 4$.

---

## 5. External Artifacts

| Artifact | Location | SHA-256 | Status |
| :--- | :--- | :--- | :--- |
| Full Lean 4 FLT proof snapshot (~13M lines) | Google Drive Archive *(pending upload)* | `TBD` | Planned |
