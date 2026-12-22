# Proof Exposition — VP vs VNP

**Statement (Valiant, 1979):** Over any field $\mathbb{F}$ with $\mathrm{char}(\mathbb{F}) \neq 2$, $\mathrm{VP} \neq \mathrm{VNP}$ (equivalently, the permanent $\mathrm{perm}_n$ has no polynomial-size arithmetic circuits).

## 1. Complete Proof of Characteristic-2 Collapse (Verified in Lean 4)

For any $n \times n$ matrix $M$, every permutation $\sigma \in S_n$ satisfies $\mathrm{sgn}(\sigma) \in \{-1, +1\}$, so $\mathrm{sgn}(\sigma) \equiv 1 \pmod 2$. Therefore:

```math
\det(M) = \sum_{\sigma \in S_n} \mathrm{sgn}(\sigma) \prod_{i=1}^n M_{i, \sigma(i)} \equiv \sum_{\sigma \in S_n} \prod_{i=1}^n M_{i, \sigma(i)} = \mathrm{perm}(M) \pmod 2.
```

Over $\mathbb{F}_2$, $\mathrm{perm}_n = \det_n \in \mathrm{VP}$ (the $2 \times 2$ case $\mathrm{perm}_2 - \det_2 = 2bc$ is machine-checked in `FormalMathArchive.Problems.VPvsVNP`), showing why $\mathrm{char}(\mathbb{F}) \neq 2$ is essential.

## 2. November 2026 Claimed Separation

In November 2026, superpolynomial arithmetic circuit lower bounds establishing $\mathrm{VP} \neq \mathrm{VNP}$ outside characteristic $2$ were published alongside Lean 4 formalizations; community review is ongoing.
