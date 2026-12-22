# Proof Exposition — Exponential Time Hypothesis (ETH)

**Statement (Impagliazzo–Paturi, 1999):** $s_3 = \inf\{\delta > 0 : 3\text{-SAT} \in \mathrm{DTIME}(2^{\delta n})\} > 0$.

## 1. Hierarchy: $\mathrm{SETH} \implies \mathrm{ETH} \implies \mathrm{P} \neq \mathrm{NP}$

- If $\mathrm{P} = \mathrm{NP}$, then 3-SAT is solvable in $n^{O(1)} = 2^{o(n)}$ time, so $s_3 = 0$, refuting ETH.
- By the **Sparsification Lemma** (Impagliazzo–Paturi–Zane, 2001), if 3-SAT is solvable in $2^{o(n)}$ time, then every $k$-SAT ($k \ge 3$) is also solvable in $2^{o(n)}$ time (so $\lim_{k \to \infty} s_k = 0 \neq 1$), refuting SETH.

## 2. October 2026 Claimed Refutation

In October 2026, deterministic $2^{o(n)}$ algorithms for 3-SAT and #3-SAT accompanied by Lean 4 formalizations were announced and are currently under active review by the computational complexity community.
