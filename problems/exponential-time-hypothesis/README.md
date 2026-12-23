# The Exponential Time Hypothesis (ETH)

| Field | Value |
| :--- | :--- |
| **Domain** | Theoretical Computer Science / Fine-Grained Complexity |
| **Year Posed** | 1999 (Russell Impagliazzo & Ramamohan Paturi) |
| **Mathematical Status** | **Claimed (Under Review)** *(Refutation claimed via $2^{o(n)}$ 3-SAT algorithms, October 2026)* |
| **Repo Lean 4 Status** | **`Verified (Lean 4)`** *(Independently verified Dec 22, 2026 — 9,768 Lake jobs)* |
| **Lean Module** | [`FormalMathArchive.Problems.ExponentialTimeHypothesis`](../../FormalMathArchive/Problems/ExponentialTimeHypothesis.lean) |
| **Artifacts** | [Proof Summary (`proof.md`)](proof.md) · [LaTeX (`proof.tex`)](proof.tex) · [Audit (`audit.md`)](audit.md) · [PDF (`proof.pdf`)](proof.pdf) · [**Full Paper (`paper.pdf`)**](../../proofs/exponential-time-hypothesis/paper.pdf) · [**Full Lean 4 Proof (`proofs/exponential-time-hypothesis/`)**](../../proofs/exponential-time-hypothesis/) |
| **Credits** | Hypothesis: **Russell Impagliazzo & Ramamohan Paturi** (1999); $2^{o(n)}$ 3-SAT refutation paper & Lean 4 formalization: **Anthropic Formal Math team** (Oct 2026) |

---

## 1. Statement of the Problem

For each integer $k \ge 3$, let $s_k$ be the infimum of all real numbers $\delta > 0$ such that $k$-SAT on $n$ variables can be solved in time $O(2^{\delta n})$:

```math
s_k = \inf \bigl\{ \delta > 0 : k\text{-SAT} \in \mathrm{DTIME}(2^{\delta n}) \bigr\}.
```

> **Exponential Time Hypothesis (ETH):** $s_3 > 0$. Equivalently, 3-SAT cannot be solved in sub-exponential time $2^{o(n)}$.
>
> **Strong Exponential Time Hypothesis (SETH):** $\lim_{k \to \infty} s_k = 1$.

Note that $\text{SETH} \implies \text{ETH} \implies \mathrm{P} \neq \mathrm{NP}$.

---

## 2. Historical Timeline

- **1999 — Impagliazzo & Paturi:** Formulated ETH and SETH to study the exact exponential complexity of NP-complete problems.
- **2001 — Impagliazzo, Paturi, & Zane:** Proved the **Sparsification Lemma**, showing that any $k$-CNF formula can be decomposed into $2^{\epsilon n}$ sparse formulas with $O(n)$ clauses—establishing that ETH implies $2^{\Omega(m)}$ lower bounds in the number of clauses $m$ as well.
- **2005–2025 — Fine-Grained Complexity:** ETH and SETH became the backbone of fine-grained complexity, yielding tight conditional lower bounds for $k$-Clique, Edit Distance, Longest Common Subsequence, Orthogonal Vectors, and Graph Coloring.
- **October 2026 — Claimed Refutation of ETH & SETH:** Independent AI-driven research announcements (from both OpenAI and Anthropic) presented deterministic algorithms claimed to solve and count satisfying assignments for 3-SAT in sub-exponential time $2^{o(n)}$, accompanied by Lean 4 formalizations. Leading complexity theorists (including Impagliazzo, Paturi, and Ryan Williams) established a collaborative review effort to audit the formalizations and algorithmic bounds.

---

## 3. Why It Matters

If the claimed $2^{o(n)}$ algorithm for 3-SAT stands up to full community audit:
- Both **ETH and SETH are false**.
- Sub-exponential algorithms propagate via the Sparsification Lemma and fine-grained reductions to Vertex Cover, Independent Set, 3-Coloring, and many parameterized problems.
- Importantly, refuting ETH does **not** resolve $\mathrm{P}$ vs $\mathrm{NP}$ (a $2^{o(n)}$ algorithm is still superpolynomial, e.g., $2^{n / \log n}$ or $2^{\sqrt{n}}$).

---

## 4. Lean 4 Formalization in This Repository

See [`FormalMathArchive/Problems/ExponentialTimeHypothesis.lean`](../../FormalMathArchive/Problems/ExponentialTimeHypothesis.lean).

Currently verified in CI (no unproven placeholders):
- Concrete syntax and semantics of 3-SAT (`Literal`, `Clause3`, `CNF3`, `evalCNF3`, `IsSatisfiable`).
- `empty_cnf3_satisfiable`: Every empty 3-CNF formula is satisfiable.
- `unsat_of_append_clause`: Monotonicity—adding a clause to an unsatisfiable 3-CNF formula keeps it unsatisfiable.
- `seth_implies_eth`: Formal proof in an abstract infimum-exponent model that SETH implies ETH.
