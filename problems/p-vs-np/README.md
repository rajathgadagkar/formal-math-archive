# P vs NP

| Field | Value |
| :--- | :--- |
| **Domain** | Theoretical Computer Science / Computational Complexity |
| **Year Posed** | 1971 (Stephen Cook; Leonid Levin; informally John Nash 1955 & Kurt Gödel 1956) |
| **Mathematical Status** | **Open** *(Millennium Prize Problem)* |
| **Repo Lean 4 Status** | `Statement & Lemmas` |
| **Lean Module** | [`FormalMathArchive.Problems.PvsNP`](../../FormalMathArchive/Problems/PvsNP.lean) |
| **Artifacts** | [Proof (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (Drive)](https://drive.google.com/file/d/1x9vO7FCUrTDIln6lK54WNYwBQ0d3G7tS/view) |

---

## 1. Statement of the Problem

Let $\Sigma = \{0, 1\}$ be a finite alphabet, and let a **decision problem** (language) be a subset $L \subseteq \Sigma^*$.

- **$\mathrm{P}$ (Polynomial Time):** The class of languages $L$ decidable by a deterministic Turing machine in time $O(|x|^k)$ for some constant $k \ge 1$.
- **$\mathrm{NP}$ (Nondeterministic Polynomial Time):** The class of languages $L$ for which there exists a deterministic polynomial-time verifier $V(x, w)$ and a polynomial $p$ such that:

  ```math
  x \in L \iff \exists w \in \Sigma^{\le p(|x|)}, \; V(x, w) = 1.
  ```

Clearly $\mathrm{P} \subseteq \mathrm{NP}$ (a deterministic decider is a verifier that ignores its witness $w$).

> **The $\mathrm{P}$ vs $\mathrm{NP}$ Problem:** Does $\mathrm{P} = \mathrm{NP}$, or is $\mathrm{P} \subsetneq \mathrm{NP}$?

---

## 2. Historical Timeline

- **1955 — John Nash:** In a declassified letter to the NSA, conjectured that breaking certain ciphers requires exponential computation.
- **1956 — Kurt Gödel:** In a famous letter to John von Neumann, asked whether deciding if a formula has a proof of length $n$ can be done in linear or quadratic time.
- **1971 — Stephen Cook & 1973 — Leonid Levin:** Independently proved the **Cook–Levin Theorem**: Boolean satisfiability (`SAT`) is **$\mathrm{NP}$-complete**—every problem in $\mathrm{NP}$ reduces to `SAT` in polynomial time.
- **1972 — Richard Karp:** Exhibited 21 fundamental combinatorial and graph-theoretic $\mathrm{NP}$-complete problems (Clique, 3-SAT, Hamiltonian Cycle, Vertex Cover, Subset Sum, etc.).
- **1975 — Baker, Gill, & Solovay:** Proved the **Relativization Barrier**: there exist oracles $A, B$ such that $\mathrm{P}^A = \mathrm{NP}^A$ and $\mathrm{P}^B \neq \mathrm{NP}^B$, ruling out diagonalization-only proofs.
- **1994 — Razborov & Rudich:** Proved the **Natural Proofs Barrier**: under standard cryptographic assumptions (existence of one-way functions), "natural" combinatorial circuit lower-bound proofs cannot separate $\mathrm{P}$ from $\mathrm{NP}$.
- **2000 — Clay Mathematics Institute:** Named $\mathrm{P}$ vs $\mathrm{NP}$ one of the seven Millennium Prize Problems.
- **2008 — Aaronson & Wigderson:** Proved the **Algebrization Barrier**, showing that arithmetization techniques (used in $\mathrm{IP} = \mathrm{PSPACE}$) alone cannot resolve $\mathrm{P}$ vs $\mathrm{NP}$.
- **2026 Context:** Even amid the late-2026 breakthroughs on adjacent complexity questions (such as the claimed refutation of ETH and the algebraic separation $\mathrm{VP} \neq \mathrm{VNP}$), $\mathrm{P}$ vs $\mathrm{NP}$ itself remains **open**.

---

## 3. Why It Matters

- **If $\mathrm{P} = \mathrm{NP}$:** Finding a solution (or a short mathematical proof) is no harder up to polynomial factors than checking one. Public-key cryptography as we know it collapses, and combinatorial optimization, protein folding, and formal proof search become polynomial-time solvable.
- **If $\mathrm{P} \neq \mathrm{NP}$:** Fundamental asymmetry between *search* and *verification* is a provable law of computation.

---

## 4. Known Barriers Any Valid Proof Must Overcome

Any prospective proof of $\mathrm{P} \neq \mathrm{NP}$ (or $\mathrm{P} = \mathrm{NP}$) must simultaneously be:
1. **Non-relativizing** (must inspect the internal structure of computation, not treat machines purely as black boxes).
2. **Non-algebrizing** (must go beyond low-degree polynomial extensions of oracles).
3. **Non-natural** (for $\mathrm{P} \neq \mathrm{NP}$, must avoid proving a property that is simultaneously constructive and holds for a large fraction of all Boolean functions—unless one-way functions fail to exist).

Promising long-term programs designed to bypass these barriers include **Geometric Complexity Theory (GCT)** (Mulmuley–Sohoni), **Williams's algorithmic method** (circuit satisfiability algorithms $\implies$ circuit lower bounds), and **meta-complexity** (Minimum Circuit Size Problem / Kolmogorov complexity).

---

## 5. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/PvsNP.lean`](../../FormalMathArchive/Problems/PvsNP.lean).

Currently verified in CI (`zero sorry`):
- Abstract formalization of decision problems (`DecisionProblem`), polynomial-time reduction systems (`ReductionSystem`), `HardFor`, and `CompleteFor`.
- `reducible_refl` and `reducible_trans`: Reflexivity and transitivity of many-one reductions.
- `collapse_of_complete_in_lower`: Machine-checked proof of the foundational Cook–Levin collapse principle—if a class $\mathcal{C}_1$ is closed under reductions and contains any $\mathcal{C}_2$-complete problem, then $\mathcal{C}_2 \subseteq \mathcal{C}_1$ (specialized to: if any $\mathrm{NP}$-complete problem is in $\mathrm{P}$, then $\mathrm{P} = \mathrm{NP}$).
- `complete_transfer`: If $L_1$ is $\mathcal{C}$-complete, $L_2 \in \mathcal{C}$, and $L_1 \le_p L_2$, then $L_2$ is $\mathcal{C}$-complete.
